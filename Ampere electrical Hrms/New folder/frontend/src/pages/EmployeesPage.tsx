import { useMemo, useState } from 'react';
import {
  Alert, Box, Button, Chip, Dialog, DialogActions, DialogContent, DialogTitle, IconButton,
  MenuItem, Paper, TextField, Tooltip, Typography,
} from '@mui/material';
import { DataGrid, GridColDef, GridPaginationModel } from '@mui/x-data-grid';
import AddIcon from '@mui/icons-material/Add';
import EditIcon from '@mui/icons-material/Edit';
import ManageAccountsIcon from '@mui/icons-material/ManageAccounts';
import VpnKeyIcon from '@mui/icons-material/VpnKey';
import LockResetIcon from '@mui/icons-material/LockReset';
import AdminPanelSettingsIcon from '@mui/icons-material/AdminPanelSettings';
import { isAxiosError } from 'axios';
import { keepPreviousData, useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { employeeApi } from '@/api/employeeApi';
import { useAppSelector } from '@/store/hooks';
import { userRoleLabels } from '@/types';
import type { Employee, EmployeeStatus, LoginCredentials, UserRoleName } from '@/types';
import CredentialsDialog from './CredentialsDialog';
import EmployeeFormDialog from './EmployeeFormDialog';

const statusColor: Record<EmployeeStatus, 'success' | 'default' | 'warning' | 'error'> = {
  ACTIVE: 'success',
  INACTIVE: 'default',
  ON_LEAVE: 'warning',
  SUSPENDED: 'warning',
  RESIGNED: 'default',
  TERMINATED: 'error',
  RETIRED: 'default',
};

const employeeStatuses: EmployeeStatus[] = [
  'ACTIVE', 'INACTIVE', 'ON_LEAVE', 'SUSPENDED', 'RESIGNED', 'TERMINATED', 'RETIRED',
];

const DEFAULT_ORG_ID = 1;

const rupees = new Intl.NumberFormat('en-IN', { style: 'currency', currency: 'INR', maximumFractionDigits: 2 });

export default function EmployeesPage() {
  const queryClient = useQueryClient();
  const [search, setSearch] = useState('');
  const [paginationModel, setPaginationModel] = useState<GridPaginationModel>({
    page: 0, pageSize: 20,
  });
  const [dialogOpen, setDialogOpen] = useState(false);
  const [editing, setEditing] = useState<Employee | null>(null);
  const [statusEmployee, setStatusEmployee] = useState<Employee | null>(null);
  const [nextStatus, setNextStatus] = useState<EmployeeStatus>('ACTIVE');
  const [statusNote, setStatusNote] = useState('');
  const [issued, setIssued] = useState<{ title: string; name: string; credentials: LoginCredentials } | null>(null);
  const [loginError, setLoginError] = useState<string | null>(null);

  // Only a Super Admin may change roles; the server enforces this too.
  const currentUser = useAppSelector((s) => s.auth.user);
  const canManageRoles = !!currentUser?.permissions?.includes('ROLE_MANAGE');
  const { data: myEmployee } = useQuery({ queryKey: ['myEmployee'], queryFn: () => employeeApi.me() });
  const myEmployeeId = myEmployee?.id;
  const [roleEmployee, setRoleEmployee] = useState<Employee | null>(null);
  const [nextRole, setNextRole] = useState<UserRoleName>('EMPLOYEE');
  const roleMutation = useMutation({
    mutationFn: ({ id, role }: { id: number; role: UserRoleName }) => employeeApi.changeRole(id, role),
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ['employees'] });
      setRoleEmployee(null);
    },
  });

  const issueLogin = useMutation({
    mutationFn: ({ employee, reset }: { employee: Employee; reset: boolean }) =>
      reset ? employeeApi.resetPassword(employee.id) : employeeApi.createLogin(employee.id),
    onSuccess: (credentials, { employee, reset }) => {
      queryClient.invalidateQueries({ queryKey: ['employees'] });
      setLoginError(null);
      setIssued({
        title: reset ? 'Password reset' : 'Login created',
        name: `${employee.fullName} (${employee.employeeCode})`,
        credentials,
      });
    },
    onError: (e) => setLoginError(
      isAxiosError<{ message?: string }>(e) ? e.response?.data?.message ?? 'Could not complete the request'
        : 'Could not complete the request'),
  });

  const { data, isLoading } = useQuery({
    queryKey: ['employees', search, paginationModel.page, paginationModel.pageSize],
    queryFn: () => employeeApi.search({
      search: search || undefined,
      page: paginationModel.page,
      size: paginationModel.pageSize,
    }),
    placeholderData: keepPreviousData,
  });

  const statusHistory = useQuery({
    queryKey: ['employee-status-history', statusEmployee?.id],
    queryFn: ({ queryKey }) => {
      const id = queryKey[1];
      if (typeof id !== 'number') throw new Error('Employee ID is required');
      return employeeApi.statusHistory(id);
    },
    enabled: !!statusEmployee,
  });

  const statusMutation = useMutation({
    mutationFn: ({ id, status, note }: { id: number; status: EmployeeStatus; note: string }) =>
      employeeApi.updateStatus(id, status, note),
    onSuccess: (_, variables) => {
      queryClient.invalidateQueries({ queryKey: ['employees'] });
      queryClient.invalidateQueries({ queryKey: ['employee-status-history', variables.id] });
      setStatusEmployee(null);
    },
  });

  const columns = useMemo<GridColDef<Employee>[]>(() => [
    { field: 'employeeCode', headerName: 'Code', width: 120 },
    { field: 'fullName', headerName: 'Name', flex: 1, minWidth: 160 },
    { field: 'email', headerName: 'Email', flex: 1, minWidth: 200 },
    { field: 'departmentName', headerName: 'Department', width: 150 },
    { field: 'designationName', headerName: 'Designation', width: 150 },
    { field: 'esic', headerName: 'ESIC', width: 160, valueFormatter: (value: string | null | undefined) => value || '—' },
    { field: 'uan', headerName: 'UAN', width: 160, valueFormatter: (value: string | null | undefined) => value || '—' },
    { field: 'category', headerName: 'Category', width: 150, valueFormatter: (value: string | null | undefined) => value || '—' },
    {
      field: 'aadhaar', headerName: 'Aadhaar', width: 160,
      valueFormatter: (value: string | null | undefined) => (value ? `XXXX XXXX ${value.slice(-4)}` : '—'),
    },
    {
      field: 'annualSalary', headerName: 'Annual Salary', width: 160, align: 'right', headerAlign: 'right',
      valueFormatter: (value: number | null | undefined) => (value != null ? rupees.format(value) : '—'),
    },
    {
      field: 'role', headerName: 'Role', width: 130,
      valueFormatter: (value: UserRoleName | null | undefined) => (value ? userRoleLabels[value] : '—'),
    },
    {
      field: 'status', headerName: 'Status', width: 130,
      renderCell: (params) => (
        <Chip size="small" label={params.value}
          color={statusColor[params.value as EmployeeStatus]} />
      ),
    },
    {
      field: 'actions', headerName: '', width: 190, sortable: false, filterable: false,
      renderCell: (params) => (
        <>
          <Tooltip title="Edit">
            <IconButton size="small" aria-label={`Edit ${params.row.fullName}`}
              onClick={() => { setEditing(params.row); setDialogOpen(true); }}>
              <EditIcon fontSize="small" />
            </IconButton>
          </Tooltip>
          <Tooltip title="Change status">
            <IconButton size="small" aria-label={`Change status for ${params.row.fullName}`}
              onClick={() => {
                setStatusEmployee(params.row);
                setNextStatus(params.row.status);
                setStatusNote('');
              }}>
              <ManageAccountsIcon fontSize="small" />
            </IconButton>
          </Tooltip>
          {params.row.hasLogin ? (
            <Tooltip title="Reset password">
              <IconButton size="small" aria-label={`Reset password for ${params.row.fullName}`}
                onClick={() => {
                  if (window.confirm(`Reset the password for ${params.row.fullName}? Their current password will stop working.`)) {
                    issueLogin.mutate({ employee: params.row, reset: true });
                  }
                }}>
                <LockResetIcon fontSize="small" />
              </IconButton>
            </Tooltip>
          ) : (
            <Tooltip title="Create login">
              <IconButton size="small" aria-label={`Create login for ${params.row.fullName}`}
                onClick={() => issueLogin.mutate({ employee: params.row, reset: false })}>
                <VpnKeyIcon fontSize="small" />
              </IconButton>
            </Tooltip>
          )}
          {canManageRoles && params.row.hasLogin && params.row.id !== myEmployeeId && (
            <Tooltip title="Change role">
              <IconButton size="small" aria-label={`Change role for ${params.row.fullName}`}
                onClick={() => {
                  setRoleEmployee(params.row);
                  setNextRole(params.row.role ?? 'EMPLOYEE');
                  roleMutation.reset();
                }}>
                <AdminPanelSettingsIcon fontSize="small" />
              </IconButton>
            </Tooltip>
          )}
        </>
      ),
    },
  ], [canManageRoles, myEmployeeId]);

  return (
    <Box>
      <Box sx={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', mb: 2 }}>
        <Typography variant="h5">Employees</Typography>
        <Button variant="contained" startIcon={<AddIcon />}
          onClick={() => { setEditing(null); setDialogOpen(true); }}>
          Add Employee
        </Button>
      </Box>

      {loginError && <Alert severity="error" sx={{ mb: 2 }} onClose={() => setLoginError(null)}>{loginError}</Alert>}

      <Paper sx={{ p: 2, mb: 2 }}>
        <TextField
          size="small" label="Search by name, code, or email" value={search}
          onChange={(e) => setSearch(e.target.value)} sx={{ width: { xs: '100%', sm: 360 } }}
        />
      </Paper>

      <Paper sx={{ height: 560 }}>
        <DataGrid
          rows={data?.content ?? []}
          columns={columns}
          loading={isLoading}
          rowCount={data?.totalElements ?? 0}
          paginationMode="server"
          paginationModel={paginationModel}
          onPaginationModelChange={setPaginationModel}
          pageSizeOptions={[10, 20, 50]}
          disableRowSelectionOnClick
        />
      </Paper>

      <EmployeeFormDialog
        open={dialogOpen}
        onClose={() => setDialogOpen(false)}
        onCreated={(created) => {
          if (created.temporaryPassword) {
            setIssued({
              title: 'Employee created',
              name: `${created.fullName} (${created.employeeCode})`,
              credentials: {
                loginId: created.employeeCode, email: created.email, temporaryPassword: created.temporaryPassword,
              },
            });
          }
        }}
        editing={editing}
        orgId={DEFAULT_ORG_ID}
      />
      {issued && (
        <CredentialsDialog title={issued.title} employeeName={issued.name}
          credentials={issued.credentials} onClose={() => setIssued(null)} />
      )}
      <Dialog open={!!roleEmployee} maxWidth="xs" fullWidth
        onClose={() => { if (!roleMutation.isPending) setRoleEmployee(null); }}>
        <DialogTitle>Change Role</DialogTitle>
        <DialogContent>
          <Typography sx={{ mb: 2 }}>{roleEmployee?.fullName} ({roleEmployee?.employeeCode})</Typography>
          {roleMutation.isError && (
            <Alert severity="error" sx={{ mb: 2 }}>
              {isAxiosError<{ message?: string }>(roleMutation.error)
                ? roleMutation.error.response?.data?.message ?? 'Could not change the role'
                : 'Could not change the role'}
            </Alert>
          )}
          <TextField fullWidth select label="Role" value={nextRole}
            onChange={(event) => {
              const role = (Object.keys(userRoleLabels) as UserRoleName[]).find((r) => r === event.target.value);
              if (role) setNextRole(role);
            }}>
            {(Object.keys(userRoleLabels) as UserRoleName[]).map((role) => (
              <MenuItem key={role} value={role}>{userRoleLabels[role]}</MenuItem>
            ))}
          </TextField>
          <Alert severity="info" sx={{ mt: 2 }}>
            They are signed out and use the new role the next time they sign in. You cannot change your own
            role, and there must always be at least one Super Admin.
          </Alert>
        </DialogContent>
        <DialogActions>
          <Button onClick={() => setRoleEmployee(null)} disabled={roleMutation.isPending}>Cancel</Button>
          <Button variant="contained" disabled={roleMutation.isPending || nextRole === roleEmployee?.role}
            onClick={() => roleEmployee && roleMutation.mutate({ id: roleEmployee.id, role: nextRole })}>
            Save role
          </Button>
        </DialogActions>
      </Dialog>
      <Dialog open={!!statusEmployee}
        onClose={() => { if (!statusMutation.isPending) { setStatusEmployee(null); statusMutation.reset(); } }}
        maxWidth="xs" fullWidth>
        <DialogTitle>Change Employee Status</DialogTitle>
        <DialogContent>
          <Typography sx={{ mb: 2 }}>{statusEmployee?.fullName}</Typography>
          <TextField fullWidth select label="Status" value={nextStatus}
            onChange={(event) => {
              const status = employeeStatuses.find((item) => item === event.target.value);
              if (status) setNextStatus(status);
            }}>
            {employeeStatuses.map((status) => <MenuItem key={status} value={status}>{status}</MenuItem>)}
          </TextField>
          <TextField fullWidth required multiline minRows={2} label="Reason for status change"
            value={statusNote} onChange={(event) => setStatusNote(event.target.value)}
            inputProps={{ maxLength: 1000 }} sx={{ mt: 2 }}
            helperText="Required; maximum 1000 characters." />
          <Alert severity="info" sx={{ mt: 2 }}>
            Only ACTIVE and ON_LEAVE employees can sign in. Any other status disables their login and signs them out.
          </Alert>
          <Typography variant="subtitle1" sx={{ mt: 2 }}>Status history</Typography>
          {statusHistory.isLoading && <Typography variant="body2">Loading status history...</Typography>}
          {statusHistory.isError && (
            <Alert severity="error" sx={{ mt: 1 }}>
              Unable to load status history. Check the backend and try again.
            </Alert>
          )}
          {statusHistory.isSuccess && statusHistory.data.length === 0 && (
            <Typography variant="body2">No recorded status changes.</Typography>
          )}
          {statusHistory.isSuccess && statusHistory.data.length > 0 && (
            <Box sx={{ maxHeight: 220, overflowY: 'auto' }}>
              {statusHistory.data.map((entry) => (
                <Box key={entry.id} sx={{ mt: 1, p: 1, border: 1, borderColor: 'divider', borderRadius: 1 }}>
                  <Typography variant="body2">
                    {entry.previousStatus} → {entry.newStatus}
                  </Typography>
                  <Typography variant="caption" color="text.secondary">
                    {entry.createdAt ? new Date(entry.createdAt).toLocaleString() : 'Date unavailable'}
                    {entry.createdBy ? ` · ${entry.createdBy}` : ''}
                  </Typography>
                  <Typography variant="body2" sx={{ whiteSpace: 'pre-wrap', overflowWrap: 'anywhere' }}>
                    {entry.note}
                  </Typography>
                </Box>
              ))}
            </Box>
          )}
          {statusMutation.isError && (
            <Alert severity="error" sx={{ mt: 2 }}>
              {isAxiosError<{ message?: string }>(statusMutation.error)
                ? statusMutation.error.response?.data?.message ?? 'Failed to change status'
                : 'Failed to change status'}
            </Alert>
          )}
        </DialogContent>
        <DialogActions>
          <Button disabled={statusMutation.isPending}
            onClick={() => { setStatusEmployee(null); statusMutation.reset(); }}>Cancel</Button>
          <Button variant="contained"
            disabled={!statusEmployee || statusMutation.isPending || !statusHistory.isSuccess ||
              !statusNote.trim() || nextStatus === statusEmployee.status}
            onClick={() => {
              if (statusEmployee) {
                statusMutation.mutate({ id: statusEmployee.id, status: nextStatus, note: statusNote });
              }
            }}>
            Save Status
          </Button>
        </DialogActions>
      </Dialog>
    </Box>
  );
}
