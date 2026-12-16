import { useRef, useState } from 'react';
import { Alert, Box, Button, Chip, Stack, Typography } from '@mui/material';
import AttachFileIcon from '@mui/icons-material/AttachFile';
import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { claimsApi } from '@/api/modulesApi';

export const MAX_BILL_FILES = 5;
export const MAX_BILL_BYTES = 5 * 1024 * 1024;
const ACCEPT = '.pdf,.jpg,.jpeg,.png,application/pdf,image/jpeg,image/png';

const sizeText = (bytes: number) =>
  bytes >= 1024 * 1024 ? `${(bytes / 1024 / 1024).toFixed(1)} MB` : `${Math.max(1, Math.round(bytes / 1024))} KB`;

/** A message when the chosen files cannot be accepted, or null. The server checks again. */
export function billProblem(existing: number, chosen: File[]): string | null {
  if (existing + chosen.length > MAX_BILL_FILES) return `At most ${MAX_BILL_FILES} files per claim`;
  const big = chosen.find((f) => f.size > MAX_BILL_BYTES);
  if (big) return `${big.name} is larger than 5 MB`;
  const bad = chosen.find((f) => !/\.(pdf|jpe?g|png)$/i.test(f.name));
  if (bad) return `${bad.name}: only PDF, JPG or PNG files can be attached`;
  return null;
}

const message = (e: any, fallback: string) => e?.response?.data?.message ?? fallback;

/** Opens a bill in a new tab. The file needs the login token, so it is fetched and shown from memory. */
async function openBill(id: number, onError: (m: string) => void) {
  const tab = window.open('', '_blank');
  try {
    const blob = await claimsApi.billFile(id);
    const url = URL.createObjectURL(blob);
    if (tab) tab.location.href = url;
    else window.location.href = url;
    setTimeout(() => URL.revokeObjectURL(url), 60_000);
  } catch (e) {
    tab?.close();
    onError(message(e, 'Could not open the file'));
  }
}

interface FilePickerProps {
  files: File[];
  onChange: (files: File[]) => void;
  disabled?: boolean;
}

/** Choose bills before the claim is submitted. */
export function BillPicker({ files, onChange, disabled }: FilePickerProps) {
  const input = useRef<HTMLInputElement>(null);
  const [error, setError] = useState<string | null>(null);

  const pick = (list: FileList | null) => {
    const chosen = Array.from(list ?? []);
    if (input.current) input.current.value = '';
    if (chosen.length === 0) return;
    const problem = billProblem(files.length, chosen);
    setError(problem);
    if (!problem) onChange([...files, ...chosen]);
  };

  return (
    <Box>
      <Typography variant="body2" sx={{ fontWeight: 600, mb: 0.5 }}>Bills / attachments</Typography>
      <Typography variant="caption" color="text.secondary" sx={{ display: 'block', mb: 1 }}>
        Attach the bill or receipt: PDF, JPG or PNG, up to {MAX_BILL_FILES} files, 5 MB each.
      </Typography>
      {error && <Alert severity="error" sx={{ mb: 1 }}>{error}</Alert>}
      <input ref={input} type="file" hidden multiple accept={ACCEPT} onChange={(e) => pick(e.target.files)} />
      <Button size="small" variant="outlined" startIcon={<AttachFileIcon />} disabled={disabled}
        onClick={() => input.current?.click()}>Choose files</Button>
      <Stack direction="row" spacing={0.5} sx={{ mt: 1, flexWrap: 'wrap', rowGap: 0.5 }}>
        {files.map((f, i) => (
          <Chip key={`${f.name}-${i}`} size="small" label={`${f.name} (${sizeText(f.size)})`}
            onDelete={disabled ? undefined : () => onChange(files.filter((_, j) => j !== i))} />
        ))}
      </Stack>
    </Box>
  );
}

interface BillsProps {
  claimId: number;
  /** The claimant can add more bills to a claim that is not closed. */
  canAdd?: boolean;
  /** The claimant can remove a bill until the claim is finally approved. */
  canRemove?: boolean;
}

/** The bills already attached to a claim, as chips that open the file. */
export function ClaimBills({ claimId, canAdd = false, canRemove = false }: BillsProps) {
  const qc = useQueryClient();
  const input = useRef<HTMLInputElement>(null);
  const [error, setError] = useState<string | null>(null);
  const { data: bills } = useQuery({ queryKey: ['claimBills', claimId], queryFn: () => claimsApi.bills(claimId) });

  const refresh = () => qc.invalidateQueries({ queryKey: ['claimBills', claimId] });

  const upload = useMutation({
    mutationFn: async (chosen: File[]) => {
      for (const f of chosen) await claimsApi.uploadBill(claimId, f);
    },
    onSuccess: () => { refresh(); setError(null); },
    onError: (e) => { refresh(); setError(message(e, 'Could not upload the file')); },
  });

  const remove = useMutation({
    mutationFn: (id: number) => claimsApi.deleteBill(id),
    onSuccess: () => { refresh(); setError(null); },
    onError: (e) => setError(message(e, 'Could not remove the file')),
  });

  const pick = (list: FileList | null) => {
    const chosen = Array.from(list ?? []);
    if (input.current) input.current.value = '';
    if (chosen.length === 0) return;
    const problem = billProblem((bills ?? []).length, chosen);
    if (problem) setError(problem);
    else upload.mutate(chosen);
  };

  return (
    <Box>
      <Stack direction="row" spacing={0.5} sx={{ flexWrap: 'wrap', rowGap: 0.5, alignItems: 'center' }}>
        {(bills ?? []).map((b: any) => (
          <Chip key={b.id} size="small" icon={<AttachFileIcon />} clickable label={`${b.fileName} (${sizeText(b.sizeBytes)})`}
            onClick={() => openBill(b.id, setError)}
            onDelete={canRemove ? () => { if (window.confirm(`Remove ${b.fileName}?`)) remove.mutate(b.id); } : undefined}
            sx={{ maxWidth: 220 }} />
        ))}
        {(bills ?? []).length === 0 && !canAdd && (
          <Typography variant="caption" color="text.secondary">No bill</Typography>
        )}
        {canAdd && (bills ?? []).length < MAX_BILL_FILES && (
          <>
            <input ref={input} type="file" hidden multiple accept={ACCEPT} onChange={(e) => pick(e.target.files)} />
            <Button size="small" disabled={upload.isPending} onClick={() => input.current?.click()}>
              {(bills ?? []).length === 0 ? 'Add bill' : 'Add more'}
            </Button>
          </>
        )}
      </Stack>
      {error && <Typography variant="caption" color="error" sx={{ display: 'block' }}>{error}</Typography>}
    </Box>
  );
}
