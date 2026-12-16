import { useEffect, useState } from 'react';
import {
  Alert, Box, Button, Checkbox, Chip, Dialog, DialogActions, DialogContent, DialogTitle, FormControlLabel, Grid,
  IconButton, Stack, Table, TableBody, TableCell, TableContainer, TableHead, TableRow, TextField, Tooltip, Typography,
} from '@mui/material';
import AddIcon from '@mui/icons-material/Add';
import DeleteIcon from '@mui/icons-material/Delete';
import EditIcon from '@mui/icons-material/Edit';
import RestoreIcon from '@mui/icons-material/Restore';
import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { partnerApi, type Partner, type PartnerKind, type PartnerRequest } from '@/api/partnerApi';
import OrgSection from './OrgSection';

const errorMessage = (e: any, fallback: string) => e?.response?.data?.message ?? fallback;

const EMPTY = {
  name: '', contactPerson: '', phone: '', email: '', addressLine: '', city: '', state: '', pincode: '',
  gstin: '', pan: '', ourVendorCode: '', category: '', bankName: '', bankAccountNo: '', ifscCode: '', notes: '',
};
type Form = typeof EMPTY;

const fromPartner = (p: Partner): Form => ({
  name: p.name, contactPerson: p.contactPerson ?? '', phone: p.phone ?? '', email: p.email ?? '',
  addressLine: p.addressLine ?? '', city: p.city ?? '', state: p.state ?? '', pincode: p.pincode ?? '',
  gstin: p.gstin ?? '', pan: p.pan ?? '', ourVendorCode: p.ourVendorCode ?? '', category: p.category ?? '',
  bankName: p.bankName ?? '', bankAccountNo: p.bankAccountNo ?? '', ifscCode: p.ifscCode ?? '', notes: p.notes ?? '',
});

/** Empty boxes are sent as "nothing"; GSTIN, PAN and IFSC go in capitals. */
const toRequest = (f: Form, isVendor: boolean): PartnerRequest => {
  const t = (v: string) => (v.trim() === '' ? undefined : v.trim());
  return {
    name: f.name.trim(), contactPerson: t(f.contactPerson), phone: t(f.phone), email: t(f.email),
    addressLine: t(f.addressLine), city: t(f.city), state: t(f.state), pincode: t(f.pincode),
    gstin: t(f.gstin)?.toUpperCase(), pan: t(f.pan)?.toUpperCase(),
    ourVendorCode: isVendor ? undefined : t(f.ourVendorCode),
    category: isVendor ? t(f.category) : undefined,
    bankName: isVendor ? t(f.bankName) : undefined,
    bankAccountNo: isVendor ? t(f.bankAccountNo) : undefined,
    ifscCode: isVendor ? t(f.ifscCode)?.toUpperCase() : undefined,
    notes: t(f.notes),
  };
};

/** A message when a filled-in box is wrong; the server checks again. */
function problem(f: Form, isVendor: boolean): string | null {
  const bad = (re: RegExp, v: string) => v.trim() !== '' && !re.test(v.trim());
  if (!f.name.trim()) return 'Name is required';
  if (bad(/^[0-9+() -]{7,20}$/, f.phone)) return 'Phone number looks wrong';
  if (bad(/^[^\s@]+@[^\s@]+\.[^\s@]+$/, f.email)) return 'Email must be valid';
  if (bad(/^\d{6}$/, f.pincode)) return 'Pincode must be 6 digits';
  if (bad(/^\d{2}[A-Za-z]{5}\d{4}[A-Za-z][A-Za-z0-9]Z[A-Za-z0-9]$/, f.gstin)) return 'GSTIN must be 15 characters, like 21AOTPC9958A1ZW';
  if (bad(/^[A-Za-z]{5}\d{4}[A-Za-z]$/, f.pan)) return 'PAN must look like AOTPC9958A';
  if (isVendor && bad(/^\d{6,30}$/, f.bankAccountNo)) return 'Bank account number must be 6 to 30 digits';
  if (isVendor && bad(/^[A-Za-z]{4}0[A-Za-z0-9]{6}$/, f.ifscCode)) return 'IFSC must look like SBIN0001234';
  return null;
}

interface DialogProps {
  kind: PartnerKind;
  open: boolean;
  partner: Partner | null;
  onClose: () => void;
}

function PartnerDialog({ kind, open, partner, onClose }: DialogProps) {
  const qc = useQueryClient();
  const isVendor = kind === 'vendors';
  const noun = isVendor ? 'vendor' : 'client';
  const [form, setForm] = useState<Form>(EMPTY);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    if (open) { setForm(partner ? fromPartner(partner) : EMPTY); setError(null); }
  }, [open, partner]);

  const set = (key: keyof Form, value: string) => setForm((f) => ({ ...f, [key]: value }));
  const check = problem(form, isVendor);

  const save = useMutation({
    mutationFn: () => partner
      ? partnerApi.update(kind, partner.id, toRequest(form, isVendor))
      : partnerApi.create(kind, toRequest(form, isVendor)),
    onSuccess: () => { qc.invalidateQueries({ queryKey: ['partners', kind] }); onClose(); },
    onError: (e) => setError(errorMessage(e, `Could not save the ${noun}`)),
  });

  const field = (key: keyof Form, label: string, xs = 6, extra: object = {}) => (
    <Grid item xs={12} sm={xs}>
      <TextField fullWidth size="small" label={label} value={form[key]} onChange={(e) => set(key, e.target.value)} {...extra} />
    </Grid>
  );

  return (
    <Dialog open={open} onClose={onClose} maxWidth="sm" fullWidth>
      <DialogTitle>{partner ? `Edit ${partner.code}` : `Add ${noun}`}</DialogTitle>
      <DialogContent>
        {error && <Alert severity="error" sx={{ mb: 1 }}>{error}</Alert>}
        {!error && check && form.name.trim() !== '' && <Alert severity="warning" sx={{ mb: 1 }}>{check}</Alert>}
        <Grid container spacing={2} sx={{ mt: 0 }}>
          {field('name', isVendor ? 'Vendor name' : 'Client name', 12, { required: true, inputProps: { maxLength: 150 } })}
          {field('contactPerson', 'Contact person')}
          {field('phone', 'Phone no.')}
          {field('email', 'Email id', 12)}
          {field('addressLine', 'Address', 12, { multiline: true, rows: 2, inputProps: { maxLength: 250 } })}
          {field('city', 'City', 4)}
          {field('state', 'State', 4)}
          {field('pincode', 'Pincode', 4, { inputProps: { maxLength: 6, inputMode: 'numeric' } })}
          {field('gstin', 'GST Reg. No.', 6, { placeholder: '21AOTPC9958A1ZW', inputProps: { maxLength: 15 } })}
          {field('pan', 'PAN', 6, { inputProps: { maxLength: 10 } })}
          {isVendor ? (
            <>
              {field('category', 'Supplies / category (e.g. Cables, Transport)', 12, { inputProps: { maxLength: 80 } })}
              {field('bankName', 'Bank name')}
              {field('bankAccountNo', 'Bank account no.', 6, { inputProps: { maxLength: 30, inputMode: 'numeric' } })}
              {field('ifscCode', 'IFSC code', 6, { placeholder: 'SBIN0001234', inputProps: { maxLength: 11 } })}
            </>
          ) : (
            field('ourVendorCode', 'Our vendor code with this client', 12,
              { helperText: 'The vendor number the client has given us in their system', inputProps: { maxLength: 50 } })
          )}
          {field('notes', 'Notes', 12, { multiline: true, rows: 2, inputProps: { maxLength: 500 } })}
        </Grid>
      </DialogContent>
      <DialogActions>
        <Button onClick={onClose}>Cancel</Button>
        <Button variant="contained" disabled={!!check || save.isPending} onClick={() => save.mutate()}>
          {partner ? 'Save' : `Add ${noun}`}
        </Button>
      </DialogActions>
    </Dialog>
  );
}

/** The Clients or Vendors card of the Organization page. */
export default function PartnersCard({ kind }: { kind: PartnerKind }) {
  const qc = useQueryClient();
  const isVendor = kind === 'vendors';
  const title = isVendor ? 'Vendors' : 'Clients';
  const noun = isVendor ? 'vendor' : 'client';

  const [search, setSearch] = useState('');
  const [showInactive, setShowInactive] = useState(false);
  const [open, setOpen] = useState(false);
  const [editing, setEditing] = useState<Partner | null>(null);
  const [error, setError] = useState<string | null>(null);

  const { data, isError } = useQuery({ queryKey: ['partners', kind], queryFn: () => partnerApi.list(kind) });
  const all = data ?? [];
  const term = search.trim().toLowerCase();
  const rows = all.filter((p) => (showInactive || p.active) && (term === ''
    || [p.name, p.code, p.contactPerson, p.gstin, p.city].some((v) => (v ?? '').toLowerCase().includes(term))));

  const toggle = useMutation({
    mutationFn: (p: Partner) => (p.active ? partnerApi.deactivate(kind, p.id) : partnerApi.reactivate(kind, p.id)),
    onSuccess: () => { qc.invalidateQueries({ queryKey: ['partners', kind] }); setError(null); },
    onError: (e) => setError(errorMessage(e, 'Could not change the status')),
  });

  const place = (p: Partner) => [p.city, p.state].filter(Boolean).join(', ');

  return (
    <OrgSection title={title} count={all.filter((p) => p.active).length}>
      <Stack direction={{ xs: 'column', sm: 'row' }} spacing={1} sx={{ mb: 2 }} alignItems={{ sm: 'center' }}>
        <TextField size="small" label={`Search ${title.toLowerCase()}`} value={search} sx={{ minWidth: 260 }}
          onChange={(e) => setSearch(e.target.value)} />
        <FormControlLabel label="Show inactive"
          control={<Checkbox checked={showInactive} onChange={(e) => setShowInactive(e.target.checked)} />} />
        <Box sx={{ flex: 1 }} />
        <Button variant="contained" startIcon={<AddIcon />} onClick={() => { setEditing(null); setOpen(true); }}>
          Add {noun}
        </Button>
      </Stack>
      {(error || isError) && <Alert severity="error" sx={{ mb: 1 }}>{error ?? `Could not load the ${title.toLowerCase()}`}</Alert>}

      <TableContainer>
        <Table size="small">
          <TableHead>
            <TableRow>
              <TableCell>Code</TableCell><TableCell>Name</TableCell><TableCell>Contact</TableCell>
              <TableCell>GST Reg. No.</TableCell><TableCell>{isVendor ? 'Supplies' : 'Our vendor code'}</TableCell>
              <TableCell>Location</TableCell><TableCell align="right">Actions</TableCell>
            </TableRow>
          </TableHead>
          <TableBody>
            {rows.map((p) => (
              <TableRow key={p.id} hover sx={{ opacity: p.active ? 1 : 0.55 }}>
                <TableCell sx={{ fontWeight: 600, whiteSpace: 'nowrap' }}>{p.code}</TableCell>
                <TableCell>
                  {p.name}{!p.active && <Chip size="small" label="Inactive" sx={{ ml: 1 }} />}
                  {p.addressLine && (
                    <Typography variant="caption" color="text.secondary" sx={{ display: 'block' }}>{p.addressLine}</Typography>
                  )}
                </TableCell>
                <TableCell>
                  {p.contactPerson ?? '—'}
                  <Typography variant="caption" color="text.secondary" sx={{ display: 'block' }}>
                    {[p.phone, p.email].filter(Boolean).join(' · ')}
                  </Typography>
                </TableCell>
                <TableCell sx={{ whiteSpace: 'nowrap' }}>{p.gstin ?? '—'}</TableCell>
                <TableCell>{(isVendor ? p.category : p.ourVendorCode) ?? '—'}</TableCell>
                <TableCell>{place(p) || '—'}{p.pincode ? ` ${p.pincode}` : ''}</TableCell>
                <TableCell align="right" sx={{ whiteSpace: 'nowrap' }}>
                  <Tooltip title="Edit">
                    <IconButton size="small" aria-label={`Edit ${p.name}`} onClick={() => { setEditing(p); setOpen(true); }}>
                      <EditIcon fontSize="small" />
                    </IconButton>
                  </Tooltip>
                  <Tooltip title={p.active ? 'Deactivate' : 'Reactivate'}>
                    <IconButton size="small" aria-label={`${p.active ? 'Deactivate' : 'Reactivate'} ${p.name}`}
                      disabled={toggle.isPending} onClick={() => toggle.mutate(p)}>
                      {p.active ? <DeleteIcon fontSize="small" /> : <RestoreIcon fontSize="small" />}
                    </IconButton>
                  </Tooltip>
                </TableCell>
              </TableRow>
            ))}
            {rows.length === 0 && (
              <TableRow>
                <TableCell colSpan={7} align="center">
                  {term ? `No ${title.toLowerCase()} match the search` : `No ${title.toLowerCase()} yet. Add the first one.`}
                </TableCell>
              </TableRow>
            )}
          </TableBody>
        </Table>
      </TableContainer>

      <PartnerDialog kind={kind} open={open} partner={editing} onClose={() => setOpen(false)} />
    </OrgSection>
  );
}
