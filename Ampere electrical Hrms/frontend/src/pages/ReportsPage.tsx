import {
  Box, Button, Card, CardContent, Grid, Stack, Typography,
} from '@mui/material';
import DownloadIcon from '@mui/icons-material/Download';
import { useQuery } from '@tanstack/react-query';
import { reportsApi } from '@/api/modulesApi';
import InvoiceGenerator from './invoice/InvoiceGenerator';
import InvoiceRegister from './invoice/InvoiceRegister';
import SalaryClusterCard from './salary/SalaryClusterCard';

export default function ReportsPage() {
  const { data: dash } = useQuery({ queryKey: ['hrDashboard'], queryFn: reportsApi.hrDashboard });
  const { data: att } = useQuery({ queryKey: ['attReport'], queryFn: () => reportsApi.attendance() });

  const download = async (format: 'csv' | 'excel') => {
    const res = await reportsApi.exportEmployees(format);
    const url = window.URL.createObjectURL(new Blob([res.data]));
    const a = document.createElement('a');
    a.href = url;
    a.download = `employees.${format === 'excel' ? 'xls' : 'csv'}`;
    a.click();
    window.URL.revokeObjectURL(url);
  };

  const byStatus = dash?.employeesByStatus ?? {};

  return (
    <Box>
      <Typography variant="h5" gutterBottom>Reporting & Analytics</Typography>

      <Grid container spacing={2} sx={{ mb: 2 }}>
        <Grid item xs={12} sm={6} md={3}>
          <Card><CardContent>
            <Typography variant="h4">{dash?.totalEmployees ?? 0}</Typography>
            <Typography variant="body2" color="text.secondary">Total Employees</Typography>
          </CardContent></Card>
        </Grid>
        <Grid item xs={12} sm={6} md={3}>
          <Card><CardContent>
            <Typography variant="h4">{byStatus.ACTIVE ?? 0}</Typography>
            <Typography variant="body2" color="text.secondary">Active</Typography>
          </CardContent></Card>
        </Grid>
        <Grid item xs={12} sm={6} md={3}>
          <Card><CardContent>
            <Typography variant="h4">{dash?.openTickets ?? 0}</Typography>
            <Typography variant="body2" color="text.secondary">Open Tickets</Typography>
          </CardContent></Card>
        </Grid>
        <Grid item xs={12} sm={6} md={3}>
          <Card><CardContent>
            <Typography variant="h4">{att?.present ?? 0}</Typography>
            <Typography variant="body2" color="text.secondary">Present Today</Typography>
          </CardContent></Card>
        </Grid>
      </Grid>

      <Card>
        <CardContent>
          <Typography variant="h6" gutterBottom>Exports</Typography>
          <Stack direction="row" spacing={2}>
            <Button variant="outlined" startIcon={<DownloadIcon />} onClick={() => download('csv')}>
              Employees CSV
            </Button>
            <Button variant="outlined" startIcon={<DownloadIcon />} onClick={() => download('excel')}>
              Employees Excel
            </Button>
          </Stack>
        </CardContent>
      </Card>

      <SalaryClusterCard />

      <InvoiceGenerator />

      <InvoiceRegister />
    </Box>
  );
}
