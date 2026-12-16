import { useState } from 'react';
import {
  Alert, Box, Button, Card, CardContent, CircularProgress, Grid, MenuItem, Stack, TextField, Typography,
} from '@mui/material';
import { useQuery } from '@tanstack/react-query';
import { isAxiosError } from 'axios';
import { payrollApi } from '@/api/modulesApi';
import { locationApi } from '@/api/employeeApi';
import { useAppSelector } from '@/store/hooks';

const ORG_ID = 1;
const MONTHS = ['January', 'February', 'March', 'April', 'May', 'June',
  'July', 'August', 'September', 'October', 'November', 'December'];

type ReportKind = 'salary-statement' | 'form-ix' | 'cluster-statement';
const reportLabel: Record<ReportKind, string> = {
  'salary-statement': 'Salary Statement', 'form-ix': 'Form IX', 'cluster-statement': 'Cluster Statement (III)',
};

/** Pulls the message out of a failed blob download, where the JSON error body arrives as a Blob. */
async function downloadError(e: unknown): Promise<string> {
  if (isAxiosError(e) && e.response?.data instanceof Blob) {
    try {
      return JSON.parse(await e.response.data.text()).message ?? 'Could not create the file';
    } catch {
      return 'Could not create the file';
    }
  }
  return 'Could not create the file';
}

function saveBlob(blob: Blob, name: string) {
  const url = URL.createObjectURL(blob);
  const link = document.createElement('a');
  link.href = url;
  link.download = name;
  link.click();
  URL.revokeObjectURL(url);
}

export default function PayrollPage() {
  const now = new Date();
  // Wages and payslips are made after the month ends, so offer last month first.
  const lastMonth = new Date(now.getFullYear(), now.getMonth() - 1, 1);
  const lastMonthValue = { month: String(lastMonth.getMonth() + 1), year: String(lastMonth.getFullYear()) };

  const canReport = !!useAppSelector((s) => s.auth.user?.permissions)?.includes('PAYROLL_PROCESS');

  const [report, setReport] = useState({ ...lastMonthValue, locationId: '', period: 'SAMPLE' });
  const [reportError, setReportError] = useState<string | null>(null);
  const [downloading, setDownloading] = useState<ReportKind | null>(null);

  const [slip, setSlip] = useState(lastMonthValue);
  const [slipError, setSlipError] = useState<string | null>(null);
  const [slipBusy, setSlipBusy] = useState(false);

  const { data: locations } = useQuery({
    queryKey: ['locations', ORG_ID], queryFn: () => locationApi.list(ORG_ID), enabled: canReport,
  });

  const download = async (kind: ReportKind) => {
    setReportError(null);
    setDownloading(kind);
    try {
      const locationId = report.locationId ? Number(report.locationId) : undefined;
      const blob = await payrollApi.wageReport(kind, {
        month: Number(report.month), year: Number(report.year), locationId, period: report.period,
      });
      const place = (locations ?? []).find((l) => l.id === locationId)?.name ?? 'ALL';
      saveBlob(blob, `${place} ${MONTHS[Number(report.month) - 1].slice(0, 3).toUpperCase()} ${report.year} ${reportLabel[kind]}.xlsx`);
    } catch (e) {
      setReportError(await downloadError(e));
    } finally {
      setDownloading(null);
    }
  };

  const downloadPayslip = async () => {
    setSlipError(null);
    setSlipBusy(true);
    try {
      const blob = await payrollApi.myPayslip(Number(slip.month), Number(slip.year));
      saveBlob(blob, `Payslip ${MONTHS[Number(slip.month) - 1].slice(0, 3).toUpperCase()} ${slip.year}.pdf`);
    } catch (e) {
      setSlipError(await downloadError(e));
    } finally {
      setSlipBusy(false);
    }
  };

  return (
    <Box>
      <Typography variant="h5" gutterBottom>Payroll</Typography>
      <Grid container spacing={2}>
        <Grid item xs={12} md={4}>
          <Card>
            <CardContent>
              <Typography variant="h6" gutterBottom>My Payslip</Typography>
              <Typography variant="caption" color="text.secondary" sx={{ display: 'block', mb: 1 }}>
                Your own payslip (PDF) for a month that has ended, based on your attendance.
              </Typography>
              {slipError && <Alert severity="error" sx={{ mb: 1 }}>{slipError}</Alert>}
              <Stack spacing={2}>
                <Stack direction="row" spacing={1}>
                  <TextField select size="small" label="Month" value={slip.month} sx={{ flex: 1 }}
                    onChange={(e) => setSlip({ ...slip, month: e.target.value })}>
                    {MONTHS.map((m, i) => <MenuItem key={m} value={String(i + 1)}>{m}</MenuItem>)}
                  </TextField>
                  <TextField size="small" label="Year" type="number" value={slip.year} sx={{ width: 100 }}
                    onChange={(e) => setSlip({ ...slip, year: e.target.value })} />
                </Stack>
                <Button variant="contained" disabled={slipBusy || !slip.year} onClick={downloadPayslip}>
                  {slipBusy ? <CircularProgress size={20} /> : 'Download Payslip'}
                </Button>
              </Stack>
            </CardContent>
          </Card>
        </Grid>
        {canReport && (
          <Grid item xs={12} md={4}>
            <Card>
              <CardContent>
                <Typography variant="h6" gutterBottom>Wage Reports (Excel)</Typography>
                <Typography variant="caption" color="text.secondary" sx={{ display: 'block', mb: 1 }}>
                  Built from each employee's attendance, holidays and approved leave.
                </Typography>
                {reportError && <Alert severity="error" sx={{ mb: 1 }}>{reportError}</Alert>}
                <Stack spacing={2}>
                  <Stack direction="row" spacing={1}>
                    <TextField select size="small" label="Month" value={report.month} sx={{ flex: 1 }}
                      onChange={(e) => setReport({ ...report, month: e.target.value })}>
                      {MONTHS.map((m, i) => <MenuItem key={m} value={String(i + 1)}>{m}</MenuItem>)}
                    </TextField>
                    <TextField size="small" label="Year" type="number" value={report.year} sx={{ width: 100 }}
                      onChange={(e) => setReport({ ...report, year: e.target.value })} />
                  </Stack>
                  <TextField select size="small" label="Location" value={report.locationId}
                    onChange={(e) => setReport({ ...report, locationId: e.target.value })}>
                    <MenuItem value="">All locations</MenuItem>
                    {(locations ?? []).filter((l) => l.active).map((l) => (
                      <MenuItem key={l.id} value={String(l.id)}>{l.name}</MenuItem>
                    ))}
                  </TextField>
                  <TextField select size="small" label="Wage period" value={report.period}
                    onChange={(e) => setReport({ ...report, period: e.target.value })}>
                    <MenuItem value="SAMPLE">Statements: calendar month · Form IX: 26th to 25th</MenuItem>
                    <MenuItem value="CALENDAR">Calendar month for both</MenuItem>
                    <MenuItem value="CYCLE">26th of last month to 25th for both</MenuItem>
                  </TextField>
                  {(Object.keys(reportLabel) as ReportKind[]).map((kind) => (
                    <Button key={kind} variant="outlined" disabled={downloading !== null || !report.year}
                      onClick={() => download(kind)}>
                      {downloading === kind ? <CircularProgress size={20} /> : `Download ${reportLabel[kind]}`}
                    </Button>
                  ))}
                </Stack>
              </CardContent>
            </Card>
          </Grid>
        )}
      </Grid>
    </Box>
  );
}
