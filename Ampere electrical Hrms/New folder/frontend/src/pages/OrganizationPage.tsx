import { useState } from 'react';
import {
  Alert, Box, Button, Chip, Grid, Paper, Stack, TextField, Typography,
  Table, TableBody, TableCell, TableContainer, TableHead, TableRow, IconButton, Tooltip,
} from '@mui/material';
import DeleteIcon from '@mui/icons-material/Delete';
import EditIcon from '@mui/icons-material/Edit';
import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { departmentApi, designationApi } from '@/api/employeeApi';
import type { Department, Designation } from '@/types';
import EditOrgItemDialog, { type OrgItemValues } from './EditOrgItemDialog';
import LocationsCard from './LocationsCard';
import PartnersCard from './PartnersCard';
import OrgSection from './OrgSection';

const DEFAULT_ORG_ID = 1;

export default function OrganizationPage() {
  const qc = useQueryClient();
  const [dept, setDept] = useState({ code: '', name: '' });
  const [desig, setDesig] = useState({ code: '', name: '', gradeLevel: '' });
  const [error, setError] = useState<string | null>(null);

  const { data: departments } = useQuery({
    queryKey: ['departments', DEFAULT_ORG_ID],
    queryFn: () => departmentApi.list(DEFAULT_ORG_ID),
  });
  const { data: designations } = useQuery({
    queryKey: ['designations', DEFAULT_ORG_ID],
    queryFn: () => designationApi.list(DEFAULT_ORG_ID),
  });

  const createDept = useMutation({
    mutationFn: () => departmentApi.create({ orgId: DEFAULT_ORG_ID, ...dept }),
    onSuccess: () => {
      qc.invalidateQueries({ queryKey: ['departments'] });
      setDept({ code: '', name: '' });
      setError(null);
    },
    onError: (e: any) => setError(e?.response?.data?.message ?? 'Failed to create department'),
  });

  const removeDept = useMutation({
    mutationFn: (id: number) => departmentApi.deactivate(id),
    onSuccess: () => qc.invalidateQueries({ queryKey: ['departments'] }),
  });

  const createDesig = useMutation({
    mutationFn: () => designationApi.create({
      orgId: DEFAULT_ORG_ID,
      code: desig.code,
      name: desig.name,
      gradeLevel: desig.gradeLevel ? Number(desig.gradeLevel) : undefined,
    }),
    onSuccess: () => {
      qc.invalidateQueries({ queryKey: ['designations'] });
      setDesig({ code: '', name: '', gradeLevel: '' });
      setError(null);
    },
    onError: (e: any) => setError(e?.response?.data?.message ?? 'Failed to create designation'),
  });

  const removeDesig = useMutation({
    mutationFn: (id: number) => designationApi.deactivate(id),
    onSuccess: () => qc.invalidateQueries({ queryKey: ['designations'] }),
  });

  const [editDept, setEditDept] = useState<Department | null>(null);
  const [editDesig, setEditDesig] = useState<Designation | null>(null);
  const [editError, setEditError] = useState<string | null>(null);

  const closeEdit = () => { setEditDept(null); setEditDesig(null); setEditError(null); };

  // Employee rows display department and designation names, so they must refresh too.
  const updateDept = useMutation({
    mutationFn: (v: OrgItemValues) => departmentApi.update(editDept!.id, {
      orgId: DEFAULT_ORG_ID,
      code: v.code.trim(),
      name: v.name.trim(),
      parentDepartmentId: editDept!.parentDepartmentId ?? undefined,
      headEmployeeId: editDept!.headEmployeeId ?? undefined,
    }),
    onSuccess: () => {
      qc.invalidateQueries({ queryKey: ['departments'] });
      qc.invalidateQueries({ queryKey: ['employees'] });
      closeEdit();
    },
    onError: (e: any) => setEditError(e?.response?.data?.message ?? 'Failed to update department'),
  });

  const updateDesig = useMutation({
    mutationFn: (v: OrgItemValues) => designationApi.update(editDesig!.id, {
      orgId: DEFAULT_ORG_ID,
      code: v.code.trim(),
      name: v.name.trim(),
      gradeLevel: v.gradeLevel ? Number(v.gradeLevel) : undefined,
    }),
    onSuccess: () => {
      qc.invalidateQueries({ queryKey: ['designations'] });
      qc.invalidateQueries({ queryKey: ['employees'] });
      closeEdit();
    },
    onError: (e: any) => setEditError(e?.response?.data?.message ?? 'Failed to update designation'),
  });

  return (
    <Box>
      <Typography variant="h5" gutterBottom>Organization Structure</Typography>
      {error && <Alert severity="error" sx={{ mb: 2 }}>{error}</Alert>}

      <Grid container spacing={2}>
        {/* Departments */}
        <Grid item xs={12}>
          <OrgSection title="Departments" count={(departments ?? []).filter((d) => d.active).length}>
              <Stack direction="row" spacing={1} sx={{ mb: 2 }}>
                <TextField size="small" label="Code" value={dept.code}
                  onChange={(e) => setDept({ ...dept, code: e.target.value })} sx={{ width: 120 }} />
                <TextField size="small" label="Name" value={dept.name}
                  onChange={(e) => setDept({ ...dept, name: e.target.value })} fullWidth />
                <Button variant="contained" disabled={createDept.isPending || !dept.code || !dept.name}
                  onClick={() => createDept.mutate()}>Add</Button>
              </Stack>
              <TableContainer component={Paper} variant="outlined">
                <Table size="small">
                  <TableHead>
                    <TableRow>
                      <TableCell>Code</TableCell><TableCell>Name</TableCell>
                      <TableCell>Status</TableCell><TableCell /></TableRow>
                  </TableHead>
                  <TableBody>
                    {(departments ?? []).map((d) => (
                      <TableRow key={d.id}>
                        <TableCell>{d.code}</TableCell>
                        <TableCell>{d.name}</TableCell>
                        <TableCell>
                          <Chip size="small" label={d.active ? 'ACTIVE' : 'INACTIVE'}
                            color={d.active ? 'success' : 'default'} />
                        </TableCell>
                        <TableCell align="right">
                          <Tooltip title="Edit">
                            <IconButton size="small" onClick={() => { setEditError(null); setEditDept(d); }}>
                              <EditIcon fontSize="small" />
                            </IconButton>
                          </Tooltip>
                          <Tooltip title="Deactivate">
                            <IconButton size="small" onClick={() => removeDept.mutate(d.id)}>
                              <DeleteIcon fontSize="small" />
                            </IconButton>
                          </Tooltip>
                        </TableCell>
                      </TableRow>
                    ))}
                    {(departments ?? []).length === 0 && (
                      <TableRow><TableCell colSpan={4} align="center">No departments</TableCell></TableRow>
                    )}
                  </TableBody>
                </Table>
              </TableContainer>
          </OrgSection>
        </Grid>

        {/* Designations */}
        <Grid item xs={12}>
          <OrgSection title="Designations" count={(designations ?? []).filter((d) => d.active).length}>
              <Stack direction="row" spacing={1} sx={{ mb: 2 }}>
                <TextField size="small" label="Code" value={desig.code}
                  onChange={(e) => setDesig({ ...desig, code: e.target.value })} sx={{ width: 110 }} />
                <TextField size="small" label="Name" value={desig.name}
                  onChange={(e) => setDesig({ ...desig, name: e.target.value })} fullWidth />
                <TextField size="small" label="Grade" value={desig.gradeLevel} type="number"
                  onChange={(e) => setDesig({ ...desig, gradeLevel: e.target.value })} sx={{ width: 90 }} />
                <Button variant="contained" disabled={createDesig.isPending || !desig.code || !desig.name}
                  onClick={() => createDesig.mutate()}>Add</Button>
              </Stack>
              <TableContainer component={Paper} variant="outlined">
                <Table size="small">
                  <TableHead>
                    <TableRow>
                      <TableCell>Code</TableCell><TableCell>Name</TableCell>
                      <TableCell>Grade</TableCell><TableCell>Status</TableCell><TableCell /></TableRow>
                  </TableHead>
                  <TableBody>
                    {(designations ?? []).map((d) => (
                      <TableRow key={d.id}>
                        <TableCell>{d.code}</TableCell>
                        <TableCell>{d.name}</TableCell>
                        <TableCell>{d.gradeLevel ?? '—'}</TableCell>
                        <TableCell>
                          <Chip size="small" label={d.active ? 'ACTIVE' : 'INACTIVE'}
                            color={d.active ? 'success' : 'default'} />
                        </TableCell>
                        <TableCell align="right">
                          <Tooltip title="Edit">
                            <IconButton size="small" onClick={() => { setEditError(null); setEditDesig(d); }}>
                              <EditIcon fontSize="small" />
                            </IconButton>
                          </Tooltip>
                          <Tooltip title="Deactivate">
                            <IconButton size="small" onClick={() => removeDesig.mutate(d.id)}>
                              <DeleteIcon fontSize="small" />
                            </IconButton>
                          </Tooltip>
                        </TableCell>
                      </TableRow>
                    ))}
                    {(designations ?? []).length === 0 && (
                      <TableRow><TableCell colSpan={5} align="center">No designations</TableCell></TableRow>
                    )}
                  </TableBody>
                </Table>
              </TableContainer>
          </OrgSection>
        </Grid>

        {/* Locations */}
        <Grid item xs={12}>
          <LocationsCard orgId={DEFAULT_ORG_ID} />
        </Grid>

        {/* Clients and vendors */}
        <Grid item xs={12}>
          <PartnersCard kind="clients" />
        </Grid>
        <Grid item xs={12}>
          <PartnersCard kind="vendors" />
        </Grid>
      </Grid>

      {editDept && (
        <EditOrgItemDialog key={`dept-${editDept.id}`} title="Edit Department"
          initial={{ code: editDept.code, name: editDept.name, gradeLevel: '' }}
          saving={updateDept.isPending} error={editError}
          onClose={closeEdit} onSave={(v) => updateDept.mutate(v)} />
      )}
      {editDesig && (
        <EditOrgItemDialog key={`desig-${editDesig.id}`} title="Edit Designation" withGrade
          initial={{
            code: editDesig.code, name: editDesig.name,
            gradeLevel: editDesig.gradeLevel != null ? String(editDesig.gradeLevel) : '',
          }}
          saving={updateDesig.isPending} error={editError}
          onClose={closeEdit} onSave={(v) => updateDesig.mutate(v)} />
      )}
    </Box>
  );
}
