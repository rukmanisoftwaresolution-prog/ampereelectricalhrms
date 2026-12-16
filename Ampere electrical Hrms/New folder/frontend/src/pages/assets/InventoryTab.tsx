import { useEffect, useState } from 'react';
import {
  Alert, Box, Button, Checkbox, Chip, Dialog, DialogActions, DialogContent, DialogTitle, FormControlLabel, Grid,
  IconButton, MenuItem, Paper, Stack, Table, TableBody, TableCell, TableContainer, TableHead, TableRow,
  TextField, Tooltip, Typography,
} from '@mui/material';
import AddIcon from '@mui/icons-material/Add';
import EditIcon from '@mui/icons-material/Edit';
import HistoryIcon from '@mui/icons-material/History';
import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { locationApi } from '@/api/employeeApi';
import { inventoryApi, type InventoryItem, type InventoryItemRequest } from '@/api/assetsApi';
import type { Employee } from '@/types';
import { EmployeePicker, dateTimeText, errorMessage, stockLabel } from './common';

const ORG_ID = 1;
const UNITS = ['Nos', 'Pair', 'Set', 'Box', 'Kg', 'Mtr', 'Ltr', 'Roll'];
const qty = (n: number) => Number(n).toLocaleString('en-IN', { maximumFractionDigits: 2 });

const refreshStock = (qc: ReturnType<typeof useQueryClient>) => {
  qc.invalidateQueries({ queryKey: ['inventory'] });
  qc.invalidateQueries({ queryKey: ['assetSummary'] });
};

// ---------- Add / edit item ----------

const EMPTY = { itemCode: '', name: '', category: '', unit: 'Nos', reorderLevel: '', locationId: '', active: true, notes: '' };

function ItemFormDialog({ open, item, onClose }: { open: boolean; item: InventoryItem | null; onClose: () => void }) {
  const qc = useQueryClient();
  const [form, setForm] = useState(EMPTY);
  const [error, setError] = useState<string | null>(null);
  const { data: locations } = useQuery({ queryKey: ['locations', ORG_ID], queryFn: () => locationApi.list(ORG_ID), enabled: open });

  useEffect(() => {
    if (!open) return;
    setError(null);
    setForm(item ? {
      itemCode: item.itemCode, name: item.name, category: item.category ?? '', unit: item.unit,
      reorderLevel: item.reorderLevel != null ? String(item.reorderLevel) : '',
      locationId: item.locationId ? String(item.locationId) : '', active: item.active, notes: item.notes ?? '',
    } : EMPTY);
  }, [open, item]);

  const set = (key: keyof typeof EMPTY, value: string | boolean) => setForm((f) => ({ ...f, [key]: value }));

  const save = useMutation({
    mutationFn: () => {
      const body: InventoryItemRequest = {
        itemCode: item ? undefined : form.itemCode.trim() || undefined,
        name: form.name.trim(), category: form.category.trim() || undefined, unit: form.unit.trim(),
        reorderLevel: form.reorderLevel.trim() === '' ? undefined : Number(form.reorderLevel),
        locationId: form.locationId ? Number(form.locationId) : undefined,
        active: form.active, notes: form.notes.trim() || undefined,
      };
      return item ? inventoryApi.update(item.id, body) : inventoryApi.create(body);
    },
    onSuccess: () => { refreshStock(qc); onClose(); },
    onError: (e) => setError(errorMessage(e, 'Could not save the item')),
  });

  return (
    <Dialog open={open} onClose={onClose} maxWidth="sm" fullWidth>
      <DialogTitle>{item ? `Edit ${item.itemCode}` : 'Add stock item'}</DialogTitle>
      <DialogContent>
        {error && <Alert severity="error" sx={{ mb: 1 }}>{error}</Alert>}
        <Grid container spacing={2} sx={{ mt: 0 }}>
          <Grid item xs={12} sm={6}>
            <TextField fullWidth size="small" label="Item code" disabled={!!item} value={form.itemCode}
              placeholder="Generated automatically" InputLabelProps={{ shrink: true }}
              onChange={(e) => set('itemCode', e.target.value)} inputProps={{ maxLength: 50 }} />
          </Grid>
          <Grid item xs={12} sm={6}>
            <TextField fullWidth size="small" label="Category" value={form.category}
              onChange={(e) => set('category', e.target.value)} inputProps={{ maxLength: 50 }} />
          </Grid>
          <Grid item xs={12}>
            <TextField fullWidth size="small" required label="Item name" value={form.name}
              onChange={(e) => set('name', e.target.value)} inputProps={{ maxLength: 150 }} />
          </Grid>
          <Grid item xs={12} sm={4}>
            <TextField select fullWidth size="small" label="Unit" value={form.unit} onChange={(e) => set('unit', e.target.value)}>
              {Array.from(new Set([...UNITS, form.unit])).map((u) => <MenuItem key={u} value={u}>{u}</MenuItem>)}
            </TextField>
          </Grid>
          <Grid item xs={12} sm={4}>
            <TextField fullWidth size="small" type="number" label="Reorder level" value={form.reorderLevel}
              helperText="Flag as low at or below this" inputProps={{ min: 0, step: '0.01' }}
              onChange={(e) => set('reorderLevel', e.target.value)} />
          </Grid>
          <Grid item xs={12} sm={4}>
            <TextField select fullWidth size="small" label="Store" value={form.locationId}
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
          {item && (
            <Grid item xs={12}>
              <FormControlLabel label="Active (inactive items take no new stock movements)"
                control={<Checkbox checked={form.active} onChange={(e) => set('active', e.target.checked)} />} />
            </Grid>
          )}
        </Grid>
      </DialogContent>
      <DialogActions>
        <Button onClick={onClose}>Cancel</Button>
        <Button variant="contained" disabled={!form.name.trim() || !form.unit.trim() || save.isPending}
          onClick={() => save.mutate()}>{item ? 'Save' : 'Add item'}</Button>
      </DialogActions>
    </Dialog>
  );
}

// ---------- Stock in / issue / return / correction ----------

type Mode = 'in' | 'issue' | 'return' | 'adjust';
const modeTitle: Record<Mode, string> = {
  in: 'Add stock', issue: 'Issue to employee', return: 'Take back from employee', adjust: 'Correct stock count',
};

function StockDialog({ target, onClose }: { target: { item: InventoryItem; mode: Mode } | null; onClose: () => void }) {
  const qc = useQueryClient();
  const [amount, setAmount] = useState('');
  const [reference, setReference] = useState('');
  const [notes, setNotes] = useState('');
  const [employee, setEmployee] = useState<Employee | null>(null);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => { if (target) { setAmount(''); setReference(''); setNotes(''); setEmployee(null); setError(null); } }, [target]);

  const mode = target?.mode;
  const item = target?.item;
  const number = Number(amount);

  const save = useMutation({
    mutationFn: () => {
      if (!item) throw new Error('No item');
      if (mode === 'in') return inventoryApi.stockIn(item.id, { quantity: number, reference: reference.trim() || undefined, notes: notes.trim() || undefined });
      if (mode === 'issue') return inventoryApi.issue(item.id, { quantity: number, employeeId: employee!.id, notes: notes.trim() || undefined });
      if (mode === 'return') return inventoryApi.returnStock(item.id, { quantity: number, employeeId: employee!.id, notes: notes.trim() || undefined });
      return inventoryApi.adjust(item.id, { newQuantity: number, notes: notes.trim() });
    },
    onSuccess: () => { refreshStock(qc); onClose(); },
    onError: (e) => setError(errorMessage(e, 'Could not record the movement')),
  });

  const needsEmployee = mode === 'issue' || mode === 'return';
  const valid = amount.trim() !== '' && !Number.isNaN(number)
    && (mode === 'adjust' ? number >= 0 && notes.trim() !== '' : number > 0)
    && (!needsEmployee || !!employee);

  return (
    <Dialog open={!!target} onClose={onClose} maxWidth="xs" fullWidth>
      <DialogTitle>{mode && modeTitle[mode]}: {item?.name}</DialogTitle>
      <DialogContent>
        <Typography variant="body2" color="text.secondary" sx={{ mb: 2 }}>
          In stock now: {item && `${qty(item.quantityOnHand)} ${item.unit}`}
        </Typography>
        {error && <Alert severity="error" sx={{ mb: 1 }}>{error}</Alert>}
        <Stack spacing={2}>
          {needsEmployee && <EmployeePicker value={employee} onChange={setEmployee} label={mode === 'issue' ? 'Issue to' : 'Returned by'} />}
          <TextField size="small" type="number" autoFocus
            label={mode === 'adjust' ? `Counted quantity (${item?.unit})` : `Quantity (${item?.unit})`}
            value={amount} onChange={(e) => setAmount(e.target.value)} inputProps={{ min: 0, step: '0.01' }} />
          {mode === 'in' && (
            <TextField size="small" label="Bill / challan / PO no. (optional)" value={reference}
              onChange={(e) => setReference(e.target.value)} inputProps={{ maxLength: 100 }} />
          )}
          <TextField size="small" multiline rows={2} required={mode === 'adjust'}
            label={mode === 'adjust' ? 'Reason for the correction' : 'Notes (optional)'} value={notes}
            onChange={(e) => setNotes(e.target.value)} inputProps={{ maxLength: 500 }} />
        </Stack>
      </DialogContent>
      <DialogActions>
        <Button onClick={onClose}>Cancel</Button>
        <Button variant="contained" disabled={!valid || save.isPending} onClick={() => save.mutate()}>Save</Button>
      </DialogActions>
    </Dialog>
  );
}

// ---------- History ----------

function StockHistoryDialog({ item, onClose }: { item: InventoryItem | null; onClose: () => void }) {
  const { data, isLoading } = useQuery({
    queryKey: ['inventory', 'history', item?.id], queryFn: () => inventoryApi.history(item!.id), enabled: !!item,
  });
  return (
    <Dialog open={!!item} onClose={onClose} maxWidth="md" fullWidth>
      <DialogTitle>Stock history: {item?.itemCode} · {item?.name}</DialogTitle>
      <DialogContent>
        <Table size="small">
          <TableHead>
            <TableRow>
              <TableCell>When</TableCell><TableCell>Type</TableCell><TableCell align="right">Change</TableCell>
              <TableCell align="right">Balance</TableCell><TableCell>Employee</TableCell>
              <TableCell>Reference / notes</TableCell><TableCell>Recorded by</TableCell>
            </TableRow>
          </TableHead>
          <TableBody>
            {(data ?? []).map((t) => (
              <TableRow key={t.id}>
                <TableCell sx={{ whiteSpace: 'nowrap' }}>{dateTimeText(t.recordedAt)}</TableCell>
                <TableCell>{stockLabel[t.type] ?? t.type}</TableCell>
                <TableCell align="right" sx={{ color: t.quantityChange < 0 ? 'error.main' : 'success.main', fontWeight: 600 }}>
                  {t.quantityChange > 0 ? '+' : ''}{qty(t.quantityChange)}
                </TableCell>
                <TableCell align="right">{qty(t.balanceAfter)}</TableCell>
                <TableCell>{t.employeeName ? `${t.employeeName} (${t.employeeCode})` : '—'}</TableCell>
                <TableCell>{[t.reference, t.notes].filter(Boolean).join(' · ') || '—'}</TableCell>
                <TableCell>{t.performedBy ?? '—'}</TableCell>
              </TableRow>
            ))}
            {!isLoading && (data ?? []).length === 0 && (
              <TableRow><TableCell colSpan={7} align="center">No movements yet</TableCell></TableRow>
            )}
          </TableBody>
        </Table>
      </DialogContent>
      <DialogActions><Button onClick={onClose}>Close</Button></DialogActions>
    </Dialog>
  );
}

// ---------- The tab ----------

export default function InventoryTab({ canWrite }: { canWrite: boolean }) {
  const [search, setSearch] = useState('');
  const [lowOnly, setLowOnly] = useState(false);
  const [includeInactive, setIncludeInactive] = useState(false);
  const [formOpen, setFormOpen] = useState(false);
  const [editing, setEditing] = useState<InventoryItem | null>(null);
  const [stock, setStock] = useState<{ item: InventoryItem; mode: Mode } | null>(null);
  const [historyOf, setHistoryOf] = useState<InventoryItem | null>(null);

  const { data: items, isLoading, isError } = useQuery({
    queryKey: ['inventory', 'items', search, lowOnly, includeInactive],
    queryFn: () => inventoryApi.list({ search, lowOnly, includeInactive }),
  });

  return (
    <Box>
      <Stack direction={{ xs: 'column', sm: 'row' }} spacing={1} sx={{ mb: 2 }} alignItems={{ sm: 'center' }}>
        <TextField size="small" label="Search item or code" value={search} sx={{ minWidth: 260 }}
          onChange={(e) => setSearch(e.target.value)} />
        <FormControlLabel label="Low stock only"
          control={<Checkbox checked={lowOnly} onChange={(e) => setLowOnly(e.target.checked)} />} />
        <FormControlLabel label="Show inactive"
          control={<Checkbox checked={includeInactive} onChange={(e) => setIncludeInactive(e.target.checked)} />} />
        <Box sx={{ flex: 1 }} />
        {canWrite && (
          <Button variant="contained" startIcon={<AddIcon />} onClick={() => { setEditing(null); setFormOpen(true); }}>
            Add item
          </Button>
        )}
      </Stack>

      {isError && <Alert severity="error" sx={{ mb: 1 }}>Could not load the stock</Alert>}
      <Paper>
        <TableContainer>
          <Table size="small">
            <TableHead>
              <TableRow>
                <TableCell>Code</TableCell><TableCell>Item</TableCell><TableCell>Category</TableCell>
                <TableCell align="right">In stock</TableCell><TableCell align="right">Reorder at</TableCell>
                <TableCell>Store</TableCell><TableCell align="right">Actions</TableCell>
              </TableRow>
            </TableHead>
            <TableBody>
              {(items ?? []).map((i) => (
                <TableRow key={i.id} hover sx={{ opacity: i.active ? 1 : 0.55 }}>
                  <TableCell sx={{ fontWeight: 600, whiteSpace: 'nowrap' }}>{i.itemCode}</TableCell>
                  <TableCell>{i.name}{!i.active && <Chip size="small" label="Inactive" sx={{ ml: 1 }} />}</TableCell>
                  <TableCell>{i.category ?? '—'}</TableCell>
                  <TableCell align="right" sx={{ whiteSpace: 'nowrap' }}>
                    <strong>{qty(i.quantityOnHand)}</strong> {i.unit}
                    {i.lowStock && <Chip size="small" color="warning" label="Low" sx={{ ml: 1 }} />}
                  </TableCell>
                  <TableCell align="right">{i.reorderLevel != null ? qty(i.reorderLevel) : '—'}</TableCell>
                  <TableCell>{i.locationName ?? '—'}</TableCell>
                  <TableCell align="right" sx={{ whiteSpace: 'nowrap' }}>
                    {canWrite && i.active && (
                      <>
                        <Button size="small" onClick={() => setStock({ item: i, mode: 'in' })}>Stock in</Button>
                        <Button size="small" onClick={() => setStock({ item: i, mode: 'issue' })}>Issue</Button>
                        <Button size="small" onClick={() => setStock({ item: i, mode: 'return' })}>Return</Button>
                        <Button size="small" onClick={() => setStock({ item: i, mode: 'adjust' })}>Correct</Button>
                      </>
                    )}
                    <Tooltip title="Stock history">
                      <IconButton size="small" aria-label={`History of ${i.itemCode}`} onClick={() => setHistoryOf(i)}>
                        <HistoryIcon fontSize="small" />
                      </IconButton>
                    </Tooltip>
                    {canWrite && (
                      <Tooltip title="Edit item">
                        <IconButton size="small" aria-label={`Edit ${i.itemCode}`}
                          onClick={() => { setEditing(i); setFormOpen(true); }}>
                          <EditIcon fontSize="small" />
                        </IconButton>
                      </Tooltip>
                    )}
                  </TableCell>
                </TableRow>
              ))}
              {!isLoading && (items ?? []).length === 0 && (
                <TableRow>
                  <TableCell colSpan={7} align="center">
                    {search || lowOnly ? 'No items match the filters' : 'No stock items yet. Add the first one.'}
                  </TableCell>
                </TableRow>
              )}
            </TableBody>
          </Table>
        </TableContainer>
      </Paper>

      <ItemFormDialog open={formOpen} item={editing} onClose={() => setFormOpen(false)} />
      <StockDialog target={stock} onClose={() => setStock(null)} />
      <StockHistoryDialog item={historyOf} onClose={() => setHistoryOf(null)} />
    </Box>
  );
}
