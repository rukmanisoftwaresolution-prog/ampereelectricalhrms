import { useState } from 'react';
import {
  Alert, Box, Button, Card, CardContent, Grid, MenuItem, Paper, Stack, TextField, Typography,
  Table, TableBody, TableCell, TableContainer, TableHead, TableRow, Chip, Accordion,
  AccordionSummary, AccordionDetails,
} from '@mui/material';
import ExpandMoreIcon from '@mui/icons-material/ExpandMore';
import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { helpdeskApi } from '@/api/modulesApi';

export default function HelpdeskPage() {
  const qc = useQueryClient();
  const [form, setForm] = useState({ category: 'HR', subject: '', description: '', priority: 'MEDIUM' });
  const [error, setError] = useState<string | null>(null);

  const { data: tickets } = useQuery({ queryKey: ['tickets'], queryFn: () => helpdeskApi.tickets() });
  const { data: faqs } = useQuery({ queryKey: ['faqs'], queryFn: () => helpdeskApi.faqs() });

  const create = useMutation({
    mutationFn: () => helpdeskApi.create(form),
    onSuccess: () => {
      qc.invalidateQueries({ queryKey: ['tickets'] });
      setForm({ category: 'HR', subject: '', description: '', priority: 'MEDIUM' });
      setError(null);
    },
    onError: (e: any) => setError(e?.response?.data?.message ?? 'Failed'),
  });

  const setStatus = useMutation({
    mutationFn: ({ id, status }: { id: number; status: string }) => helpdeskApi.updateStatus(id, status),
    onSuccess: () => qc.invalidateQueries({ queryKey: ['tickets'] }),
  });

  return (
    <Box>
      <Typography variant="h5" gutterBottom>Helpdesk</Typography>
      <Grid container spacing={2}>
        <Grid item xs={12} md={4}>
          <Card>
            <CardContent>
              <Typography variant="h6" gutterBottom>Raise Ticket</Typography>
              {error && <Alert severity="error" sx={{ mb: 1 }}>{error}</Alert>}
              <Stack spacing={2}>
                <TextField select size="small" label="Category" value={form.category}
                  onChange={(e) => setForm({ ...form, category: e.target.value })}>
                  <MenuItem value="HR">HR</MenuItem>
                  <MenuItem value="IT">IT</MenuItem>
                </TextField>
                <TextField size="small" label="Subject" value={form.subject}
                  onChange={(e) => setForm({ ...form, subject: e.target.value })} />
                <TextField size="small" label="Description" multiline rows={2} value={form.description}
                  onChange={(e) => setForm({ ...form, description: e.target.value })} />
                <TextField select size="small" label="Priority" value={form.priority}
                  onChange={(e) => setForm({ ...form, priority: e.target.value })}>
                  {['LOW', 'MEDIUM', 'HIGH', 'URGENT'].map((p) => <MenuItem key={p} value={p}>{p}</MenuItem>)}
                </TextField>
                <Button variant="contained" disabled={create.isPending || !form.subject}
                  onClick={() => create.mutate()}>Submit</Button>
              </Stack>
            </CardContent>
          </Card>
          <Card sx={{ mt: 2 }}>
            <CardContent>
              <Typography variant="h6" gutterBottom>FAQs</Typography>
              {(faqs ?? []).length === 0 && (
                <Typography variant="body2" color="text.secondary">No FAQs yet.</Typography>
              )}
              {(faqs ?? []).map((f: any) => (
                <Accordion key={f.id} disableGutters>
                  <AccordionSummary expandIcon={<ExpandMoreIcon />}>
                    <Typography variant="body2">{f.question}</Typography>
                  </AccordionSummary>
                  <AccordionDetails>
                    <Typography variant="body2" color="text.secondary">{f.answer}</Typography>
                  </AccordionDetails>
                </Accordion>
              ))}
            </CardContent>
          </Card>
        </Grid>
        <Grid item xs={12} md={8}>
          <Paper>
            <Typography variant="h6" sx={{ p: 2 }}>Tickets</Typography>
            <TableContainer>
              <Table size="small">
                <TableHead>
                  <TableRow>
                    <TableCell>No</TableCell><TableCell>Category</TableCell><TableCell>Subject</TableCell>
                    <TableCell>Priority</TableCell><TableCell>Status</TableCell><TableCell>Action</TableCell>
                  </TableRow>
                </TableHead>
                <TableBody>
                  {(tickets?.content ?? []).map((t: any) => (
                    <TableRow key={t.id}>
                      <TableCell>{t.ticketNo}</TableCell>
                      <TableCell>{t.category}</TableCell>
                      <TableCell>{t.subject}</TableCell>
                      <TableCell><Chip size="small" label={t.priority} /></TableCell>
                      <TableCell><Chip size="small" label={t.status}
                        color={t.status === 'RESOLVED' || t.status === 'CLOSED' ? 'success' : 'warning'} /></TableCell>
                      <TableCell>
                        {t.status !== 'CLOSED' && (
                          <Button size="small" onClick={() => setStatus.mutate({ id: t.id, status: 'RESOLVED' })}>
                            Resolve
                          </Button>
                        )}
                      </TableCell>
                    </TableRow>
                  ))}
                  {(tickets?.content ?? []).length === 0 && (
                    <TableRow><TableCell colSpan={6} align="center">No tickets</TableCell></TableRow>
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
