import { useState } from 'react';
import {
  Alert, Box, Button, Card, CardContent, Grid, MenuItem, Paper, Stack, TextField, Typography,
  Table, TableBody, TableCell, TableContainer, TableHead, TableRow, Chip,
} from '@mui/material';
import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { claimsApi } from '@/api/modulesApi';
import { employeeApi } from '@/api/employeeApi';
import { useAppSelector } from '@/store/hooks';
import { BillPicker, ClaimBills } from './ClaimBills';

const categories = ['TRAVEL', 'FUEL', 'KM', 'MEAL', 'ACCOMMODATION', 'OTHER'];

const iso = (d: Date) =>
  `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`;

// Claims go to Admin (HR) first, then a Super Admin. An Admin's own claim goes straight to a Super Admin.
const statusLabel: Record<string, string> = {
  SUBMITTED: 'Waiting for HR (Admin)',
  MANAGER_APPROVED: 'Waiting for Super Admin',
  FINANCE_APPROVED: 'Approved',
  PAID: 'Paid',
  REJECTED: 'Rejected',
};

const emptyForm = { category: 'TRAVEL', description: '', claimDate: '', amount: '', kmDistance: '', ratePerKm: '' };

export default function ClaimsPage() {
  const qc = useQueryClient();
  const [form, setForm] = useState(emptyForm);
  const [files, setFiles] = useState<File[]>([]);
  const [error, setError] = useState<string | null>(null);
  const [decisionError, setDecisionError] = useState<string | null>(null);

  const user = useAppSelector((s) => s.auth.user);
  const canApprove = !!user?.permissions?.includes('CLAIM_APPROVE')
    && (!!user.roles?.includes('ADMIN') || !!user.roles?.includes('SUPER_ADMIN'));

  // A claim can be for an expense from the last month up to today (local dates, not UTC).
  const today = new Date();
  const maxDate = iso(today);
  const minDate = iso(new Date(today.getFullYear(), today.getMonth() - 1, today.getDate()));
  const dateValid = !!form.claimDate && form.claimDate >= minDate && form.claimDate <= maxDate;

  const { data: me, isLoading: meLoading } = useQuery({ queryKey: ['myEmployee'], queryFn: () => employeeApi.me() });
  const { data: claims } = useQuery({ queryKey: ['claims'], queryFn: () => claimsApi.myClaims() });
  const { data: pending } = useQuery({
    queryKey: ['claimsPending'], queryFn: () => claimsApi.pending(), enabled: canApprove,
  });

  const submit = useMutation({
    mutationFn: async () => {
      const claim = await claimsApi.submit({
        category: form.category,
        description: form.description,
        claimDate: form.claimDate,
        amount: form.amount ? Number(form.amount) : undefined,
        kmDistance: form.kmDistance ? Number(form.kmDistance) : undefined,
        ratePerKm: form.ratePerKm ? Number(form.ratePerKm) : undefined,
      });
      // The claim exists now; a bill that fails to upload is reported but does not undo it.
      const failed: string[] = [];
      for (const f of files) {
        try {
          await claimsApi.uploadBill(claim.id, f);
        } catch {
          failed.push(f.name);
        }
      }
      return failed;
    },
    onSuccess: (failed) => {
      qc.invalidateQueries({ queryKey: ['claims'] });
      qc.invalidateQueries({ queryKey: ['claimBills'] });
      setForm(emptyForm);
      setFiles([]);
      setError(failed.length
        ? `Your claim was submitted, but these files could not be uploaded: ${failed.join(', ')}. Add them from My Claims.`
        : null);
    },
    onError: (e: any) => setError(e?.response?.data?.message ?? 'Submit failed'),
  });

  const decide = useMutation({
    mutationFn: ({ id, status, decision, remarks }:
      { id: number; status: string; decision: string; remarks?: string }) =>
      status === 'SUBMITTED'
        ? claimsApi.managerDecision(id, decision, remarks)
        : claimsApi.financeDecision(id, decision, remarks),
    onSuccess: () => {
      qc.invalidateQueries({ queryKey: ['claims'] });
      qc.invalidateQueries({ queryKey: ['claimsPending'] });
      setDecisionError(null);
    },
    onError: (e: any) => setDecisionError(e?.response?.data?.message ?? 'Could not record the decision'),
  });

  const reject = (id: number, status: string) => {
    const reason = window.prompt('Reason for rejecting (optional)');
    if (reason !== null) decide.mutate({ id, status, decision: 'REJECT', remarks: reason.trim() || undefined });
  };

  const color = (s: string) =>
    s === 'FINANCE_APPROVED' || s === 'PAID' ? 'success' : s === 'REJECTED' ? 'error' : 'warning';

  const usesKm = form.category === 'KM' || form.category === 'FUEL';
  const hasAmount = usesKm ? !!form.kmDistance && !!form.ratePerKm : !!form.amount;

  return (
    <Box>
      <Typography variant="h5" gutterBottom>Travel & Claims</Typography>
      <Grid container spacing={2}>
        <Grid item xs={12} md={4}>
          <Card>
            <CardContent>
              <Typography variant="h6" gutterBottom>Submit Claim</Typography>
              {error && <Alert severity="error" sx={{ mb: 1 }}>{error}</Alert>}
              {!meLoading && !me && (
                <Alert severity="warning" sx={{ mb: 1 }}>
                  No employee profile is linked to your login, so you cannot submit a claim. Ask HR to link it.
                </Alert>
              )}
              <Stack spacing={2}>
                <TextField size="small" label="Employee ID" value={me?.employeeCode ?? ''}
                  InputProps={{ readOnly: true }} helperText={me?.fullName ?? ' '} />
                <TextField select size="small" label="Category" value={form.category}
                  onChange={(e) => setForm({ ...form, category: e.target.value })}>
                  {categories.map((c) => <MenuItem key={c} value={c}>{c}</MenuItem>)}
                </TextField>
                <TextField size="small" type="date" label="Claim date" InputLabelProps={{ shrink: true }}
                  inputProps={{ min: minDate, max: maxDate }} value={form.claimDate}
                  error={!!form.claimDate && !dateValid}
                  helperText="Date of the expense: within the last month, not in the future"
                  onChange={(e) => setForm({ ...form, claimDate: e.target.value })} />
                <TextField size="small" label="Description" value={form.description}
                  onChange={(e) => setForm({ ...form, description: e.target.value })} />
                {usesKm ? (
                  <Stack direction="row" spacing={1}>
                    <TextField size="small" label="KM" value={form.kmDistance}
                      onChange={(e) => setForm({ ...form, kmDistance: e.target.value })} />
                    <TextField size="small" label="Rate/KM" value={form.ratePerKm}
                      onChange={(e) => setForm({ ...form, ratePerKm: e.target.value })} />
                  </Stack>
                ) : (
                  <TextField size="small" label="Amount" value={form.amount}
                    onChange={(e) => setForm({ ...form, amount: e.target.value })} />
                )}
                <BillPicker files={files} onChange={setFiles} disabled={submit.isPending} />
                <Button variant="contained" disabled={submit.isPending || !me || !dateValid || !hasAmount}
                  onClick={() => submit.mutate()}>
                  {submit.isPending ? 'Submitting...' : 'Submit'}
                </Button>
              </Stack>
            </CardContent>
          </Card>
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
                      <TableCell>Employee</TableCell><TableCell>Category</TableCell><TableCell>Date</TableCell>
                      <TableCell>Amount</TableCell><TableCell>Description</TableCell><TableCell>Bills</TableCell>
                      <TableCell>Actions</TableCell>
                    </TableRow>
                  </TableHead>
                  <TableBody>
                    {(pending ?? []).map((p: any) => (
                      <TableRow key={p.id}>
                        <TableCell>{p.employeeCode} {p.employeeName}</TableCell>
                        <TableCell>{p.category}</TableCell>
                        <TableCell>{p.claimDate ?? '-'}</TableCell>
                        <TableCell>{p.amount}</TableCell>
                        <TableCell>{p.description}</TableCell>
                        <TableCell><ClaimBills claimId={p.id} /></TableCell>
                        <TableCell>
                          <Stack direction="row" spacing={1}>
                            <Button size="small" color="success" disabled={decide.isPending}
                              onClick={() => decide.mutate({ id: p.id, status: p.status, decision: 'APPROVE' })}>
                              Approve
                            </Button>
                            <Button size="small" color="error" disabled={decide.isPending}
                              onClick={() => reject(p.id, p.status)}>
                              Reject
                            </Button>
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
            <Typography variant="h6" sx={{ p: 2 }}>My Claims</Typography>
            <TableContainer>
              <Table size="small">
                <TableHead>
                  <TableRow>
                    <TableCell>Category</TableCell><TableCell>Date</TableCell><TableCell>Amount</TableCell>
                    <TableCell>Status</TableCell><TableCell>Bills</TableCell><TableCell>Note</TableCell>
                  </TableRow>
                </TableHead>
                <TableBody>
                  {(claims ?? []).map((c: any) => (
                    <TableRow key={c.id}>
                      <TableCell>{c.category}</TableCell>
                      <TableCell>{c.claimDate ?? '-'}</TableCell>
                      <TableCell>{c.amount}</TableCell>
                      <TableCell>
                        <Chip size="small" label={statusLabel[c.status] ?? c.status} color={color(c.status)} />
                      </TableCell>
                      <TableCell>
                        <ClaimBills claimId={c.id}
                          canAdd={c.status !== 'PAID' && c.status !== 'REJECTED'}
                          canRemove={c.status === 'SUBMITTED' || c.status === 'MANAGER_APPROVED'} />
                      </TableCell>
                      <TableCell>{c.status === 'REJECTED' ? c.decisionRemarks : ''}</TableCell>
                    </TableRow>
                  ))}
                  {(claims ?? []).length === 0 && (
                    <TableRow><TableCell colSpan={6} align="center">No claims</TableCell></TableRow>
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
