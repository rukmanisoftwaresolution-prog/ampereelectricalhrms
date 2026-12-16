import { useState } from 'react';
import {
  Accordion, AccordionDetails, AccordionSummary, Alert, Box, Button, Chip, CircularProgress, MenuItem,
  Stack, Table, TableBody, TableCell, TableHead, TableRow, TextField, ToggleButton, ToggleButtonGroup, Typography,
} from '@mui/material';
import ExpandMoreIcon from '@mui/icons-material/ExpandMore';
import DownloadIcon from '@mui/icons-material/Download';
import PictureAsPdfIcon from '@mui/icons-material/PictureAsPdf';
import { useQuery } from '@tanstack/react-query';
import { isAxiosError } from 'axios';
import { bankSalaryApi, type BankSalaryQuery, type BankSalarySheet } from '@/api/bankSalaryApi';
import { locationApi } from '@/api/employeeApi';
import { useAppSelector } from '@/store/hooks';

const ORG_ID = 1;
const MONTHS = ['January', 'February', 'March', 'April', 'May', 'June',
  'July', 'August', 'September', 'October', 'November', 'December'];

/** Menu value for "All locations"; the real selection is an empty list. */
const ALL = 0;

const iso = (d: Date) => `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`;
const dmy = (isoDate: string) => isoDate.split('-').reverse().join('-');
const inr = (n: number) => n.toLocaleString('en-IN');

async function errorText(e: unknown, fallback: string): Promise<string> {
  if (isAxiosError(e)) {
    const data = e.response?.data;
    if (data instanceof Blob) {
      try { return JSON.parse(await data.text()).message ?? fallback; } catch { return fallback; }
    }
    return (data as { message?: string } | undefined)?.message ?? fallback;
  }
  return fallback;
}

export default function SalaryClusterCard() {
  const canView = !!useAppSelector((s) => s.auth.user?.permissions)?.includes('PAYROLL_PROCESS');

  // Salaries are paid after the month ends, so offer last month first.
  const now = new Date();
  const lastMonth = new Date(now.getFullYear(), now.getMonth() - 1, 1);
  const lastMonthEnd = new Date(now.getFullYear(), now.getMonth(), 0);

  const [basis, setBasis] = useState<'MONTH' | 'RANGE'>('MONTH');
  const [month, setMonth] = useState(String(lastMonth.getMonth() + 1));
  const [year, setYear] = useState(String(lastMonth.getFullYear()));
  const [from, setFrom] = useState(iso(lastMonth));
  const [to, setTo] = useState(iso(lastMonthEnd));
  const [locationIds, setLocationIds] = useState<number[]>([]);

  const [sheet, setSheet] = useState<BankSalarySheet | null>(null);
  const [busy, setBusy] = useState<'preview' | 'excel' | 'pdf' | null>(null);
  const [error, setError] = useState<string | null>(null);

  const { data: locations = [] } = useQuery({
    queryKey: ['locations', ORG_ID], queryFn: () => locationApi.list(ORG_ID), enabled: canView,
  });

  if (!canView) return null;

  const query = (): BankSalaryQuery => ({
    ...(basis === 'MONTH' ? { month: Number(month), year: Number(year) } : { from, to }),
    locationIds,
  });
  const ready = basis === 'MONTH' ? !!year : !!from && !!to;
  // Any change to the choices makes the shown list out of date.
  const edit = (apply: () => void) => { apply(); setSheet(null); };

  const preview = async () => {
    setError(null);
    setBusy('preview');
    try {
      setSheet(await bankSalaryApi.preview(query()));
    } catch (e) {
      setSheet(null);
      setError(await errorText(e, 'Could not build the salary list'));
    } finally {
      setBusy(null);
    }
  };

  const download = async (format: 'excel' | 'pdf') => {
    setError(null);
    setBusy(format);
    try {
      const blob = await bankSalaryApi.download(format, query());
      const name = basis === 'MONTH'
        ? `SALARY ${MONTHS[Number(month) - 1].slice(0, 3).toUpperCase()} ${year}`
        : `SALARY ${dmy(from)} TO ${dmy(to)}`;
      const url = URL.createObjectURL(blob);
      const link = document.createElement('a');
      link.href = url;
      link.download = `${name}.${format === 'pdf' ? 'pdf' : 'xlsx'}`;
      link.click();
      URL.revokeObjectURL(url);
    } catch (e) {
      setError(await errorText(e, 'Could not create the file'));
    } finally {
      setBusy(null);
    }
  };

  return (
    <Box sx={{ mt: 2 }}>
      <Accordion defaultExpanded disableGutters>
        <AccordionSummary expandIcon={<ExpandMoreIcon />} id="salary-cluster-header" aria-controls="salary-cluster-content">
          <Typography variant="h6">Salary Cluster</Typography>
        </AccordionSummary>
        <AccordionDetails id="salary-cluster-content">
          <Typography variant="body2" color="text.secondary" sx={{ mb: 2 }}>
            The salary list to send to the bank: employee, bank, account number, IFSC and the amount to pay, for a month
            or a date range. Amounts come from attendance, holidays and approved leave, as in the Salary Statement.
          </Typography>
          {error && <Alert severity="error" sx={{ mb: 2 }} onClose={() => setError(null)}>{error}</Alert>}

          <Stack direction={{ xs: 'column', md: 'row' }} spacing={2} alignItems={{ md: 'flex-start' }} sx={{ mb: 2 }}>
            <ToggleButtonGroup exclusive size="small" color="primary" value={basis}
              onChange={(_, v) => { if (v) edit(() => setBasis(v)); }}>
              <ToggleButton value="MONTH">Month</ToggleButton>
              <ToggleButton value="RANGE">Date range</ToggleButton>
            </ToggleButtonGroup>

            {basis === 'MONTH' ? (
              <Stack direction="row" spacing={1}>
                <TextField select size="small" label="Month" value={month} sx={{ minWidth: 140 }}
                  onChange={(e) => edit(() => setMonth(e.target.value))}>
                  {MONTHS.map((m, i) => <MenuItem key={m} value={String(i + 1)}>{m}</MenuItem>)}
                </TextField>
                <TextField size="small" type="number" label="Year" value={year} sx={{ width: 100 }}
                  onChange={(e) => edit(() => setYear(e.target.value))} />
              </Stack>
            ) : (
              <Stack direction="row" spacing={1}>
                <TextField size="small" type="date" label="From" InputLabelProps={{ shrink: true }} value={from}
                  onChange={(e) => edit(() => setFrom(e.target.value))} />
                <TextField size="small" type="date" label="To" InputLabelProps={{ shrink: true }} value={to}
                  onChange={(e) => edit(() => setTo(e.target.value))} />
              </Stack>
            )}

            <TextField select size="small" label="Locations (cluster)" sx={{ minWidth: 240, maxWidth: 420 }}
              value={locationIds.length ? locationIds : [ALL]}
              SelectProps={{
                multiple: true,
                renderValue: (ids) => (ids as number[]).includes(ALL) ? 'All locations'
                  : (ids as number[]).map((id) => locations.find((l) => l.id === id)?.name ?? id).join(', '),
              }}
              onChange={(e) => edit(() => {
                const picked = e.target.value as unknown as number[];
                if (picked.includes(ALL)) {
                  // "All" was already the choice, so the new click is a location; otherwise the click was "All".
                  setLocationIds(locationIds.length === 0 ? picked.filter((id) => id !== ALL) : []);
                } else {
                  setLocationIds(picked);
                }
              })}>
              <MenuItem value={ALL}>All locations</MenuItem>
              {locations.map((l) => <MenuItem key={l.id} value={l.id}>{l.name}</MenuItem>)}
            </TextField>

            <Button variant="contained" disabled={!ready || busy !== null} onClick={preview}>
              {busy === 'preview' ? <CircularProgress size={20} /> : 'Show salary list'}
            </Button>
          </Stack>

          {sheet && (
            <>
              <Typography variant="subtitle2" sx={{ mb: 1 }}>
                {sheet.title}{sheet.cluster ? ` – ${sheet.cluster}` : ''}
              </Typography>
              {sheet.missingBank > 0 && (
                <Alert severity="warning" sx={{ mb: 1 }}>
                  {sheet.missingBank} employee{sheet.missingBank > 1 ? 's have' : ' has'} no bank account number or IFSC
                  (shown in red). Add them in the employee form before sending the file to the bank.
                </Alert>
              )}
              {sheet.lines.length === 0 ? (
                <Alert severity="info">No salary to pay for this period.</Alert>
              ) : (
                <Box sx={{ maxHeight: 420, overflow: 'auto', border: 1, borderColor: 'divider', borderRadius: 1, mb: 2 }}>
                  <Table size="small" stickyHeader>
                    <TableHead>
                      <TableRow>
                        <TableCell>Sl.No</TableCell>
                        <TableCell>Name of Employees</TableCell>
                        <TableCell>Bank name</TableCell>
                        <TableCell>Account number</TableCell>
                        <TableCell>IFSC details</TableCell>
                        <TableCell align="right">Salary to be paid</TableCell>
                      </TableRow>
                    </TableHead>
                    <TableBody>
                      {sheet.lines.map((l) => (
                        <TableRow key={l.employeeCode}>
                          <TableCell>{l.slNo}</TableCell>
                          <TableCell>{l.name}</TableCell>
                          <TableCell>{l.bankName}</TableCell>
                          <TableCell sx={!l.accountNo ? { color: 'error.main' } : undefined}>
                            {l.accountNo || 'missing'}
                          </TableCell>
                          <TableCell sx={!l.ifscCode ? { color: 'error.main' } : undefined}>
                            {l.ifscCode || 'missing'}
                          </TableCell>
                          <TableCell align="right">{inr(l.salary)}</TableCell>
                        </TableRow>
                      ))}
                      <TableRow>
                        <TableCell colSpan={5} align="right" sx={{ fontWeight: 700 }}>TOTAL</TableCell>
                        <TableCell align="right" sx={{ fontWeight: 700 }}>{inr(sheet.total)}</TableCell>
                      </TableRow>
                    </TableBody>
                  </Table>
                </Box>
              )}
              <Stack direction="row" spacing={2} alignItems="center">
                <Button variant="outlined" startIcon={<DownloadIcon />} disabled={busy !== null || !sheet.lines.length}
                  onClick={() => download('excel')}>
                  {busy === 'excel' ? <CircularProgress size={20} /> : 'Download Excel'}
                </Button>
                <Button variant="outlined" startIcon={<PictureAsPdfIcon />} disabled={busy !== null || !sheet.lines.length}
                  onClick={() => download('pdf')}>
                  {busy === 'pdf' ? <CircularProgress size={20} /> : 'Download PDF'}
                </Button>
                <Chip size="small" label={`${sheet.lines.length} employees`} />
              </Stack>
            </>
          )}
        </AccordionDetails>
      </Accordion>
    </Box>
  );
}
