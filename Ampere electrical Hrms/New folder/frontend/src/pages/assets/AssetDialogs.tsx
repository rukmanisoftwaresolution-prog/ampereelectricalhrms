import { useEffect, useState } from 'react';
import {
  Alert, Autocomplete, Box, Button, Dialog, DialogActions, DialogContent, DialogTitle, Grid, MenuItem,
  Stack, Table, TableBody, TableCell, TableHead, TableRow, TextField, Typography,
} from '@mui/material';
import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { locationApi } from '@/api/employeeApi';
import { assetApi, type Asset, type AssetCondition, type AssetRequest } from '@/api/assetsApi';
import type { Employee } from '@/types';
import {
  CATEGORIES, CONDITIONS, EmployeePicker, StatusChip, dateText, errorMessage, eventLabel, today,
} from './common';

const ORG_ID = 1;

const refreshAssets = (qc: ReturnType<typeof useQueryClient>) => {
  qc.invalidateQueries({ queryKey: ['assets'] });
  qc.invalidateQueries({ queryKey: ['assetSummary'] });
  qc.invalidateQueries({ queryKey: ['assetHistory'] });
  qc.invalidateQueries({ queryKey: ['employeeAssetHistory'] });
};

// ---------- Add / edit ----------

const EMPTY = {
  assetTag: '', category: 'Tool', name: '', brand: '', model: '', serialNumber: '', purchaseDate: '',
  purchaseCost: '', warrantyUntil: '', locationId: '', condition: 'GOOD', notes: '',
};

export function AssetFormDialog({ asset, open, onClose }: { asset: Asset | null; open: boolean; onClose: () => void }) {
  const qc = useQueryClient();
  const [form, setForm] = useState(EMPTY);
  const [error, setError] = useState<string | null>(null);
  const { data: locations } = useQuery({ queryKey: ['locations', ORG_ID], queryFn: () => locationApi.list(ORG_ID), enabled: open });

  useEffect(() => {
    if (!open) return;
    setError(null);
    setForm(asset ? {
      assetTag: asset.assetTag, category: asset.category, name: asset.name, brand: asset.brand ?? '',
      model: asset.model ?? '', serialNumber: asset.serialNumber ?? '', purchaseDate: asset.purchaseDate ?? '',
      purchaseCost: asset.purchaseCost != null ? String(asset.purchaseCost) : '',
      warrantyUntil: asset.warrantyUntil ?? '', locationId: asset.locationId ? String(asset.locationId) : '',
      condition: asset.condition ?? 'GOOD', notes: asset.notes ?? '',
    } : EMPTY);
  }, [open, asset]);

  const set = (key: keyof typeof EMPTY, value: string) => setForm((f) => ({ ...f, [key]: value }));

  const save = useMutation({
    mutationFn: () => {
      const body: AssetRequest = {
        assetTag: asset ? undefined : form.assetTag.trim() || undefined,
        category: form.category.trim(), name: form.name.trim(),
        brand: form.brand.trim() || undefined, model: form.model.trim() || undefined,
        serialNumber: form.serialNumber.trim() || undefined,
        purchaseDate: form.purchaseDate || undefined,
        purchaseCost: form.purchaseCost.trim() === '' ? undefined : Number(form.purchaseCost),
        warrantyUntil: form.warrantyUntil || undefined,
        locationId: form.locationId ? Number(form.locationId) : undefined,
        condition: form.condition as AssetCondition, notes: form.notes.trim() || undefined,
      };
      return asset ? assetApi.update(asset.id, body) : assetApi.create(body);
    },
    onSuccess: () => { refreshAssets(qc); onClose(); },
    onError: (e) => setError(errorMessage(e, 'Could not save the asset')),
  });

  const valid = form.category.trim() !== '' && form.name.trim() !== '';

  return (
    <Dialog open={open} onClose={onClose} maxWidth="sm" fullWidth>
      <DialogTitle>{asset ? `Edit ${asset.assetTag}` : 'Add asset'}</DialogTitle>
      <DialogContent>
        {error && <Alert severity="error" sx={{ mb: 1 }}>{error}</Alert>}
        <Grid container spacing={2} sx={{ mt: 0 }}>
          <Grid item xs={12} sm={6}>
            <TextField fullWidth size="small" label="Asset tag" disabled={!!asset} value={form.assetTag}
              placeholder="Generated automatically" InputLabelProps={{ shrink: true }}
              onChange={(e) => set('assetTag', e.target.value)} inputProps={{ maxLength: 50 }} />
          </Grid>
          <Grid item xs={12} sm={6}>
            <Autocomplete freeSolo size="small" options={CATEGORIES} value={form.category}
              onInputChange={(_, v) => set('category', v)}
              renderInput={(p) => <TextField {...p} required label="Category" />} />
          </Grid>
          <Grid item xs={12}>
            <TextField fullWidth size="small" required label="Name" value={form.name}
              onChange={(e) => set('name', e.target.value)} inputProps={{ maxLength: 150 }} />
          </Grid>
          <Grid item xs={12} sm={6}>
            <TextField fullWidth size="small" label="Brand" value={form.brand} onChange={(e) => set('brand', e.target.value)} />
          </Grid>
          <Grid item xs={12} sm={6}>
            <TextField fullWidth size="small" label="Model" value={form.model} onChange={(e) => set('model', e.target.value)} />
          </Grid>
          <Grid item xs={12} sm={6}>
            <TextField fullWidth size="small" label="Serial number" value={form.serialNumber}
              onChange={(e) => set('serialNumber', e.target.value)} />
          </Grid>
          <Grid item xs={12} sm={6}>
            <TextField select fullWidth size="small" label="Condition" value={form.condition}
              onChange={(e) => set('condition', e.target.value)}>
              {CONDITIONS.map((c) => <MenuItem key={c} value={c}>{c}</MenuItem>)}
            </TextField>
          </Grid>
          <Grid item xs={12} sm={6}>
            <TextField fullWidth size="small" type="date" label="Purchase date" InputLabelProps={{ shrink: true }}
              value={form.purchaseDate} onChange={(e) => set('purchaseDate', e.target.value)} />
          </Grid>
          <Grid item xs={12} sm={6}>
            <TextField fullWidth size="small" type="number" label="Purchase cost (₹)" value={form.purchaseCost}
              inputProps={{ min: 0, step: '0.01' }} onChange={(e) => set('purchaseCost', e.target.value)} />
          </Grid>
          <Grid item xs={12} sm={6}>
            <TextField fullWidth size="small" type="date" label="Warranty until" InputLabelProps={{ shrink: true }}
              value={form.warrantyUntil} onChange={(e) => set('warrantyUntil', e.target.value)} />
          </Grid>
          <Grid item xs={12} sm={6}>
            <TextField select fullWidth size="small" label="Stored at" value={form.locationId}
              onChange={(e) => set('locationId', e.target.value)}>
              <MenuItem value="">Not set</MenuItem>
              {(locations ?? []).filter((l) => l.active || String(l.id) === form.locationId).map((l) => (
                <MenuItem key={l.id} value={String(l.id)}>{l.name}</MenuItem>
              ))}
            </TextField>
          </Grid>
          <Grid item xs={12}>
            <TextField fullWidth size="small" multiline rows={2} label="Notes" value={form.notes}
              onChange={(e) => set('notes', e.target.value)} inputProps={{ maxLength: 500 }} />
          </Grid>
        </Grid>
      </DialogContent>
      <DialogActions>
        <Button onClick={onClose}>Cancel</Button>
        <Button variant="contained" disabled={!valid || save.isPending} onClick={() => save.mutate()}>
          {asset ? 'Save' : 'Add asset'}
        </Button>
      </DialogActions>
    </Dialog>
  );
}

// ---------- Assign ----------

export function AssignDialog({ asset, onClose }: { asset: Asset | null; onClose: () => void }) {
  const qc = useQueryClient();
  const [employee, setEmployee] = useState<Employee | null>(null);
  const [due, setDue] = useState('');
  const [notes, setNotes] = useState('');
  const [error, setError] = useState<string | null>(null);

  useEffect(() => { if (asset) { setEmployee(null); setDue(''); setNotes(''); setError(null); } }, [asset]);

  const assign = useMutation({
    mutationFn: () => assetApi.assign(asset!.id, {
      employeeId: employee!.id, expectedReturnOn: due || undefined, notes: notes.trim() || undefined,
    }),
    onSuccess: () => { refreshAssets(qc); onClose(); },
    onError: (e) => setError(errorMessage(e, 'Could not assign the asset')),
  });

  return (
    <Dialog open={!!asset} onClose={onClose} maxWidth="xs" fullWidth>
      <DialogTitle>Assign {asset?.assetTag}</DialogTitle>
      <DialogContent>
        <Typography variant="body2" color="text.secondary" sx={{ mb: 2 }}>{asset?.name}</Typography>
        {error && <Alert severity="error" sx={{ mb: 1 }}>{error}</Alert>}
        <Stack spacing={2}>
          <EmployeePicker value={employee} onChange={setEmployee} label="Give to" />
          <TextField size="small" type="date" label="Expected return (optional)" InputLabelProps={{ shrink: true }}
            inputProps={{ min: today() }} value={due} onChange={(e) => setDue(e.target.value)} />
          <TextField size="small" multiline rows={2} label="Notes (optional)" value={notes}
            onChange={(e) => setNotes(e.target.value)} inputProps={{ maxLength: 500 }} />
        </Stack>
      </DialogContent>
      <DialogActions>
        <Button onClick={onClose}>Cancel</Button>
        <Button variant="contained" disabled={!employee || assign.isPending} onClick={() => assign.mutate()}>Assign</Button>
      </DialogActions>
    </Dialog>
  );
}

// ---------- Return ----------

export function ReturnDialog({ asset, onClose }: { asset: Asset | null; onClose: () => void }) {
  const qc = useQueryClient();
  const [condition, setCondition] = useState('GOOD');
  const [notes, setNotes] = useState('');
  const [error, setError] = useState<string | null>(null);

  useEffect(() => { if (asset) { setCondition('GOOD'); setNotes(''); setError(null); } }, [asset]);

  const back = useMutation({
    mutationFn: () => assetApi.returnAsset(asset!.id, { condition, notes: notes.trim() || undefined }),
    onSuccess: () => { refreshAssets(qc); onClose(); },
    onError: (e) => setError(errorMessage(e, 'Could not take the asset back')),
  });

  return (
    <Dialog open={!!asset} onClose={onClose} maxWidth="xs" fullWidth>
      <DialogTitle>Take back {asset?.assetTag}</DialogTitle>
      <DialogContent>
        <Typography variant="body2" color="text.secondary" sx={{ mb: 2 }}>
          {asset?.name} · with {asset?.assignedEmployeeName} ({asset?.assignedEmployeeCode})
        </Typography>
        {error && <Alert severity="error" sx={{ mb: 1 }}>{error}</Alert>}
        <Stack spacing={2}>
          <TextField select size="small" label="Condition on return" value={condition}
            onChange={(e) => setCondition(e.target.value)}
            helperText={condition === 'DAMAGED' ? 'A damaged asset goes to repair' : ' '}>
            {['GOOD', 'FAIR', 'DAMAGED'].map((c) => <MenuItem key={c} value={c}>{c}</MenuItem>)}
          </TextField>
          <TextField size="small" multiline rows={2} label="Notes (optional)" value={notes}
            onChange={(e) => setNotes(e.target.value)} inputProps={{ maxLength: 500 }} />
        </Stack>
      </DialogContent>
      <DialogActions>
        <Button onClick={onClose}>Cancel</Button>
        <Button variant="contained" disabled={back.isPending} onClick={() => back.mutate()}>Take back</Button>
      </DialogActions>
    </Dialog>
  );
}

// ---------- Change status (repair, lost, found, retire) ----------

const STATUS_CHOICES: Record<string, { status: string; label: string }[]> = {
  AVAILABLE: [{ status: 'IN_REPAIR', label: 'Send to repair' }, { status: 'LOST', label: 'Mark lost' }, { status: 'RETIRED', label: 'Retire' }],
  IN_REPAIR: [{ status: 'AVAILABLE', label: 'Repaired, available again' }, { status: 'LOST', label: 'Mark lost' }, { status: 'RETIRED', label: 'Retire' }],
  LOST: [{ status: 'AVAILABLE', label: 'Found, available again' }],
  ASSIGNED: [{ status: 'LOST', label: 'Mark lost' }],
};

export const statusChoicesFor = (status: string) => STATUS_CHOICES[status] ?? [];

export function StatusDialog({ asset, status, onClose }: { asset: Asset | null; status: string; onClose: () => void }) {
  const qc = useQueryClient();
  const [notes, setNotes] = useState('');
  const [error, setError] = useState<string | null>(null);
  const choice = statusChoicesFor(asset?.status ?? '').find((c) => c.status === status);

  useEffect(() => { if (asset) { setNotes(''); setError(null); } }, [asset, status]);

  const change = useMutation({
    mutationFn: () => assetApi.changeStatus(asset!.id, { status, notes: notes.trim() || undefined }),
    onSuccess: () => { refreshAssets(qc); onClose(); },
    onError: (e) => setError(errorMessage(e, 'Could not change the status')),
  });

  return (
    <Dialog open={!!asset && !!choice} onClose={onClose} maxWidth="xs" fullWidth>
      <DialogTitle>{choice?.label}: {asset?.assetTag}</DialogTitle>
      <DialogContent>
        {error && <Alert severity="error" sx={{ mb: 1 }}>{error}</Alert>}
        {status === 'RETIRED' && (
          <Alert severity="warning" sx={{ mb: 1 }}>A retired asset is closed for good and cannot be edited or assigned.</Alert>
        )}
        {asset?.status === 'ASSIGNED' && (
          <Alert severity="info" sx={{ mb: 1 }}>
            It is with {asset.assignedEmployeeName}. Marking it lost removes it from them and keeps their name in the history.
          </Alert>
        )}
        <TextField fullWidth size="small" multiline rows={2} label="Note (optional)" value={notes}
          onChange={(e) => setNotes(e.target.value)} inputProps={{ maxLength: 500 }} sx={{ mt: 1 }} />
      </DialogContent>
      <DialogActions>
        <Button onClick={onClose}>Cancel</Button>
        <Button variant="contained" color={status === 'RETIRED' || status === 'LOST' ? 'error' : 'primary'}
          disabled={change.isPending} onClick={() => change.mutate()}>Confirm</Button>
      </DialogActions>
    </Dialog>
  );
}

// ---------- History ----------

export function HistoryDialog({ asset, onClose }: { asset: Asset | null; onClose: () => void }) {
  const { data, isLoading } = useQuery({
    queryKey: ['assetHistory', asset?.id], queryFn: () => assetApi.history(asset!.id), enabled: !!asset,
  });
  return (
    <Dialog open={!!asset} onClose={onClose} maxWidth="md" fullWidth>
      <DialogTitle>History: {asset?.assetTag} · {asset?.name}</DialogTitle>
      <DialogContent>
        {asset && (
          <Box sx={{ display: 'flex', gap: 1, alignItems: 'center', mb: 1 }}>
            <StatusChip status={asset.status} />
            {asset.assignedEmployeeName && (
              <Typography variant="body2">with {asset.assignedEmployeeName} since {dateText(asset.assignedOn)}</Typography>
            )}
          </Box>
        )}
        <Table size="small">
          <TableHead>
            <TableRow>
              <TableCell>Date</TableCell><TableCell>Event</TableCell><TableCell>Person</TableCell>
              <TableCell>Condition</TableCell><TableCell>Notes</TableCell><TableCell>Recorded by</TableCell>
            </TableRow>
          </TableHead>
          <TableBody>
            {(data ?? []).map((e) => (
              <TableRow key={e.id}>
                <TableCell sx={{ whiteSpace: 'nowrap' }}>{dateText(e.eventDate)}</TableCell>
                <TableCell>{eventLabel[e.type] ?? e.type}</TableCell>
                <TableCell>{e.employeeName ? `${e.employeeName} (${e.employeeCode})` : '—'}</TableCell>
                <TableCell>{e.condition ?? '—'}</TableCell>
                <TableCell>
                  {e.notes ?? ''}
                  {e.expectedReturnOn ? ` Due back ${dateText(e.expectedReturnOn)}` : ''}
                </TableCell>
                <TableCell>{e.performedBy ?? '—'}</TableCell>
              </TableRow>
            ))}
            {!isLoading && (data ?? []).length === 0 && (
              <TableRow><TableCell colSpan={6} align="center">No history yet</TableCell></TableRow>
            )}
          </TableBody>
        </Table>
      </DialogContent>
      <DialogActions><Button onClick={onClose}>Close</Button></DialogActions>
    </Dialog>
  );
}

// ---------- Everything one employee has had ----------

export function EmployeeHistoryDialog({ open, onClose }: { open: boolean; onClose: () => void }) {
  const [employee, setEmployee] = useState<Employee | null>(null);
  const { data: held } = useQuery({
    queryKey: ['assets', 'heldBy', employee?.id], queryFn: () => assetApi.heldBy(employee!.id), enabled: !!employee,
  });
  const { data: history } = useQuery({
    queryKey: ['employeeAssetHistory', employee?.id], queryFn: () => assetApi.employeeHistory(employee!.id),
    enabled: !!employee,
  });
  return (
    <Dialog open={open} onClose={onClose} maxWidth="md" fullWidth>
      <DialogTitle>Assets by employee</DialogTitle>
      <DialogContent>
        <Box sx={{ mt: 1, mb: 2, maxWidth: 360 }}>
          <EmployeePicker value={employee} onChange={setEmployee} />
        </Box>
        {employee && (
          <>
            <Typography variant="subtitle2" gutterBottom>Has now ({(held ?? []).length})</Typography>
            {(held ?? []).length === 0 ? (
              <Typography variant="body2" color="text.secondary" sx={{ mb: 2 }}>Nothing assigned.</Typography>
            ) : (
              <Table size="small" sx={{ mb: 2 }}>
                <TableBody>
                  {(held ?? []).map((a) => (
                    <TableRow key={a.id}>
                      <TableCell>{a.assetTag}</TableCell><TableCell>{a.name}</TableCell>
                      <TableCell>Since {dateText(a.assignedOn)}</TableCell>
                      <TableCell>{a.expectedReturnOn ? `Due ${dateText(a.expectedReturnOn)}` : ''}</TableCell>
                    </TableRow>
                  ))}
                </TableBody>
              </Table>
            )}
            <Typography variant="subtitle2" gutterBottom>History</Typography>
            <Table size="small">
              <TableHead>
                <TableRow><TableCell>Date</TableCell><TableCell>Event</TableCell><TableCell>Asset</TableCell>
                  <TableCell>Condition</TableCell><TableCell>Notes</TableCell></TableRow>
              </TableHead>
              <TableBody>
                {(history ?? []).map((e) => (
                  <TableRow key={e.id}>
                    <TableCell sx={{ whiteSpace: 'nowrap' }}>{dateText(e.eventDate)}</TableCell>
                    <TableCell>{eventLabel[e.type] ?? e.type}</TableCell>
                    <TableCell>{e.assetTag} · {e.assetName}</TableCell>
                    <TableCell>{e.condition ?? '—'}</TableCell>
                    <TableCell>{e.notes ?? ''}</TableCell>
                  </TableRow>
                ))}
                {(history ?? []).length === 0 && (
                  <TableRow><TableCell colSpan={5} align="center">No assets have been given to this employee</TableCell></TableRow>
                )}
              </TableBody>
            </Table>
          </>
        )}
      </DialogContent>
      <DialogActions><Button onClick={onClose}>Close</Button></DialogActions>
    </Dialog>
  );
}
