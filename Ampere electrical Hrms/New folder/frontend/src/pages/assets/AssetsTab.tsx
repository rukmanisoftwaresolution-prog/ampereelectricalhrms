import { useState } from 'react';
import {
  Alert, Box, Button, Chip, IconButton, Menu, MenuItem, Paper, Stack, Table, TableBody, TableCell,
  TableContainer, TableHead, TableRow, TextField, Tooltip, Typography,
} from '@mui/material';
import AddIcon from '@mui/icons-material/Add';
import EditIcon from '@mui/icons-material/Edit';
import HistoryIcon from '@mui/icons-material/History';
import MoreVertIcon from '@mui/icons-material/MoreVert';
import PersonSearchIcon from '@mui/icons-material/PersonSearch';
import { useQuery } from '@tanstack/react-query';
import { assetApi, type Asset } from '@/api/assetsApi';
import {
  AssetFormDialog, AssignDialog, EmployeeHistoryDialog, HistoryDialog, ReturnDialog, StatusDialog,
  statusChoicesFor,
} from './AssetDialogs';
import { CATEGORIES, StatusChip, dateText, statusLabel } from './common';

const STATUSES = ['AVAILABLE', 'ASSIGNED', 'IN_REPAIR', 'LOST', 'RETIRED'];

export default function AssetsTab({ canWrite }: { canWrite: boolean }) {
  const [search, setSearch] = useState('');
  const [status, setStatus] = useState('');
  const [category, setCategory] = useState('');

  const [formOpen, setFormOpen] = useState(false);
  const [editing, setEditing] = useState<Asset | null>(null);
  const [assigning, setAssigning] = useState<Asset | null>(null);
  const [returning, setReturning] = useState<Asset | null>(null);
  const [historyOf, setHistoryOf] = useState<Asset | null>(null);
  const [statusTarget, setStatusTarget] = useState<{ asset: Asset; status: string } | null>(null);
  const [employeeHistory, setEmployeeHistory] = useState(false);
  const [menu, setMenu] = useState<{ anchor: HTMLElement; asset: Asset } | null>(null);

  const { data: summary } = useQuery({ queryKey: ['assetSummary'], queryFn: assetApi.summary });
  const { data: assets, isLoading, isError } = useQuery({
    queryKey: ['assets', search, status, category],
    queryFn: () => assetApi.list({ search, status, category }),
  });
  // Category choices come from what is already registered, plus the standard ones.
  const { data: everything } = useQuery({ queryKey: ['assets', '', '', ''], queryFn: () => assetApi.list({}) });
  const categories = Array.from(new Set([...CATEGORIES, ...(everything ?? []).map((a) => a.category)])).sort();

  const counts: Record<string, number | undefined> = {
    '': summary?.total, AVAILABLE: summary?.available, ASSIGNED: summary?.assigned,
    IN_REPAIR: summary?.inRepair, LOST: summary?.lost, RETIRED: summary?.retired,
  };

  return (
    <Box>
      <Stack direction="row" spacing={1} sx={{ mb: 2, flexWrap: 'wrap', rowGap: 1 }}>
        {['', ...STATUSES].map((s) => (
          <Chip key={s || 'all'} clickable color={status === s ? 'primary' : 'default'}
            variant={status === s ? 'filled' : 'outlined'}
            label={`${s ? statusLabel[s] : 'All'}: ${counts[s] ?? 0}`} onClick={() => setStatus(s)} />
        ))}
        {!!summary?.overdue && (
          <Chip color="error" label={`${summary.overdue} overdue for return`} />
        )}
        {!!summary?.warrantyExpiringSoon && (
          <Chip color="warning" label={`${summary.warrantyExpiringSoon} warranty ending in 30 days`} />
        )}
        {!!summary?.lowStockItems && (
          <Chip color="warning" variant="outlined" label={`${summary.lowStockItems} stock items running low`} />
        )}
      </Stack>

      <Stack direction={{ xs: 'column', sm: 'row' }} spacing={1} sx={{ mb: 2 }}>
        <TextField size="small" label="Search tag, name, serial, brand" value={search} sx={{ minWidth: 280 }}
          onChange={(e) => setSearch(e.target.value)} />
        <TextField select size="small" label="Category" value={category} sx={{ minWidth: 170 }}
          onChange={(e) => setCategory(e.target.value)}>
          <MenuItem value="">All categories</MenuItem>
          {categories.map((c) => <MenuItem key={c} value={c}>{c}</MenuItem>)}
        </TextField>
        <Box sx={{ flex: 1 }} />
        <Button startIcon={<PersonSearchIcon />} onClick={() => setEmployeeHistory(true)}>By employee</Button>
        {canWrite && (
          <Button variant="contained" startIcon={<AddIcon />} onClick={() => { setEditing(null); setFormOpen(true); }}>
            Add asset
          </Button>
        )}
      </Stack>

      {isError && <Alert severity="error" sx={{ mb: 1 }}>Could not load the assets</Alert>}
      <Paper>
        <TableContainer>
          <Table size="small">
            <TableHead>
              <TableRow>
                <TableCell>Tag</TableCell><TableCell>Asset</TableCell><TableCell>Category</TableCell>
                <TableCell>Serial</TableCell><TableCell>Status</TableCell><TableCell>Assigned to</TableCell>
                <TableCell align="right">Actions</TableCell>
              </TableRow>
            </TableHead>
            <TableBody>
              {(assets ?? []).map((a) => (
                <TableRow key={a.id} hover>
                  <TableCell sx={{ whiteSpace: 'nowrap', fontWeight: 600 }}>{a.assetTag}</TableCell>
                  <TableCell>
                    {a.name}
                    <Typography variant="caption" color="text.secondary" sx={{ display: 'block' }}>
                      {[a.brand, a.model].filter(Boolean).join(' ')}
                      {a.condition === 'DAMAGED' ? ' · Damaged' : ''}
                      {a.warrantyUntil ? ` · Warranty ${a.warrantyExpired ? 'ended' : 'until'} ${dateText(a.warrantyUntil)}` : ''}
                    </Typography>
                  </TableCell>
                  <TableCell>{a.category}</TableCell>
                  <TableCell>{a.serialNumber ?? '—'}</TableCell>
                  <TableCell><StatusChip status={a.status} /></TableCell>
                  <TableCell>
                    {a.assignedEmployeeName ? (
                      <>
                        {a.assignedEmployeeName} ({a.assignedEmployeeCode})
                        <Typography variant="caption" color={a.overdue ? 'error' : 'text.secondary'} sx={{ display: 'block' }}>
                          Since {dateText(a.assignedOn)}
                          {a.expectedReturnOn ? ` · due ${dateText(a.expectedReturnOn)}${a.overdue ? ' (overdue)' : ''}` : ''}
                        </Typography>
                      </>
                    ) : (a.locationName ? `At ${a.locationName}` : '—')}
                  </TableCell>
                  <TableCell align="right" sx={{ whiteSpace: 'nowrap' }}>
                    {canWrite && a.status === 'AVAILABLE' && (
                      <Button size="small" onClick={() => setAssigning(a)}>Assign</Button>
                    )}
                    {canWrite && a.status === 'ASSIGNED' && (
                      <Button size="small" onClick={() => setReturning(a)}>Take back</Button>
                    )}
                    <Tooltip title="History">
                      <IconButton size="small" aria-label={`History of ${a.assetTag}`} onClick={() => setHistoryOf(a)}>
                        <HistoryIcon fontSize="small" />
                      </IconButton>
                    </Tooltip>
                    {canWrite && a.status !== 'RETIRED' && (
                      <Tooltip title="Edit">
                        <IconButton size="small" aria-label={`Edit ${a.assetTag}`}
                          onClick={() => { setEditing(a); setFormOpen(true); }}>
                          <EditIcon fontSize="small" />
                        </IconButton>
                      </Tooltip>
                    )}
                    {canWrite && statusChoicesFor(a.status).length > 0 && (
                      <IconButton size="small" aria-label={`More actions for ${a.assetTag}`}
                        onClick={(e) => setMenu({ anchor: e.currentTarget, asset: a })}>
                        <MoreVertIcon fontSize="small" />
                      </IconButton>
                    )}
                  </TableCell>
                </TableRow>
              ))}
              {!isLoading && (assets ?? []).length === 0 && (
                <TableRow>
                  <TableCell colSpan={7} align="center">
                    {search || status || category ? 'No assets match the filters' : 'No assets yet. Add the first one.'}
                  </TableCell>
                </TableRow>
              )}
            </TableBody>
          </Table>
        </TableContainer>
      </Paper>

      <Menu anchorEl={menu?.anchor} open={!!menu} onClose={() => setMenu(null)}>
        {menu && statusChoicesFor(menu.asset.status).map((c) => (
          <MenuItem key={c.status} onClick={() => { setStatusTarget({ asset: menu.asset, status: c.status }); setMenu(null); }}>
            {c.label}
          </MenuItem>
        ))}
      </Menu>

      <AssetFormDialog open={formOpen} asset={editing} onClose={() => setFormOpen(false)} />
      <AssignDialog asset={assigning} onClose={() => setAssigning(null)} />
      <ReturnDialog asset={returning} onClose={() => setReturning(null)} />
      <HistoryDialog asset={historyOf} onClose={() => setHistoryOf(null)} />
      <StatusDialog asset={statusTarget?.asset ?? null} status={statusTarget?.status ?? ''}
        onClose={() => setStatusTarget(null)} />
      <EmployeeHistoryDialog open={employeeHistory} onClose={() => setEmployeeHistory(false)} />
    </Box>
  );
}
