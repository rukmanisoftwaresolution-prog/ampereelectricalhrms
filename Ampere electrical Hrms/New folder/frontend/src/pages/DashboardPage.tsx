import { Box, Card, CardContent, Grid, Typography } from '@mui/material';
import {
  Bar, BarChart, CartesianGrid, Cell, Pie, PieChart, ResponsiveContainer, Tooltip, XAxis, YAxis,
} from 'recharts';
import PeopleIcon from '@mui/icons-material/People';
import EventAvailableIcon from '@mui/icons-material/EventAvailable';
import BeachAccessIcon from '@mui/icons-material/BeachAccess';
import PaymentsIcon from '@mui/icons-material/Payments';
import { ReactNode } from 'react';

const headcountByDept = [
  { name: 'Engineering', value: 48 },
  { name: 'Sales', value: 32 },
  { name: 'Operations', value: 27 },
  { name: 'HR', value: 12 },
  { name: 'Finance', value: 9 },
];

const attendanceTrend = [
  { day: 'Mon', present: 120 },
  { day: 'Tue', present: 128 },
  { day: 'Wed', present: 124 },
  { day: 'Thu', present: 131 },
  { day: 'Fri', present: 118 },
];

const COLORS = ['#1F54D5', '#4a7be0', '#86a6ea', '#FFDE00', '#c9a227'];

function StatCard({ title, value, icon, color }: { title: string; value: string; icon: ReactNode; color: string }) {
  return (
    <Card>
      <CardContent sx={{ display: 'flex', alignItems: 'center', gap: 2 }}>
        <Box sx={{ bgcolor: color, color: '#fff', p: 1.5, borderRadius: 2, display: 'flex' }}>
          {icon}
        </Box>
        <Box>
          <Typography variant="h5">{value}</Typography>
          <Typography variant="body2" color="text.secondary">{title}</Typography>
        </Box>
      </CardContent>
    </Card>
  );
}

export default function DashboardPage() {
  return (
    <Box>
      <Typography variant="h5" gutterBottom>HR Dashboard</Typography>
      <Grid container spacing={2} sx={{ mb: 2 }}>
        <Grid item xs={12} sm={6} md={3}>
          <StatCard title="Total Employees" value="128" icon={<PeopleIcon />} color="#1F54D5" />
        </Grid>
        <Grid item xs={12} sm={6} md={3}>
          <StatCard title="Present Today" value="118" icon={<EventAvailableIcon />} color="#2e7d32" />
        </Grid>
        <Grid item xs={12} sm={6} md={3}>
          <StatCard title="On Leave" value="6" icon={<BeachAccessIcon />} color="#ed6c02" />
        </Grid>
        <Grid item xs={12} sm={6} md={3}>
          <StatCard title="Payroll (MTD)" value="$1.2M" icon={<PaymentsIcon />} color="#1565c0" />
        </Grid>
      </Grid>

      <Grid container spacing={2}>
        <Grid item xs={12} md={7}>
          <Card>
            <CardContent>
              <Typography variant="h6" gutterBottom>Weekly Attendance</Typography>
              <ResponsiveContainer width="100%" height={300}>
                <BarChart data={attendanceTrend}>
                  <CartesianGrid strokeDasharray="3 3" />
                  <XAxis dataKey="day" />
                  <YAxis />
                  <Tooltip />
                  <Bar dataKey="present" fill="#1F54D5" radius={[6, 6, 0, 0]} />
                </BarChart>
              </ResponsiveContainer>
            </CardContent>
          </Card>
        </Grid>
        <Grid item xs={12} md={5}>
          <Card>
            <CardContent>
              <Typography variant="h6" gutterBottom>Headcount by Department</Typography>
              <ResponsiveContainer width="100%" height={300}>
                <PieChart>
                  <Pie data={headcountByDept} dataKey="value" nameKey="name" outerRadius={110} label>
                    {headcountByDept.map((_, i) => (
                      <Cell key={i} fill={COLORS[i % COLORS.length]} />
                    ))}
                  </Pie>
                  <Tooltip />
                </PieChart>
              </ResponsiveContainer>
            </CardContent>
          </Card>
        </Grid>
      </Grid>
    </Box>
  );
}
