import { useState } from 'react';
import {
  Alert, Button, Chip, IconButton, Paper, Stack, Table, TableBody, TableCell,
  TableContainer, TableHead, TableRow, TextField, Tooltip, Typography,
} from '@mui/material';
import DeleteIcon from '@mui/icons-material/Delete';
import RestoreIcon from '@mui/icons-material/Restore';
import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { locationApi } from '@/api/employeeApi';
import OrgSection from './OrgSection';

interface Props {
  orgId: number;
}

const errorMessage = (e: any, fallback: string) => e?.response?.data?.message ?? fallback;

interface SubDraft {
  id?: number;
  name: string;
  latitude: string;
  longitude: string;
}

const EMPTY_DRAFT: SubDraft = { name: '', latitude: '', longitude: '' };

const inRange = (value: string, limit: number) =>
  value.trim() === '' || (!Number.isNaN(Number(value)) && Math.abs(Number(value)) <= limit);

/** Returns a validation message, or null when the coordinates are acceptable. */
function coordinateError(d: SubDraft): string | null {
  const hasLat = d.latitude.trim() !== '';
  const hasLng = d.longitude.trim() !== '';
  if (hasLat !== hasLng) return 'Enter both latitude and longitude';
  if (!inRange(d.latitude, 90)) return 'Latitude must be between -90 and 90';
  if (!inRange(d.longitude, 180)) return 'Longitude must be between -180 and 180';
  return null;
}

export default function LocationsCard({ orgId }: Props) {
  const qc = useQueryClient();
  const [name, setName] = useState('');
  const [drafts, setDrafts] = useState<Record<number, SubDraft>>({});
  const [error, setError] = useState<string | null>(null);

  const draftOf = (locationId: number) => drafts[locationId] ?? EMPTY_DRAFT;
  const setDraft = (locationId: number, draft: SubDraft) =>
    setDrafts((d) => ({ ...d, [locationId]: draft }));

  const { data: locations } = useQuery({
    queryKey: ['locations', orgId],
    queryFn: () => locationApi.list(orgId),
  });

  const refresh = () => qc.invalidateQueries({ queryKey: ['locations'] });

  const createLocation = useMutation({
    mutationFn: () => locationApi.create({ orgId, name: name.trim() }),
    onSuccess: () => { refresh(); setName(''); setError(null); },
    onError: (e) => setError(errorMessage(e, 'Failed to create location')),
  });

  const removeLocation = useMutation({
    mutationFn: (id: number) => locationApi.deactivate(id),
    onSuccess: () => { refresh(); setError(null); },
    onError: (e) => setError(errorMessage(e, 'Failed to deactivate location')),
  });

  const reactivateLocation = useMutation({
    mutationFn: (id: number) => locationApi.reactivate(id),
    onSuccess: () => { refresh(); setError(null); },
    onError: (e) => setError(errorMessage(e, 'Failed to reactivate location')),
  });

  const saveSubLocation = useMutation({
    mutationFn: ({ locationId, draft }: { locationId: number; draft: SubDraft }) => {
      const payload = {
        name: draft.name.trim(),
        latitude: draft.latitude.trim() === '' ? undefined : Number(draft.latitude),
        longitude: draft.longitude.trim() === '' ? undefined : Number(draft.longitude),
      };
      return draft.id
        ? locationApi.updateSubLocation(draft.id, payload)
        : locationApi.addSubLocation(locationId, payload);
    },
    onSuccess: (_data, { locationId }) => {
      refresh();
      setDraft(locationId, EMPTY_DRAFT);
      setError(null);
    },
    onError: (e) => setError(errorMessage(e, 'Failed to save sub location')),
  });

  const removeSubLocation = useMutation({
    mutationFn: (id: number) => locationApi.deactivateSubLocation(id),
    onSuccess: (_data, id) => {
      refresh();
      setDrafts((all) => Object.fromEntries(
        Object.entries(all).map(([k, d]) => [k, d.id === id ? EMPTY_DRAFT : d])));
      setError(null);
    },
    onError: (e) => setError(errorMessage(e, 'Failed to deactivate sub location')),
  });

  return (
    <OrgSection title="Locations" count={(locations ?? []).filter((l) => l.active).length}>
        {error && <Alert severity="error" sx={{ mb: 2 }}>{error}</Alert>}
        <Stack direction="row" spacing={1} sx={{ mb: 2 }}>
          <TextField size="small" label="Location name" value={name} fullWidth
            onChange={(e) => setName(e.target.value)}
            onKeyDown={(e) => { if (e.key === 'Enter' && name.trim()) createLocation.mutate(); }} />
          <Button variant="contained" disabled={createLocation.isPending || !name.trim()}
            onClick={() => createLocation.mutate()}>Add</Button>
        </Stack>
        <TableContainer component={Paper} variant="outlined">
          <Table size="small">
            <TableHead>
              <TableRow>
                <TableCell>Location</TableCell>
                <TableCell>Sub locations</TableCell>
                <TableCell>Status</TableCell>
                <TableCell />
              </TableRow>
            </TableHead>
            <TableBody>
              {(locations ?? []).map((l) => {
                const draft = draftOf(l.id);
                const coordMessage = coordinateError(draft);
                const save = () => saveSubLocation.mutate({ locationId: l.id, draft });
                const canSave = !saveSubLocation.isPending && !!draft.name.trim() && !coordMessage;
                return (
                  <TableRow key={l.id}>
                    <TableCell sx={{ verticalAlign: 'top' }}>{l.name}</TableCell>
                    <TableCell>
                      <Stack direction="row" spacing={1} useFlexGap flexWrap="wrap" sx={{ mb: l.active ? 1 : 0 }}>
                        {l.subLocations.filter((s) => s.active).map((s) => (
                          <Tooltip key={s.id} title={l.active ? 'Click to edit' : ''}>
                            <Chip size="small"
                              color={draft.id === s.id ? 'primary' : 'default'}
                              label={s.latitude != null && s.longitude != null
                                ? `${s.name} (${s.latitude}, ${s.longitude})` : s.name}
                              onClick={l.active ? () => setDraft(l.id, {
                                id: s.id,
                                name: s.name,
                                latitude: s.latitude != null ? String(s.latitude) : '',
                                longitude: s.longitude != null ? String(s.longitude) : '',
                              }) : undefined}
                              onDelete={l.active ? () => removeSubLocation.mutate(s.id) : undefined} />
                          </Tooltip>
                        ))}
                        {l.subLocations.every((s) => !s.active) && (
                          <Typography variant="body2" color="text.secondary">No sub locations</Typography>
                        )}
                      </Stack>
                      {l.active && (
                        <Stack direction="row" spacing={1} alignItems="flex-start">
                          <TextField size="small" label="Sub location name" value={draft.name}
                            onChange={(e) => setDraft(l.id, { ...draft, name: e.target.value })}
                            onKeyDown={(e) => { if (e.key === 'Enter' && canSave) save(); }} />
                          <TextField size="small" label="Latitude" value={draft.latitude}
                            inputProps={{ inputMode: 'decimal' }} sx={{ width: 130 }}
                            error={!!coordMessage}
                            onChange={(e) => setDraft(l.id, { ...draft, latitude: e.target.value })}
                            onKeyDown={(e) => { if (e.key === 'Enter' && canSave) save(); }} />
                          <TextField size="small" label="Longitude" value={draft.longitude}
                            inputProps={{ inputMode: 'decimal' }} sx={{ width: 130 }}
                            error={!!coordMessage} helperText={coordMessage ?? undefined}
                            onChange={(e) => setDraft(l.id, { ...draft, longitude: e.target.value })}
                            onKeyDown={(e) => { if (e.key === 'Enter' && canSave) save(); }} />
                          <Button size="small" variant="outlined" disabled={!canSave} onClick={save}>
                            {draft.id ? 'Save' : 'Add'}
                          </Button>
                          {draft.id && (
                            <Button size="small" onClick={() => setDraft(l.id, EMPTY_DRAFT)}>Cancel</Button>
                          )}
                        </Stack>
                      )}
                    </TableCell>
                    <TableCell sx={{ verticalAlign: 'top' }}>
                      <Chip size="small" label={l.active ? 'ACTIVE' : 'INACTIVE'}
                        color={l.active ? 'success' : 'default'} />
                    </TableCell>
                    <TableCell align="right" sx={{ verticalAlign: 'top' }}>
                      {l.active ? (
                        <Tooltip title="Deactivate location and its sub locations">
                          <IconButton size="small" onClick={() => removeLocation.mutate(l.id)}>
                            <DeleteIcon fontSize="small" />
                          </IconButton>
                        </Tooltip>
                      ) : (
                        <Tooltip title="Reactivate location and its sub locations">
                          <IconButton size="small" onClick={() => reactivateLocation.mutate(l.id)}>
                            <RestoreIcon fontSize="small" />
                          </IconButton>
                        </Tooltip>
                      )}
                    </TableCell>
                  </TableRow>
                );
              })}
              {(locations ?? []).length === 0 && (
                <TableRow><TableCell colSpan={4} align="center">No locations</TableCell></TableRow>
              )}
            </TableBody>
          </Table>
        </TableContainer>
    </OrgSection>
  );
}
