import { useEffect, useMemo, useRef, useState } from 'react';
import {
  Accordion, AccordionDetails, AccordionSummary, Alert, Box, Button, Checkbox, Dialog, DialogActions,
  DialogContent, DialogTitle, FormControlLabel, Grid, MenuItem, Stack, Table, TableBody, TableCell, TableHead,
  TableRow, TextField, Typography,
} from '@mui/material';
import ExpandMoreIcon from '@mui/icons-material/ExpandMore';
import UploadFileIcon from '@mui/icons-material/UploadFile';
import VisibilityIcon from '@mui/icons-material/Visibility';
import PrintIcon from '@mui/icons-material/Print';
import { useQuery, useQueryClient } from '@tanstack/react-query';
import SettingsIcon from '@mui/icons-material/Settings';
import { partnerApi } from '@/api/partnerApi';
import { invoiceApi, type ExcelSheetData } from '@/api/invoiceApi';
import { useAppSelector } from '@/store/hooks';
import { errorMessage } from '@/pages/assets/common';
import CompanyDetailsDialog from './CompanyDetailsDialog';
import {
  autoTaxMode, BILL_TYPES, computeTotals, formatInr, invoicePrefix, parseNumber, renderInvoiceHtml, round2, splitInvoiceNo,
  type InvoiceDetails, type InvoiceLine, type TaxMode,
} from './invoiceHtml';

type FieldKey = 'slNo' | 'description' | 'unit' | 'qty' | 'rate' | 'amount';
type Mapping = Record<FieldKey, string>;

const FIELDS: { key: FieldKey; label: string; hint: RegExp }[] = [
  { key: 'slNo', label: 'Sl. No', hint: /^(s\.?\s*l|sr|s\.?\s*no|serial|item\s*no)/i },
  { key: 'description', label: 'Description', hint: /desc|particular|item|work|service/i },
  { key: 'unit', label: 'Per (Unit)', hint: /^(per|unit|uom)s?$/i },
  { key: 'qty', label: 'Qty', hint: /qty|quantity/i },
  { key: 'rate', label: 'Unit Price', hint: /rate|price/i },
  { key: 'amount', label: 'Total Amount', hint: /amount|amt|total/i },
];

const EMPTY_MAPPING: Mapping = { slNo: '', description: '', unit: '', qty: '', rate: '', amount: '' };
const TOTAL_ROW = /^\s*(sub[\s-]*total|grand\s*total|total(\s*amount)?|cgst|sgst|igst|gst|tax)\b/i;
const today = () => new Date().toISOString().slice(0, 10);

function guessMapping(headers: string[], columns: string[]): Mapping {
  const result = { ...EMPTY_MAPPING };
  const used = new Set<string>();
  for (const f of FIELDS) {
    const idx = headers.findIndex((h, i) => h && f.hint.test(h) && !used.has(columns[i]));
    if (idx >= 0) { result[f.key] = columns[idx]; used.add(columns[idx]); }
  }
  return result;
}

export default function InvoiceGenerator() {
  const { data: clients = [] } = useQuery({ queryKey: ['partners', 'clients'], queryFn: () => partnerApi.list('clients') });
  const activeClients = clients.filter((c) => c.active);
  const qc = useQueryClient();
  const { data: company } = useQuery({ queryKey: ['companyProfile'], queryFn: invoiceApi.getCompany });
  const canEditCompany = !!useAppSelector((s) => s.auth.user?.permissions)?.includes('COMPANY_WRITE');
  const [companyOpen, setCompanyOpen] = useState(false);

  const [clientId, setClientId] = useState<number | ''>('');
  const [invoiceNo, setInvoiceNo] = useState('');
  const [numberEdited, setNumberEdited] = useState(false);
  const [numberRefresh, setNumberRefresh] = useState(0);
  const numberUsedRef = useRef(false);
  const [invoiceDate, setInvoiceDate] = useState(today());
  const [billPeriod, setBillPeriod] = useState('');
  const [workOrderNo, setWorkOrderNo] = useState('');
  const [workOrderDate, setWorkOrderDate] = useState('');
  const [sectionHeading, setSectionHeading] = useState('');
  const [projectName, setProjectName] = useState('');
  const [billType, setBillType] = useState('Supply');
  const [taxChoice, setTaxChoice] = useState<'AUTO' | TaxMode>('AUTO');
  const [gstRate, setGstRate] = useState('18');

  const [file, setFile] = useState<File | null>(null);
  const [sheet, setSheet] = useState<ExcelSheetData | null>(null);
  const [headerRow, setHeaderRow] = useState(1);
  const [mapping, setMapping] = useState<Mapping>(EMPTY_MAPPING);
  const [skipTotals, setSkipTotals] = useState(true);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [previewOpen, setPreviewOpen] = useState(false);
  const [saving, setSaving] = useState(false);
  const frameRef = useRef<HTMLIFrameElement>(null);

  const client = activeClients.find((c) => c.id === clientId) ?? null;
  const taxMode: TaxMode = taxChoice === 'AUTO' ? autoTaxMode(client?.gstin, company?.gstin) : taxChoice;
  const rate = parseNumber(gstRate) ?? 0;

  // Suggest AE/<client initials>/<financial year>/<next number> until the user types their own.
  const prefix = client ? invoicePrefix(client.name, invoiceDate) : '';
  useEffect(() => {
    if (numberEdited) return undefined;
    if (!prefix) { setInvoiceNo(''); return undefined; }
    let cancelled = false;
    invoiceApi.nextNumber(prefix)
      .then((r) => { if (!cancelled) setInvoiceNo(`${r.prefix}/${r.number}`); })
      .catch((e) => { if (!cancelled) setError(errorMessage(e, 'Could not get the next invoice number')); });
    return () => { cancelled = true; };
  }, [prefix, numberEdited, numberRefresh]);

  const headers = useMemo(
    () => (sheet && headerRow > 0 ? sheet.rows[headerRow - 1] ?? [] : []),
    [sheet, headerRow],
  );

  const loadSheet = async (f: File, sheetIndex: number) => {
    setLoading(true);
    setError(null);
    try {
      const data = await invoiceApi.parseExcel(f, sheetIndex);
      const firstFilled = data.rows.findIndex((r) => r.filter(Boolean).length >= 2);
      const hdr = firstFilled >= 0 ? firstFilled + 1 : 1;
      setSheet(data);
      setHeaderRow(hdr);
      setMapping(guessMapping(data.rows[hdr - 1] ?? [], data.columns));
    } catch (e) {
      setSheet(null);
      setError(errorMessage(e, 'Could not read the Excel file'));
    } finally {
      setLoading(false);
    }
  };

  const lines: InvoiceLine[] = useMemo(() => {
    if (!sheet || !mapping.description) return [];
    const col = (row: string[], letter: string) =>
      (letter ? row[sheet.columns.indexOf(letter)] ?? '' : '').trim();
    const out: InvoiceLine[] = [];
    for (const row of sheet.rows.slice(Math.max(headerRow, 0))) {
      const description = col(row, mapping.description);
      const slNo = col(row, mapping.slNo);
      const unit = col(row, mapping.unit);
      const qty = parseNumber(col(row, mapping.qty));
      const unitRate = parseNumber(col(row, mapping.rate));
      const amountCell = parseNumber(col(row, mapping.amount));
      if (!description && !slNo && qty == null && unitRate == null && amountCell == null) continue;
      if (skipTotals && !slNo && TOTAL_ROW.test(description)) continue;
      const heading = !!description && qty == null && unitRate == null && amountCell == null;
      const amount = amountCell ?? (qty != null && unitRate != null ? round2(qty * unitRate) : 0);
      out.push({ slNo, description, unit, qty, rate: unitRate, amount, heading });
    }
    return out;
  }, [sheet, mapping, headerRow, skipTotals]);

  const totals = computeTotals(lines, taxMode, rate);

  const missing = [
    !client && 'select a client',
    !invoiceNo.trim() && 'enter the invoice number',
    !sheet && 'upload an Excel sheet',
    sheet && !mapping.description && 'map the Description column',
    sheet && mapping.description && lines.length === 0 && 'check the mapping (no rows found)',
  ].filter(Boolean) as string[];

  const html = useMemo(() => {
    if (!client || !company || missing.length) return '';
    const details: InvoiceDetails = {
      client, invoiceNo: invoiceNo.trim(), invoiceDate, billPeriod: billPeriod.trim(),
      workOrderNo: workOrderNo.trim(), workOrderDate, sectionHeading: sectionHeading.trim(), projectName: projectName.trim(), taxMode, gstRate: rate,
    };
    return renderInvoiceHtml(details, lines, company);
  }, [client, company, missing.length, invoiceNo, invoiceDate, billPeriod, workOrderNo, workOrderDate, sectionHeading, projectName,
    taxMode, rate, lines]);

  /** Saves the invoice to the register and uses up its number, then prints. Nothing is printed if saving fails. */
  const saveAndPrint = async () => {
    if (!client || saving) return;
    setSaving(true);
    setError(null);
    try {
      const parts = splitInvoiceNo(invoiceNo);
      if (parts) {
        await invoiceApi.numberUsed(parts.prefix, parts.number);
        numberUsedRef.current = true;
      }
      // Saved by invoice number, so printing the same invoice again updates it instead of adding a second row.
      await invoiceApi.saveToRegister({
        invoiceNo: invoiceNo.trim(), invoiceDate, clientId: client.id, clientName: client.name,
        projectName: projectName.trim() || null, billType, raBillNo: billPeriod.trim() || null,
        workOrderNo: workOrderNo.trim() || null, amountWithoutGst: totals.subTotal,
        gstAmount: round2(totals.cgst + totals.sgst + totals.igst), amountWithGst: totals.grandTotal,
        invoiceData: html,
      });
      qc.invalidateQueries({ queryKey: ['invoiceRegister'] });
    } catch (e) {
      setError(errorMessage(e, 'Could not save the invoice, so it was not printed'));
      setSaving(false);
      return;
    }
    setSaving(false);
    frameRef.current?.contentWindow?.print();
  };

  const closePreview = () => {
    setPreviewOpen(false);
    if (numberUsedRef.current) {
      numberUsedRef.current = false;
      setNumberEdited(false);
      setNumberRefresh((n) => n + 1);
    }
  };

  const columnLabel = (letter: string) => {
    const h = headers[sheet!.columns.indexOf(letter)];
    return h ? `${letter} – ${h}` : letter;
  };

  return (
    <Box sx={{ mt: 2 }}>
      <Accordion defaultExpanded disableGutters>
        <AccordionSummary expandIcon={<ExpandMoreIcon />} id="client-invoice-header" aria-controls="client-invoice-content">
          <Typography variant="h6">Client Invoice</Typography>
        </AccordionSummary>
        <AccordionDetails id="client-invoice-content">
        <Stack direction="row" justifyContent="space-between" alignItems="flex-start" spacing={2} sx={{ mb: 2 }}>
          <Typography variant="body2" color="text.secondary">
            Select a client, upload the bill Excel, map its columns to the invoice fields, then preview and print / save as PDF.
          </Typography>
          {canEditCompany && company && (
            <Button size="small" startIcon={<SettingsIcon />} sx={{ flex: 'none' }} onClick={() => setCompanyOpen(true)}>
              Company &amp; bank details
            </Button>
          )}
        </Stack>
        {error && <Alert severity="error" sx={{ mb: 2 }} onClose={() => setError(null)}>{error}</Alert>}

        <Typography variant="subtitle2" gutterBottom>1. Invoice details</Typography>
        <Grid container spacing={2} sx={{ mb: 3 }}>
          <Grid item xs={12} md={6}>
            <TextField select fullWidth size="small" label="Client" value={clientId}
              onChange={(e) => { setClientId(e.target.value === '' ? '' : Number(e.target.value)); setNumberEdited(false); }}
              helperText={activeClients.length ? client?.gstin ? `GSTIN ${client.gstin}` : ' '
                : 'No active clients. Add one under Organization > Clients.'}>
              {activeClients.map((c) => <MenuItem key={c.id} value={c.id}>{c.code} – {c.name}</MenuItem>)}
            </TextField>
          </Grid>
          <Grid item xs={6} md={3}>
            <TextField fullWidth size="small" label="Invoice No" value={invoiceNo}
              helperText={numberEdited ? 'Edited manually' : 'Auto: AE / client / FY / no.'}
              onChange={(e) => { setInvoiceNo(e.target.value); setNumberEdited(true); }} />
          </Grid>
          <Grid item xs={6} md={3}>
            <TextField fullWidth size="small" type="date" label="Invoice Date" InputLabelProps={{ shrink: true }}
              value={invoiceDate} onChange={(e) => { setInvoiceDate(e.target.value); setNumberEdited(false); }} />
          </Grid>
          <Grid item xs={6} md={3}>
            <TextField fullWidth size="small" label="Bill Period" placeholder="RA-2" value={billPeriod}
              onChange={(e) => setBillPeriod(e.target.value)} />
          </Grid>
          <Grid item xs={6} md={3}>
            <TextField fullWidth size="small" label="Work Order No" value={workOrderNo}
              onChange={(e) => setWorkOrderNo(e.target.value)} />
          </Grid>
          <Grid item xs={6} md={3}>
            <TextField fullWidth size="small" type="date" label="Work Order Date" InputLabelProps={{ shrink: true }}
              value={workOrderDate} onChange={(e) => setWorkOrderDate(e.target.value)} />
          </Grid>
          <Grid item xs={6} md={3}>
            <TextField fullWidth size="small" label="Project name" value={projectName}
              onChange={(e) => setProjectName(e.target.value)} />
          </Grid>
          <Grid item xs={6} md={3}>
            <TextField select fullWidth size="small" label="Bill type" value={billType}
              onChange={(e) => setBillType(e.target.value)}>
              {BILL_TYPES.map((t) => <MenuItem key={t} value={t}>{t}</MenuItem>)}
            </TextField>
          </Grid>
          <Grid item xs={6} md={3}>
            <TextField fullWidth size="small" label="Location / Scheme heading" placeholder="LOCATION/SCHEME- TALABASTA"
              value={sectionHeading} onChange={(e) => setSectionHeading(e.target.value)} />
          </Grid>
          <Grid item xs={6} md={3}>
            <TextField select fullWidth size="small" label="GST type" value={taxChoice}
              onChange={(e) => setTaxChoice(e.target.value as 'AUTO' | TaxMode)}>
              <MenuItem value="AUTO">Auto ({taxMode === 'IGST' ? 'IGST' : 'CGST + SGST'})</MenuItem>
              <MenuItem value="CGST_SGST">CGST + SGST</MenuItem>
              <MenuItem value="IGST">IGST</MenuItem>
            </TextField>
          </Grid>
          <Grid item xs={6} md={3}>
            <TextField fullWidth size="small" type="number" label="GST rate %" value={gstRate}
              onChange={(e) => setGstRate(e.target.value)} />
          </Grid>
        </Grid>

        <Typography variant="subtitle2" gutterBottom>2. Upload Excel & map columns</Typography>
        <Stack direction={{ xs: 'column', sm: 'row' }} spacing={2} alignItems={{ sm: 'center' }} sx={{ mb: 2 }}>
          <Button variant="outlined" component="label" startIcon={<UploadFileIcon />} disabled={loading}>
            {loading ? 'Reading…' : 'Upload Excel'}
            <input hidden type="file" accept=".xlsx,.xls"
              onChange={(e) => {
                const f = e.target.files?.[0];
                e.target.value = '';
                if (f) { setFile(f); loadSheet(f, 0); }
              }} />
          </Button>
          {file && <Typography variant="body2">{file.name}</Typography>}
          {sheet && sheet.sheetNames.length > 1 && (
            <TextField select size="small" label="Sheet" value={sheet.sheetIndex} sx={{ minWidth: 160 }}
              onChange={(e) => file && loadSheet(file, Number(e.target.value))}>
              {sheet.sheetNames.map((n, i) => <MenuItem key={n} value={i}>{n}</MenuItem>)}
            </TextField>
          )}
          {sheet && (
            <TextField size="small" type="number" label="Header row" value={headerRow} sx={{ width: 130 }}
              helperText="0 = no header"
              inputProps={{ min: 0, max: sheet.rows.length }}
              onChange={(e) => setHeaderRow(Math.max(0, Math.min(Number(e.target.value) || 0, sheet.rows.length)))} />
          )}
        </Stack>

        {sheet && (
          <>
            <Grid container spacing={2} sx={{ mb: 1 }}>
              {FIELDS.map((f) => (
                <Grid item xs={6} sm={4} md={2} key={f.key}>
                  <TextField select fullWidth size="small" label={f.label} value={mapping[f.key]}
                    required={f.key === 'description'}
                    onChange={(e) => setMapping((m) => ({ ...m, [f.key]: e.target.value }))}>
                    <MenuItem value=""><em>Not mapped</em></MenuItem>
                    {sheet.columns.map((c) => <MenuItem key={c} value={c}>{columnLabel(c)}</MenuItem>)}
                  </TextField>
                </Grid>
              ))}
            </Grid>
            <Typography variant="caption" color="text.secondary" display="block">
              If Total Amount is not mapped it is calculated as Qty × Unit Price. Rows with only a description are shown as headings.
            </Typography>
            <FormControlLabel sx={{ mb: 2 }}
              control={<Checkbox size="small" checked={skipTotals} onChange={(e) => setSkipTotals(e.target.checked)} />}
              label="Ignore total / GST rows from the sheet (they are recalculated)" />
          </>
        )}

        {lines.length > 0 && (
          <>
            <Typography variant="subtitle2" gutterBottom>3. Mapped line items ({lines.length})</Typography>
            <Box sx={{ maxHeight: 360, overflow: 'auto', mb: 2, border: 1, borderColor: 'divider', borderRadius: 1 }}>
              <Table size="small" stickyHeader>
                <TableHead>
                  <TableRow>
                    {FIELDS.map((f) => (
                      <TableCell key={f.key} align={['qty', 'rate', 'amount'].includes(f.key) ? 'right' : 'left'}>
                        {f.label}
                      </TableCell>
                    ))}
                  </TableRow>
                </TableHead>
                <TableBody>
                  {lines.map((l, i) => (
                    <TableRow key={i}>
                      <TableCell>{l.slNo}</TableCell>
                      <TableCell sx={l.heading ? { fontWeight: 700 } : undefined}>{l.description}</TableCell>
                      <TableCell>{l.heading ? '' : l.unit}</TableCell>
                      <TableCell align="right">{l.heading ? '' : l.qty ?? ''}</TableCell>
                      <TableCell align="right">{l.heading || l.rate == null ? '' : formatInr(l.rate)}</TableCell>
                      <TableCell align="right">{l.heading ? '' : formatInr(l.amount)}</TableCell>
                    </TableRow>
                  ))}
                </TableBody>
              </Table>
            </Box>
            <Stack direction="row" spacing={3} sx={{ mb: 2 }} flexWrap="wrap">
              <Typography variant="body2">Total: <b>₹ {formatInr(totals.subTotal)}</b></Typography>
              {taxMode === 'IGST'
                ? <Typography variant="body2">IGST: <b>₹ {formatInr(totals.igst)}</b></Typography>
                : <Typography variant="body2">CGST + SGST: <b>₹ {formatInr(totals.cgst + totals.sgst)}</b></Typography>}
              <Typography variant="body2">Grand Total: <b>₹ {formatInr(totals.grandTotal)}</b></Typography>
            </Stack>
          </>
        )}

        {missing.length > 0 && (
          <Typography variant="body2" color="text.secondary" sx={{ mb: 1 }}>
            To preview, please {missing.join(', ')}.
          </Typography>
        )}
        <Button variant="contained" startIcon={<VisibilityIcon />} disabled={!html} onClick={() => setPreviewOpen(true)}>
          Preview Invoice
        </Button>
        </AccordionDetails>
      </Accordion>

      {company && <CompanyDetailsDialog open={companyOpen} company={company} onClose={() => setCompanyOpen(false)} />}

      <Dialog open={previewOpen} onClose={closePreview} maxWidth="lg" fullWidth>
        <DialogTitle>Invoice Preview</DialogTitle>
        {error && <Alert severity="error" sx={{ mx: 2, mb: 1 }} onClose={() => setError(null)}>{error}</Alert>}
        <DialogContent dividers sx={{ p: 0, bgcolor: 'grey.200' }}>
          <Box component="iframe" ref={frameRef} title="Invoice preview" srcDoc={html}
            sx={{ display: 'block', width: '100%', height: '75vh', border: 0, bgcolor: '#fff' }} />
        </DialogContent>
        <DialogActions>
          <Typography variant="caption" color="text.secondary" sx={{ mr: 'auto', ml: 1 }}>
            Review the invoice. “Save &amp; Print” saves it to the Invoice Register, then opens print: choose “Save as PDF” as the printer to download the PDF.
          </Typography>
          <Button onClick={closePreview}>Close</Button>
          <Button variant="contained" startIcon={<PrintIcon />} disabled={saving} onClick={saveAndPrint}>
            {saving ? 'Saving…' : 'Save & Print'}
          </Button>
        </DialogActions>
      </Dialog>
    </Box>
  );
}
