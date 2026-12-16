import { useState } from 'react';
import {
  Alert, Box, Button, Card, CardContent, Grid, LinearProgress, MenuItem, Paper, Stack, TextField,
  Typography, Table, TableBody, TableCell, TableContainer, TableHead, TableRow, Chip,
} from '@mui/material';
import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { performanceApi } from '@/api/modulesApi';

export default function PerformancePage() {
  const qc = useQueryClient();
  const [employeeId, setEmployeeId] = useState('1');
  const [form, setForm] = useState({ title: '', goalType: 'KPI', period: `${new Date().getFullYear()}`, target: '' });
  const [error, setError] = useState<string | null>(null);
  const eid = employeeId ? Number(employeeId) : undefined;

  const { data: goals } = useQuery({ queryKey: ['goals', employeeId], queryFn: () => performanceApi.goals(eid) });

  const create = useMutation({
    mutationFn: () => performanceApi.createGoal({ ...form, employeeId: eid }),
    onSuccess: () => {
      qc.invalidateQueries({ queryKey: ['goals'] });
      setForm({ title: '', goalType: 'KPI', period: `${new Date().getFullYear()}`, target: '' });
      setError(null);
    },
    onError: (e: any) => setError(e?.response?.data?.message ?? 'Failed'),
  });

  const progress = useMutation({
    mutationFn: ({ id, pct }: { id: number; pct: number }) =>
      performanceApi.updateProgress(id, { progressPct: pct }),
    onSuccess: () => qc.invalidateQueries({ queryKey: ['goals'] }),
  });

  return (
    <Box>
      <Typography variant="h5" gutterBottom>Performance</Typography>
      <Grid container spacing={2}>
        <Grid item xs={12} md={4}>
          <Card>
            <CardContent>
              <Typography variant="h6" gutterBottom>New Goal</Typography>
              {error && <Alert severity="error" sx={{ mb: 1 }}>{error}</Alert>}
              <Stack spacing={2}>
                <TextField size="small" label="Employee ID" value={employeeId}
                  onChange={(e) => setEmployeeId(e.target.value)}
                  helperText="Acting on behalf of this employee" />
                <TextField size="small" label="Title" value={form.title}
                  onChange={(e) => setForm({ ...form, title: e.target.value })} />
                <TextField select size="small" label="Type" value={form.goalType}
                  onChange={(e) => setForm({ ...form, goalType: e.target.value })}>
                  <MenuItem value="KPI">KPI</MenuItem>
                  <MenuItem value="OKR">OKR</MenuItem>
                </TextField>
                <TextField size="small" label="Period" value={form.period}
                  onChange={(e) => setForm({ ...form, period: e.target.value })} />
                <TextField size="small" label="Target" value={form.target}
                  onChange={(e) => setForm({ ...form, target: e.target.value })} />
                <Button variant="contained" disabled={create.isPending || !form.title}
                  onClick={() => create.mutate()}>Add Goal</Button>
              </Stack>
            </CardContent>
          </Card>
        </Grid>
        <Grid item xs={12} md={8}>
          <Paper>
            <Typography variant="h6" sx={{ p: 2 }}>Goals</Typography>
            <TableContainer>
              <Table size="small">
                <TableHead>
                  <TableRow>
                    <TableCell>Title</TableCell><TableCell>Type</TableCell><TableCell>Period</TableCell>
                    <TableCell>Progress</TableCell><TableCell>Status</TableCell><TableCell>+10%</TableCell>
                  </TableRow>
                </TableHead>
                <TableBody>
                  {(goals ?? []).map((g: any) => (
                    <TableRow key={g.id}>
                      <TableCell>{g.title}</TableCell>
                      <TableCell><Chip size="small" label={g.goalType} /></TableCell>
                      <TableCell>{g.period}</TableCell>
                      <TableCell sx={{ minWidth: 120 }}>
                        <LinearProgress variant="determinate" value={g.progressPct} />
                        <Typography variant="caption">{g.progressPct}%</Typography>
                      </TableCell>
                      <TableCell><Chip size="small" label={g.status} /></TableCell>
                      <TableCell>
                        <Button size="small" disabled={g.progressPct >= 100}
                          onClick={() => progress.mutate({ id: g.id, pct: Math.min(100, g.progressPct + 10) })}>+</Button>
                      </TableCell>
                    </TableRow>
                  ))}
                  {(goals ?? []).length === 0 && (
                    <TableRow><TableCell colSpan={6} align="center">No goals</TableCell></TableRow>
                  )}
                </TableBody>
              </Table>
            </TableContainer>
          </Paper>
        </Grid>
      </Grid>
    </Box>
  );
}
