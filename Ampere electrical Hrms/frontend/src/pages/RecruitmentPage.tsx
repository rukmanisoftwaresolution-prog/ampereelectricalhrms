import { useState } from 'react';
import {
  Alert, Box, Button, Card, CardContent, Grid, MenuItem, Paper, Stack, TextField, Typography,
  Table, TableBody, TableCell, TableContainer, TableHead, TableRow, Chip,
} from '@mui/material';
import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { recruitmentApi } from '@/api/modulesApi';

const statuses = ['APPLIED', 'SCREENING', 'SHORTLISTED', 'INTERVIEW', 'OFFERED', 'HIRED', 'REJECTED'];

export default function RecruitmentPage() {
  const qc = useQueryClient();
  const [form, setForm] = useState({ fullName: '', email: '', appliedPosition: '', source: 'PORTAL' });
  const [error, setError] = useState<string | null>(null);

  const { data } = useQuery({ queryKey: ['candidates'], queryFn: () => recruitmentApi.candidates() });

  const create = useMutation({
    mutationFn: () => recruitmentApi.createCandidate(form),
    onSuccess: () => {
      qc.invalidateQueries({ queryKey: ['candidates'] });
      setForm({ fullName: '', email: '', appliedPosition: '', source: 'PORTAL' });
      setError(null);
    },
    onError: (e: any) => setError(e?.response?.data?.message ?? 'Failed'),
  });

  const move = useMutation({
    mutationFn: ({ id, status }: { id: number; status: string }) => recruitmentApi.updateStatus(id, status),
    onSuccess: () => qc.invalidateQueries({ queryKey: ['candidates'] }),
  });

  return (
    <Box>
      <Typography variant="h5" gutterBottom>Recruitment & Onboarding</Typography>
      <Grid container spacing={2}>
        <Grid item xs={12} md={4}>
          <Card>
            <CardContent>
              <Typography variant="h6" gutterBottom>Add Candidate</Typography>
              {error && <Alert severity="error" sx={{ mb: 1 }}>{error}</Alert>}
              <Stack spacing={2}>
                <TextField size="small" label="Full Name" value={form.fullName}
                  onChange={(e) => setForm({ ...form, fullName: e.target.value })} />
                <TextField size="small" label="Email" value={form.email}
                  onChange={(e) => setForm({ ...form, email: e.target.value })} />
                <TextField size="small" label="Position" value={form.appliedPosition}
                  onChange={(e) => setForm({ ...form, appliedPosition: e.target.value })} />
                <Button variant="contained" disabled={create.isPending || !form.fullName || !form.email}
                  onClick={() => create.mutate()}>Add</Button>
              </Stack>
            </CardContent>
          </Card>
        </Grid>
        <Grid item xs={12} md={8}>
          <Paper>
            <Typography variant="h6" sx={{ p: 2 }}>Candidates (ATS)</Typography>
            <TableContainer>
              <Table size="small">
                <TableHead>
                  <TableRow>
                    <TableCell>Name</TableCell><TableCell>Position</TableCell>
                    <TableCell>Status</TableCell><TableCell>Move To</TableCell>
                  </TableRow>
                </TableHead>
                <TableBody>
                  {(data?.content ?? []).map((c: any) => (
                    <TableRow key={c.id}>
                      <TableCell>{c.fullName}</TableCell>
                      <TableCell>{c.appliedPosition ?? '—'}</TableCell>
                      <TableCell><Chip size="small" label={c.status} /></TableCell>
                      <TableCell>
                        <TextField select size="small" value={c.status} sx={{ minWidth: 130 }}
                          onChange={(e) => move.mutate({ id: c.id, status: e.target.value })}>
                          {statuses.map((s) => <MenuItem key={s} value={s}>{s}</MenuItem>)}
                        </TextField>
                      </TableCell>
                    </TableRow>
                  ))}
                  {(data?.content ?? []).length === 0 && (
                    <TableRow><TableCell colSpan={4} align="center">No candidates</TableCell></TableRow>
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
