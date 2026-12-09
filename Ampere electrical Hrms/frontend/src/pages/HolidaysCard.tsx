import { useState } from 'react';
import {
  Alert, Box, Button, Card, CardContent, Checkbox, Chip, FormControlLabel, IconButton, Stack, TextField, Typography,
  Table, TableBody, TableCell, TableHead, TableRow,
} from '@mui/material';
import DeleteOutlineIcon from '@mui/icons-material/DeleteOutline';
import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { leaveApi } from '@/api/modulesApi';

const dayName = (iso: string) =>
  new Date(`${iso}T00:00:00`).toLocaleDateString('en-IN', { weekday: 'short', day: '2-digit', month: 'short' });

/** The company holiday list for a year. Admins and Super Admins can add and remove holidays. */
export default function HolidaysCard({ canEdit }: { canEdit: boolean }) {
  const qc = useQueryClient();
  const [year, setYear] = useState(String(new Date().getFullYear()));
  const [form, setForm] = useState({ holidayDate: '', name: '', optional: false });
  const [error, setError] = useState<string | null>(null);

  const yearNumber = Number(year);
  const yearValid = Number.isInteger(yearNumber) && yearNumber >= 2000 && yearNumber <= 2100;
  const { data: holidays } = useQuery({
    queryKey: ['holidays', yearNumber], queryFn: () => leaveApi.holidays(yearNumber), enabled: yearValid,
  });

  const refresh = () => qc.invalidateQueries({ queryKey: ['holidays'] });
  const message = (e: any, fallback: string) => e?.response?.data?.message ?? fallback;

  const add = useMutation({
    mutationFn: () => leaveApi.addHoliday({
      holidayDate: form.holidayDate, name: form.name.trim(), optional: form.optional,
    }),
    onSuccess: () => {
      refresh();
      setForm({ holidayDate: '', name: '', optional: false });
      setError(null);
    },
    onError: (e: any) => setError(message(e, 'Could not add the holiday')),
  });

  const remove = useMutation({
    mutationFn: (id: number) => leaveApi.deleteHoliday(id),
    onSuccess: () => { refresh(); setError(null); },
    onError: (e: any) => setError(message(e, 'Could not delete the holiday')),
  });

  return (
    <Card sx={{ mt: 2 }}>
      <CardContent>
        <Box sx={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', mb: 1 }}>
          <Typography variant="h6">Holidays</Typography>
          <TextField size="small" type="number" label="Year" value={year} sx={{ width: 100 }}
            onChange={(e) => setYear(e.target.value)} />
        </Box>
        <Typography variant="caption" color="text.secondary" sx={{ display: 'block', mb: 1 }}>
          Company holidays. They show as H in the wage register; optional ones are ignored there.
        </Typography>
        {error && <Alert severity="error" sx={{ mb: 1 }}>{error}</Alert>}

        {canEdit && (
          <Stack spacing={1} sx={{ mb: 2 }}>
            <TextField size="small" type="date" label="Date" InputLabelProps={{ shrink: true }}
              value={form.holidayDate} onChange={(e) => setForm({ ...form, holidayDate: e.target.value })} />
            <TextField size="small" label="Holiday name" value={form.name} inputProps={{ maxLength: 150 }}
              onChange={(e) => setForm({ ...form, name: e.target.value })} />
            <FormControlLabel label="Optional holiday"
              control={<Checkbox size="small" checked={form.optional}
                onChange={(e) => setForm({ ...form, optional: e.target.checked })} />} />
            <Button variant="outlined" disabled={add.isPending || !form.holidayDate || !form.name.trim()}
              onClick={() => add.mutate()}>Add holiday</Button>
          </Stack>
        )}

        <Table size="small">
          <TableHead>
            <TableRow>
              <TableCell>Date</TableCell><TableCell>Holiday</TableCell>{canEdit && <TableCell />}
            </TableRow>
          </TableHead>
          <TableBody>
            {(holidays ?? []).map((h: any) => (
              <TableRow key={h.id}>
                <TableCell sx={{ whiteSpace: 'nowrap' }}>{dayName(h.holidayDate)}</TableCell>
                <TableCell>
                  {h.name} {h.optional && <Chip size="small" label="Optional" sx={{ ml: 0.5 }} />}
                </TableCell>
                {canEdit && (
                  <TableCell align="right">
                    <IconButton size="small" aria-label={`Delete ${h.name}`} disabled={remove.isPending}
                      onClick={() => { if (window.confirm(`Delete holiday "${h.name}"?`)) remove.mutate(h.id); }}>
                      <DeleteOutlineIcon fontSize="small" />
                    </IconButton>
                  </TableCell>
                )}
              </TableRow>
            ))}
            {(holidays ?? []).length === 0 && (
              <TableRow>
                <TableCell colSpan={canEdit ? 3 : 2} align="center">No holidays set for {year}</TableCell>
              </TableRow>
            )}
          </TableBody>
        </Table>
      </CardContent>
    </Card>
  );
}
