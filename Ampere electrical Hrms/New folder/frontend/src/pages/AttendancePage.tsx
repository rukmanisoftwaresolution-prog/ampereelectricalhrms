import { useState } from 'react';
import {
  Alert, Box, Button, Card, CardContent, Grid, Stack, TextField, Typography, Table, TableBody,
  TableCell, TableContainer, TableHead, TableRow, Paper, Chip, Tooltip, ToggleButton, ToggleButtonGroup,
} from '@mui/material';
import LoginIcon from '@mui/icons-material/Login';
import LogoutIcon from '@mui/icons-material/Logout';
import FaceIcon from '@mui/icons-material/Face';
import FingerprintIcon from '@mui/icons-material/Fingerprint';
import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { attendanceApi } from '@/api/modulesApi';
import PunchCaptureDialog, { PunchPayload } from './PunchCaptureDialog';

export default function AttendancePage() {
  const qc = useQueryClient();
  const [dialog, setDialog] = useState<null | 'IN' | 'OUT'>(null);
  const [error, setError] = useState<string | null>(null);

  const today = new Date();
  const pad = (n: number) => String(n).padStart(2, '0');
  const thisMonth = `${today.getFullYear()}-${pad(today.getMonth() + 1)}`;
  const todayStr = `${thisMonth}-${pad(today.getDate())}`;
  const [mode, setMode] = useState<'RANGE' | 'MONTH'>('MONTH');
  const [month, setMonth] = useState(thisMonth);
  const [rangeFrom, setRangeFrom] = useState(`${thisMonth}-01`);
  const [rangeTo, setRangeTo] = useState(todayStr);
  const [y, m] = month.split('-').map(Number);
  const isCurrentMonth = month === thisMonth;
  const from = mode === 'RANGE' ? rangeFrom : `${month}-01`;
  const to = mode === 'RANGE' ? rangeTo
    : isCurrentMonth ? todayStr : `${month}-${pad(new Date(y, m, 0).getDate())}`;
  const rangeInvalid = mode === 'RANGE' && rangeFrom > rangeTo;
  const longDate = (s: string) =>
    new Date(`${s}T00:00:00`).toLocaleDateString(undefined, { day: 'numeric', month: 'short', year: 'numeric' });
  const monthLabel = new Date(y, m - 1, 1).toLocaleDateString(undefined, { month: 'long', year: 'numeric' });
  const periodLabel = mode === 'RANGE'
    ? (rangeFrom === rangeTo ? longDate(rangeFrom) : `${longDate(rangeFrom)} – ${longDate(rangeTo)}`)
    : (isCurrentMonth ? 'This Month' : monthLabel);

  // Attendance always belongs to the logged-in user's own employee profile.
  const { data: me, isLoading: meLoading } = useQuery({
    queryKey: ['attMe'],
    queryFn: () => attendanceApi.me(),
  });
  const hasProfile = !!me;

  const { data: history } = useQuery({
    queryKey: ['attHistory', me?.id, from, to],
    queryFn: () => attendanceApi.history(from, to),
    enabled: hasProfile && !rangeInvalid,
  });
  const { data: summary } = useQuery({
    queryKey: ['attSummary', me?.id, from, to],
    queryFn: () => attendanceApi.summary(from, to),
    enabled: hasProfile && !rangeInvalid,
  });

  const invalidate = () => {
    qc.invalidateQueries({ queryKey: ['attHistory'] });
    qc.invalidateQueries({ queryKey: ['attSummary'] });
  };

  const punchIn = useMutation({
    mutationFn: (p: PunchPayload) => attendanceApi.punchIn({ source: 'WEB', ...p }),
    onSuccess: () => { invalidate(); setDialog(null); setError(null); },
    onError: (e: any) => setError(e?.response?.data?.message ?? 'Punch-in failed'),
  });

  const punchOut = useMutation({
    mutationFn: (p: PunchPayload) => attendanceApi.punchOut(p),
    onSuccess: () => { invalidate(); setDialog(null); setError(null); },
    onError: (e: any) => setError(e?.response?.data?.message ?? 'Punch-out failed'),
  });

  const fmt = (v?: string) => (v ? new Date(v).toLocaleTimeString() : '—');

  return (
    <Box>
      <Typography variant="h5" gutterBottom>Attendance & Time</Typography>

      <Grid container spacing={2} sx={{ mb: 2 }}>
        <Grid item xs={12} md={5}>
          <Card>
            <CardContent>
              <Stack spacing={2}>
                {!meLoading && !hasProfile && (
                  <Alert severity="warning">
                    No employee profile is linked to your login, so you cannot punch in or out. Ask HR to link it.
                  </Alert>
                )}
                <TextField size="small" label="Employee ID" value={me?.employeeCode ?? ''}
                  InputProps={{ readOnly: true }}
                  helperText={me ? me.fullName : 'Punch requires GPS + face selfie; biometric is optional'} />
                {me && (
                  <Typography variant="caption" color="text.secondary">
                    {me.workSite
                      ? `Punch location: ${me.workSite.name} (within ${me.workSite.radiusMeters} m)`
                      : 'No assigned sub location with coordinates, so punching is not limited to a place.'}
                  </Typography>
                )}
                <Stack direction="row" spacing={2}>
                  <Button variant="contained" startIcon={<LoginIcon />} disabled={!hasProfile}
                    onClick={() => { setError(null); setDialog('IN'); }}>
                    Punch In
                  </Button>
                  <Button variant="outlined" color="secondary" startIcon={<LogoutIcon />} disabled={!hasProfile}
                    onClick={() => { setError(null); setDialog('OUT'); }}>
                    Punch Out
                  </Button>
                </Stack>
              </Stack>
            </CardContent>
          </Card>
        </Grid>
        <Grid item xs={12} md={7}>
          <Card>
            <CardContent>
              <Typography variant="h6" noWrap sx={{ mb: 1.5 }}>{periodLabel}</Typography>
              <Stack direction="row" spacing={1} alignItems="center" sx={{ mb: 2, height: 40, overflow: 'visible' }}>
                <ToggleButtonGroup size="small" exclusive value={mode} onChange={(_, v) => v && setMode(v)}
                  sx={{ height: 40, flexShrink: 0 }}>
                  <ToggleButton value="RANGE">Date Range</ToggleButton>
                  <ToggleButton value="MONTH">Month</ToggleButton>
                </ToggleButtonGroup>
                {mode === 'RANGE' && (
                  <>
                    <TextField size="small" type="date" label="From" value={rangeFrom}
                      onChange={(e) => e.target.value && setRangeFrom(e.target.value)}
                      error={rangeInvalid} InputLabelProps={{ shrink: true }} inputProps={{ max: todayStr }} />
                    <TextField size="small" type="date" label="To" value={rangeTo}
                      onChange={(e) => e.target.value && setRangeTo(e.target.value)}
                      error={rangeInvalid} helperText={rangeInvalid ? 'To must be on or after From' : undefined}
                      FormHelperTextProps={{ sx: { position: 'absolute', top: '100%', m: 0, whiteSpace: 'nowrap' } }}
                      InputLabelProps={{ shrink: true }} inputProps={{ min: rangeFrom, max: todayStr }} />
                  </>
                )}
                {mode === 'MONTH' && (
                  <TextField size="small" type="month" label="Month" value={month}
                    onChange={(e) => e.target.value && setMonth(e.target.value)}
                    InputLabelProps={{ shrink: true }} inputProps={{ max: thisMonth }} />
                )}
              </Stack>
              <Stack direction="row" spacing={1} flexWrap="wrap" useFlexGap>
                <Chip label={`Present: ${summary?.presentDays ?? 0}`} color="success" />
                <Chip label={`Half-day: ${summary?.halfDays ?? 0}`} color="warning" />
                <Chip label={`Leave: ${summary?.leaveDays ?? 0}`} />
                <Chip label={`Worked: ${Math.round((summary?.totalWorkedMinutes ?? 0) / 60)}h`} color="primary" />
                <Chip label={`OT: ${Math.round((summary?.totalOvertimeMinutes ?? 0) / 60)}h`} color="secondary" />
                {(summary?.missingPunchOutDays ?? 0) > 0 && (
                  <Chip label={`No punch-out: ${summary?.missingPunchOutDays}`} color="error" />
                )}
              </Stack>
            </CardContent>
          </Card>
        </Grid>
      </Grid>

      <Paper>
        <Typography variant="h6" sx={{ p: 2 }}>History ({periodLabel})</Typography>
        <TableContainer>
          <Table size="small">
            <TableHead>
              <TableRow>
                <TableCell>Date</TableCell><TableCell>In</TableCell><TableCell>Out</TableCell>
                <TableCell>Status</TableCell><TableCell>Worked (m)</TableCell><TableCell>OT (m)</TableCell>
                <TableCell>Geo</TableCell><TableCell>Verify</TableCell>
              </TableRow>
            </TableHead>
            <TableBody>
              {(history ?? []).map((a: any) => (
                <TableRow key={a.id}>
                  <TableCell>{a.attendanceDate}</TableCell>
                  <TableCell>{fmt(a.punchInAt)}</TableCell>
                  <TableCell>{fmt(a.punchOutAt)}</TableCell>
                  <TableCell>
                    {a.punchInAt && !a.punchOutAt
                      ? (a.attendanceDate < todayStr
                        ? <Chip size="small" color="error" label="NO PUNCH-OUT" />
                        : <Chip size="small" color="info" label="IN PROGRESS" />)
                      : <Chip size="small" label={a.status} />}
                  </TableCell>
                  <TableCell>{a.workedMinutes ?? '—'}</TableCell>
                  <TableCell>{a.overtimeMinutes}</TableCell>
                  <TableCell>{a.withinGeofence ? '✓' : '✗'}</TableCell>
                  <TableCell>
                    <Stack direction="row" spacing={0.5}>
                      <Tooltip title={a.faceVerified ? 'Face verified' : 'Face not verified'}>
                        <FaceIcon fontSize="small" color={a.faceVerified ? 'success' : 'disabled'} />
                      </Tooltip>
                      <Tooltip title={a.biometricVerified ? 'Biometric verified' : 'Biometric not verified'}>
                        <FingerprintIcon fontSize="small" color={a.biometricVerified ? 'success' : 'disabled'} />
                      </Tooltip>
                    </Stack>
                  </TableCell>
                </TableRow>
              ))}
              {(history ?? []).length === 0 && (
                <TableRow><TableCell colSpan={8} align="center">No records</TableCell></TableRow>
              )}
            </TableBody>
          </Table>
        </TableContainer>
      </Paper>

      <PunchCaptureDialog
        open={dialog !== null}
        mode={dialog ?? 'IN'}
        workSite={me?.workSite}
        submitting={punchIn.isPending || punchOut.isPending}
        serverError={error}
        onClose={() => setDialog(null)}
        onConfirm={(p) => (dialog === 'IN' ? punchIn.mutate(p) : punchOut.mutate(p))}
      />
    </Box>
  );
}
