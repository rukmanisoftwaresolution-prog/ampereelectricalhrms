import { useRef, useState } from 'react';
import {
  Accordion, AccordionDetails, AccordionSummary, Alert, Box, Button, Chip, CircularProgress, Dialog, DialogActions,
  DialogContent, DialogTitle, Link, MenuItem, Stack, TextField, ToggleButton, ToggleButtonGroup, Typography,
} from '@mui/material';
import { DataGrid, type GridColDef, type GridColumnVisibilityModel } from '@mui/x-data-grid';
import ExpandMoreIcon from '@mui/icons-material/ExpandMore';
import CheckCircleIcon from '@mui/icons-material/CheckCircle';
import PrintIcon from '@mui/icons-material/Print';
import DownloadIcon from '@mui/icons-material/Download';
import PictureAsPdfIcon from '@mui/icons-material/PictureAsPdf';
import { useQuery, useQueryClient } from '@tanstack/react-query';
import { invoiceApi, type PaymentStatus, type RegisterInvoice, type RegisterQuery } from '@/api/invoiceApi';
import { errorMessage } from '@/pages/assets/common';
import { formatInr, withCurrentLogo } from './invoiceHtml';

const MONTHS = ['January', 'February', 'March', 'April', 'May', 'June',
  'July', 'August', 'September', 'October', 'November', 'December'];
const iso = (d: Date) => `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`;
const dmy = (isoDate: string) => isoDate.split('-').reverse().join('-');

const PAYMENT_COLOR: Record<PaymentStatus, 'default' | 'warning' | 'success'> =
  { UNPAID: 'default', PARTIAL: 'warning', PAID: 'success' };

/** Updates one invoice; used by the e-way bill and payment cells. */
function useInvoiceUpdate(inv: RegisterInvoice, onSaved: () => void, onError: (m: string) => void) {
  const [busy, setBusy] = useState(false);
  const save = async (body: { ewayBillNo?: string; paymentStatus?: PaymentStatus }) => {
    setBusy(true);
    try {
      await invoiceApi.updateRegister(inv.id, body);
      onSaved();
      return true;
    } catch (e) {
      onError(errorMessage(e, 'Could not update the invoice'));
      return false;
    } finally {
      setBusy(false);
    }
  };
  return { busy, save };
}

type CellProps = { inv: RegisterInvoice; onSaved: () => void; onError: (m: string) => void };

/** The e-way bill number is saved with the Save button (or Enter) next to its box. */
function EwayCell({ inv, onSaved, onError }: CellProps) {
  const [eway, setEway] = useState(inv.ewayBillNo ?? '');
  const [saved, setSaved] = useState(false);
  const { busy, save } = useInvoiceUpdate(inv, onSaved, onError);
  const dirty = eway !== (inv.ewayBillNo ?? '');

  const commit = async () => {
    if (!dirty || busy) return;
    if (eway !== '' && !/^\d{12}$/.test(eway)) {
      onError('An e-way bill number has exactly 12 digits.');
      return;
    }
    if (await save({ ewayBillNo: eway })) {
      setSaved(true);
      setTimeout(() => setSaved(false), 2500);
    } else {
      setEway(inv.ewayBillNo ?? '');
    }
  };

  return (
    <Stack direction="row" spacing={1} alignItems="center">
      <TextField size="small" value={eway} disabled={busy} placeholder="12 digits" sx={{ width: 150 }}
        inputProps={{ maxLength: 12, inputMode: 'numeric' }}
        InputProps={{ endAdornment: saved ? <CheckCircleIcon color="success" fontSize="small" titleAccess="Saved" /> : undefined }}
        onChange={(e) => setEway(e.target.value.replace(/\D/g, ''))}
        // The grid uses keys for moving between cells; keep typing inside the box.
        onKeyDown={(e) => { e.stopPropagation(); if (e.key === 'Enter') commit(); }} />
      {dirty && (
        <Button size="small" variant="contained" disabled={busy} onClick={commit}>
          {busy ? <CircularProgress size={16} /> : 'Save'}
        </Button>
      )}
    </Stack>
  );
}

function PaymentCell({ inv, onSaved, onError }: CellProps) {
  const { busy, save } = useInvoiceUpdate(inv, onSaved, onError);
  return (
    <TextField select size="small" variant="standard" value={inv.paymentStatus} disabled={busy} sx={{ minWidth: 90 }}
      onKeyDown={(e) => e.stopPropagation()}
      onChange={(e) => save({ paymentStatus: e.target.value as PaymentStatus })}>
      {(['UNPAID', 'PARTIAL', 'PAID'] as PaymentStatus[]).map((s) => (
        <MenuItem key={s} value={s}><Chip size="small" color={PAYMENT_COLOR[s]} label={s} /></MenuItem>
      ))}
    </TextField>
  );
}

const COLUMNS_KEY = 'hrms_invoice_register_columns';

export default function InvoiceRegister() {
  const qc = useQueryClient();
  const now = new Date();

  const [basis, setBasis] = useState<'MONTH' | 'RANGE'>('MONTH');
  const [month, setMonth] = useState(String(now.getMonth() + 1));
  const [year, setYear] = useState(String(now.getFullYear()));
  const [from, setFrom] = useState(iso(new Date(now.getFullYear(), now.getMonth(), 1)));
  const [to, setTo] = useState(iso(now));
  const [error, setError] = useState<string | null>(null);

  const query: RegisterQuery = basis === 'MONTH' ? { month: Number(month), year: Number(year) } : { from, to };
  const ready = basis === 'MONTH' ? !!year : !!from && !!to;

  const { data: invoices = [], isFetching, isError } = useQuery({
    queryKey: ['invoiceRegister', query], queryFn: () => invoiceApi.listRegister(query), enabled: ready,
  });
  const refresh = () => qc.invalidateQueries({ queryKey: ['invoiceRegister'] });

  const [viewing, setViewing] = useState<{ invoiceNo: string; html: string } | null>(null);
  const viewFrame = useRef<HTMLIFrameElement>(null);

  const openInvoice = async (inv: RegisterInvoice) => {
    if (!inv.hasData) {
      setError(`${inv.invoiceNo} was saved before full invoices were kept, so it cannot be opened. ` +
        'Open it in Client Invoice and press Save & Print again with the same invoice number to store it.');
      return;
    }
    try {
      const html = await invoiceApi.getInvoiceData(inv.id);
      if (html) setViewing({ invoiceNo: inv.invoiceNo, html: withCurrentLogo(html) });
    } catch (e) {
      setError(errorMessage(e, 'Could not open the invoice'));
    }
  };

  const total = invoices.reduce((sum, i) => sum + i.amountWithGst, 0);
  const noEway = invoices.filter((i) => !i.ewayBillNo).length;

  const [downloading, setDownloading] = useState<'excel' | 'pdf' | null>(null);

  // Columns hidden through "Hide column" / "Manage columns" are remembered on this computer.
  const [visibility, setVisibility] = useState<GridColumnVisibilityModel>(() => {
    try { return JSON.parse(localStorage.getItem(COLUMNS_KEY) ?? '{}'); } catch { return {}; }
  });
  const changeVisibility = (model: GridColumnVisibilityModel) => {
    setVisibility(model);
    localStorage.setItem(COLUMNS_KEY, JSON.stringify(model));
  };

  const columns: GridColDef<RegisterInvoice>[] = [
    {
      field: 'invoiceDate', headerName: 'Invoice date', type: 'date', width: 115,
      valueGetter: (_v, row) => new Date(`${row.invoiceDate}T00:00:00`),
      valueFormatter: (value: Date) => dmy(iso(value)),
    },
    {
      field: 'invoiceNo', headerName: 'Invoice no', width: 140,
      renderCell: ({ row }) => (
        <Link component="button" type="button" underline="hover" sx={{ fontWeight: 600, textAlign: 'left' }}
          title="Open the invoice" onClick={() => openInvoice(row)}>
          {row.invoiceNo}
        </Link>
      ),
    },
    {
      field: 'ewayBillNo', headerName: 'E-way bill no', width: 240,
      valueGetter: (_v, row) => row.ewayBillNo ?? '',
      renderCell: ({ row }) => <EwayCell inv={row} onSaved={refresh} onError={setError} />,
    },
    { field: 'raBillNo', headerName: 'RA bill no', width: 95, valueGetter: (_v, row) => row.raBillNo ?? '' },
    { field: 'billType', headerName: 'Bill type', width: 100, valueGetter: (_v, row) => row.billType ?? '' },
    {
      field: 'amountWithoutGst', headerName: 'Without GST', type: 'number', width: 140,
      valueFormatter: (value: number) => formatInr(value),
    },
    {
      field: 'amountWithGst', headerName: 'With GST', type: 'number', width: 140,
      valueFormatter: (value: number) => formatInr(value),
    },
    { field: 'projectName', headerName: 'Project', flex: 1, minWidth: 110, valueGetter: (_v, row) => row.projectName ?? '' },
    { field: 'clientName', headerName: 'Client', width: 160 },
    {
      field: 'paymentStatus', headerName: 'Payment', width: 130,
      renderCell: ({ row }) => <PaymentCell inv={row} onSaved={refresh} onError={setError} />,
    },
  ];

  const download = async (format: 'excel' | 'pdf') => {
    setDownloading(format);
    try {
      const blob = await invoiceApi.downloadRegister(format, query);
      const suffix = basis === 'MONTH' ? `${MONTHS[Number(month) - 1].slice(0, 3).toUpperCase()} ${year}` : `${dmy(from)} TO ${dmy(to)}`;
      const url = URL.createObjectURL(blob);
      const link = document.createElement('a');
      link.href = url;
      link.download = `INVOICE REGISTER ${suffix}.${format === 'pdf' ? 'pdf' : 'xlsx'}`;
      link.click();
      URL.revokeObjectURL(url);
    } catch (e) {
      setError(errorMessage(e, 'Could not create the file'));
    } finally {
      setDownloading(null);
    }
  };

  return (
    <Box sx={{ mt: 2 }}>
      <Accordion defaultExpanded disableGutters>
        <AccordionSummary expandIcon={<ExpandMoreIcon />} id="invoice-register-header" aria-controls="invoice-register-content">
          <Typography variant="h6">Invoice Register</Typography>
          <Chip size="small" label={invoices.length} sx={{ ml: 1.5, alignSelf: 'center' }} />
        </AccordionSummary>
        <AccordionDetails id="invoice-register-content">
          <Typography variant="body2" color="text.secondary" sx={{ mb: 2 }}>
            Invoices are saved here when you print them from Client Invoice. Pick a month or dates to list them, and
            record the e-way bill number (from the government e-way bill portal) against each invoice number.
          </Typography>
          {(error || isError) && (
            <Alert severity="error" sx={{ mb: 2 }} onClose={() => setError(null)}>
              {error ?? 'Could not load the invoices'}
            </Alert>
          )}

          <Stack direction={{ xs: 'column', md: 'row' }} spacing={2} alignItems={{ md: 'center' }} sx={{ mb: 2 }}>
            <ToggleButtonGroup exclusive size="small" color="primary" value={basis}
              onChange={(_, v) => { if (v) setBasis(v); }}>
              <ToggleButton value="MONTH">Month</ToggleButton>
              <ToggleButton value="RANGE">Date range</ToggleButton>
            </ToggleButtonGroup>
            {basis === 'MONTH' ? (
              <Stack direction="row" spacing={1}>
                <TextField select size="small" label="Month" value={month} sx={{ minWidth: 140 }}
                  onChange={(e) => setMonth(e.target.value)}>
                  {MONTHS.map((m, i) => <MenuItem key={m} value={String(i + 1)}>{m}</MenuItem>)}
                </TextField>
                <TextField size="small" type="number" label="Year" value={year} sx={{ width: 100 }}
                  onChange={(e) => setYear(e.target.value)} />
              </Stack>
            ) : (
              <Stack direction="row" spacing={1}>
                <TextField size="small" type="date" label="From" InputLabelProps={{ shrink: true }} value={from}
                  onChange={(e) => setFrom(e.target.value)} />
                <TextField size="small" type="date" label="To" InputLabelProps={{ shrink: true }} value={to}
                  onChange={(e) => setTo(e.target.value)} />
              </Stack>
            )}
            {isFetching && <CircularProgress size={20} />}
            <Stack direction="row" spacing={1} sx={{ ml: { md: 'auto' } }}>
              <Button variant="outlined" size="small" startIcon={<DownloadIcon />}
                disabled={!ready || downloading !== null || invoices.length === 0} onClick={() => download('excel')}>
                {downloading === 'excel' ? <CircularProgress size={18} /> : 'Download Excel'}
              </Button>
              <Button variant="outlined" size="small" startIcon={<PictureAsPdfIcon />}
                disabled={!ready || downloading !== null || invoices.length === 0} onClick={() => download('pdf')}>
                {downloading === 'pdf' ? <CircularProgress size={18} /> : 'Download PDF'}
              </Button>
            </Stack>
          </Stack>

          {invoices.length === 0 && !isFetching ? (
            <Alert severity="info">No invoices saved for this period.</Alert>
          ) : (
            <>
              <Box sx={{ mb: 1 }}>
                <DataGrid
                  rows={invoices}
                  columns={columns}
                  loading={isFetching}
                  autoHeight
                  rowHeight={56}
                  disableRowSelectionOnClick
                  pageSizeOptions={[10, 25, 50]}
                  initialState={{ pagination: { paginationModel: { pageSize: 10 } } }}
                  columnVisibilityModel={visibility}
                  onColumnVisibilityModelChange={changeVisibility}
                />
              </Box>
              <Typography variant="body2" color="text.secondary">
                {invoices.length} invoice{invoices.length === 1 ? '' : 's'} · total with GST ₹ {formatInr(total)}
                {noEway > 0 ? ` · ${noEway} without an e-way bill number` : ''}
              </Typography>
            </>
          )}
        </AccordionDetails>
      </Accordion>

      <Dialog open={!!viewing} onClose={() => setViewing(null)} maxWidth="lg" fullWidth>
        <DialogTitle>Invoice {viewing?.invoiceNo}</DialogTitle>
        <DialogContent dividers sx={{ p: 0, bgcolor: 'grey.200' }}>
          <Box component="iframe" ref={viewFrame} title="Invoice" srcDoc={viewing?.html}
            sx={{ display: 'block', width: '100%', height: '75vh', border: 0, bgcolor: '#fff' }} />
        </DialogContent>
        <DialogActions>
          <Typography variant="caption" color="text.secondary" sx={{ mr: 'auto', ml: 1 }}>
            The invoice exactly as it was printed.
          </Typography>
          <Button onClick={() => setViewing(null)}>Close</Button>
          <Button variant="contained" startIcon={<PrintIcon />} onClick={() => viewFrame.current?.contentWindow?.print()}>
            Print
          </Button>
        </DialogActions>
      </Dialog>
    </Box>
  );
}
