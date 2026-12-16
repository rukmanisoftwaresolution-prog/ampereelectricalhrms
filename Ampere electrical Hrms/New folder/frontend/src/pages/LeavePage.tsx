import { useState } from 'react';
import {
  Alert, Box, Button, Card, CardContent, Grid, MenuItem, Paper, Stack, TextField,
  Table, TableBody, TableCell, TableContainer, TableHead, TableRow, Chip, Typography,
} from '@mui/material';
import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { employeeApi } from '@/api/employeeApi';
import { leaveApi } from '@/api/modulesApi';
import { useAppSelector } from '@/store/hooks';
import HolidaysCard from './HolidaysCard';

export default function LeavePage() {
  const qc = useQueryClient();
  const [form, setForm] = useState({ leaveTypeId: '', startDate: '', endDate: '', reason: '' });
  const [error, setError] = useState<string | null>(null);
  const [decisionError, setDecisionError] = useState<string | null>(null);

  const user = useAppSelector((s) => s.auth.user);
  // Admins (HR) approve employees' leave; an Admin's own leave goes to a Super Admin.
  const canApprove = !!user?.permissions?.includes('LEAVE_APPROVE');
  const waitingFor = user?.roles?.includes('ADMIN') ? 'Super Admin' : 'HR (Admin)';

  // Leave can start today at the earliest and end one year from today at the latest (local dates, not UTC).
  const iso = (d: Date) =>
    `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`;
  const now = new Date();
  const minDate = iso(now);
  const maxDate = iso(new Date(now.getFullYear() + 1, now.getMonth(), now.getDate()));
  const datesValid = !!form.startDate && !!form.endDate
    && form.startDate >= minDate && form.endDate >= form.startDate && form.endDate <= maxDate;

  // Leave always belongs to the logged-in user's own employee profile.
  const { data: me, isLoading: meLoading } = useQuery({
    queryKey: ['myEmployee'],
    queryFn: () => employeeApi.me(),
  });
  const hasProfile = !!me;

  const { data: types } = useQuery({ queryKey: ['leaveTypes'], queryFn: leaveApi.types });
  const typeName = (id: number) => (types ?? []).find((t: any) => t.id === id)?.name ?? `Type #${id}`;
  const { data: requests } = useQuery({
    queryKey: ['leaveRequests', me?.id],
    queryFn: () => leaveApi.requests(),
    enabled: hasProfile,
  });
  const { data: balances } = useQuery({
    queryKey: ['leaveBalances', me?.id],
    queryFn: () => leaveApi.balances(),
    enabled: hasProfile,
  });
  const { data: pending } = useQuery({
    queryKey: ['leavePending'],
    queryFn: () => leaveApi.pending(),
    enabled: canApprove,
  });

  const submit = useMutation({
    mutationFn: () => leaveApi.request({
      leaveTypeId: Number(form.leaveTypeId),
      startDate: form.startDate,
      endDate: form.endDate,
      reason: form.reason,
    }),
    onSuccess: () => {
      qc.invalidateQueries({ queryKey: ['leaveRequests'] });
      qc.invalidateQueries({ queryKey: ['leaveBalances'] });
      setForm({ leaveTypeId: '', startDate: '', endDate: '', reason: '' });
      setError(null);
    },
    onError: (e: any) => setError(e?.response?.data?.message ?? 'Failed to submit'),
  });

  const decide = useMutation({
    mutationFn: ({ id, decision, remarks }: { id: number; decision: string; remarks?: string }) =>
      leaveApi.decide(id, decision, remarks),
    onSuccess: () => {
      qc.invalidateQueries({ queryKey: ['leavePending'] });
      qc.invalidateQueries({ queryKey: ['leaveRequests'] });
      qc.invalidateQueries({ queryKey: ['leaveBalances'] });
      setDecisionError(null);
    },
    onError: (e: any) => setDecisionError(e?.response?.data?.message ?? 'Could not record the decision'),
  });

  const reject = (id: number) => {
    const reason = window.prompt('Reason for rejecting (optional)');
    if (reason !== null) decide.mutate({ id, decision: 'REJECTED', remarks: reason.trim() || undefined });
  };

  const statusColor = (s: string) =>
    s === 'APPROVED' ? 'success' : s === 'REJECTED' ? 'error' : s === 'CANCELLED' ? 'default' : 'warning';

  return (
    <Box>
      <Typography variant="h5" gutterBottom>Leave Management</Typography>

      <Grid container spacing={2}>
        <Grid item xs={12} md={4}>
          <Card>
            <CardContent>
              <Typography variant="h6" gutterBottom>Apply for Leave</Typography>
              {error && <Alert severity="error" sx={{ mb: 1 }}>{error}</Alert>}
              {!meLoading && !hasProfile && (
                <Alert severity="warning" sx={{ mb: 1 }}>
                  No employee profile is linked to your login, so you cannot apply for leave. Ask HR to link it.
                </Alert>
              )}
              <Stack spacing={2}>
                <TextField size="small" label="Employee ID" value={me?.employeeCode ?? ''}
                  InputProps={{ readOnly: true }}
                  helperText={me?.fullName ?? ' '} />
                <TextField select size="small" label="Leave Type" value={form.leaveTypeId}
                  onChange={(e) => setForm({ ...form, leaveTypeId: e.target.value })}>
                  {(types ?? []).map((t: any) => (
                    <MenuItem key={t.id} value={t.id}>{t.name}</MenuItem>
                  ))}
                </TextField>
                <TextField size="small" type="date" label="Start" InputLabelProps={{ shrink: true }}
                  inputProps={{ min: minDate, max: maxDate }}
                  value={form.startDate}
                  onChange={(e) => setForm({
                    ...form,
                    startDate: e.target.value,
                    endDate: form.endDate && form.endDate < e.target.value ? e.target.value : form.endDate,
                  })} />
                <TextField size="small" type="date" label="End" InputLabelProps={{ shrink: true }}
                  inputProps={{ min: form.startDate || minDate, max: maxDate }}
                  value={form.endDate} onChange={(e) => setForm({ ...form, endDate: e.target.value })} />
                <TextField size="small" label="Reason" multiline rows={2}
                  value={form.reason} onChange={(e) => setForm({ ...form, reason: e.target.value })} />
                <Button variant="contained"
                  disabled={submit.isPending || !hasProfile || !form.leaveTypeId || !datesValid}
                  onClick={() => submit.mutate()}>Submit Request</Button>
              </Stack>
            </CardContent>
          </Card>

          <Card sx={{ mt: 2 }}>
            <CardContent>
              <Typography variant="h6" gutterBottom>My Balances</Typography>
              <Typography variant="caption" color="text.secondary" sx={{ display: 'block', mb: 1 }}>
                Days left / days allowed this year
              </Typography>
              {(balances ?? []).length === 0 && (
                <Typography variant="body2" color="text.secondary">No balances yet.</Typography>
              )}
              {(balances ?? []).map((b: any) => (
                <Box key={b.id} sx={{ display: 'flex', justifyContent: 'space-between', py: 0.5 }}>
                  <Typography variant="body2">{typeName(b.leaveTypeId)}</Typography>
                  <Chip size="small" label={`${b.entitled - b.used} / ${b.entitled}`} />
                </Box>
              ))}
            </CardContent>
          </Card>

          <HolidaysCard canEdit={canApprove} />
        </Grid>

        <Grid item xs={12} md={8}>
          {canApprove && (
            <Paper sx={{ mb: 2 }}>
              <Typography variant="h6" sx={{ p: 2, pb: 1 }}>Waiting for my approval</Typography>
              {decisionError && <Alert severity="error" sx={{ mx: 2, mb: 1 }}>{decisionError}</Alert>}
              <TableContainer>
                <Table size="small">
                  <TableHead>
                    <TableRow>
                      <TableCell>Employee</TableCell><TableCell>Type</TableCell><TableCell>From</TableCell>
                      <TableCell>To</TableCell><TableCell>Days</TableCell><TableCell>Reason</TableCell>
                      <TableCell>Action</TableCell>
                    </TableRow>
                  </TableHead>
                  <TableBody>
                    {(pending ?? []).map((p: any) => (
                      <TableRow key={p.id}>
                        <TableCell>{p.employeeName} ({p.employeeCode})</TableCell>
                        <TableCell>{p.leaveTypeName}</TableCell>
                        <TableCell>{p.startDate}</TableCell>
                        <TableCell>{p.endDate}</TableCell>
                        <TableCell>{p.totalDays}</TableCell>
                        <TableCell>{p.reason || '—'}</TableCell>
                        <TableCell>
                          <Stack direction="row" spacing={1}>
                            <Button size="small" color="success" disabled={decide.isPending}
                              onClick={() => decide.mutate({ id: p.id, decision: 'APPROVED' })}>Approve</Button>
                            <Button size="small" color="error" disabled={decide.isPending}
                              onClick={() => reject(p.id)}>Reject</Button>
                          </Stack>
                        </TableCell>
                      </TableRow>
                    ))}
                    {(pending ?? []).length === 0 && (
                      <TableRow><TableCell colSpan={7} align="center">Nothing waiting for you</TableCell></TableRow>
                    )}
                  </TableBody>
                </Table>
              </TableContainer>
            </Paper>
          )}

          <Paper>
            <Typography variant="h6" sx={{ p: 2 }}>My Leave Requests</Typography>
            <TableContainer>
              <Table size="small">
                <TableHead>
                  <TableRow>
                    <TableCell>Type</TableCell><TableCell>From</TableCell><TableCell>To</TableCell>
                    <TableCell>Days</TableCell><TableCell>Status</TableCell><TableCell>Note</TableCell>
                  </TableRow>
                </TableHead>
                <TableBody>
                  {(requests ?? []).map((r: any) => (
                    <TableRow key={r.id}>
                      <TableCell>{typeName(r.leaveTypeId)}</TableCell>
                      <TableCell>{r.startDate}</TableCell>
                      <TableCell>{r.endDate}</TableCell>
                      <TableCell>{r.totalDays}</TableCell>
                      <TableCell>
                        <Chip size="small" label={r.status} color={statusColor(r.status)} />
                        {r.status === 'PENDING' && (
                          <Typography variant="caption" color="text.secondary" sx={{ display: 'block' }}>
                            Waiting for {waitingFor}
                          </Typography>
                        )}
                      </TableCell>
                      <TableCell>{r.decisionRemarks || '—'}</TableCell>
                    </TableRow>
                  ))}
                  {(requests ?? []).length === 0 && (
                    <TableRow><TableCell colSpan={6} align="center">No requests</TableCell></TableRow>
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
