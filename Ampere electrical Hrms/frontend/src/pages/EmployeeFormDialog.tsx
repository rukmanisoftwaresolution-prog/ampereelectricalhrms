import { useEffect } from 'react';
import {
  Alert, Button, Dialog, DialogActions, DialogContent, DialogTitle, Grid, MenuItem, TextField,
} from '@mui/material';
import { isAxiosError } from 'axios';
import { Controller, useForm } from 'react-hook-form';
import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { departmentApi, designationApi, employeeApi, locationApi } from '@/api/employeeApi';
import type { Employee, EmployeeCategory, EmployeeRequest, EmploymentType } from '@/types';

interface Props {
  open: boolean;
  onClose: () => void;
  /** Called with the new employee (including their one-time temporary password) after creation. */
  onCreated?: (employee: Employee) => void;
  editing: Employee | null;
  orgId: number;
}

const employmentTypes: EmploymentType[] = ['PERMANENT', 'CONTRACT', 'TEMPORARY', 'INTERNSHIP'];
const categories: EmployeeCategory[] = ['Unskilled', 'Semi-skilled', 'Skilled', 'Highly skilled'];

export default function EmployeeFormDialog({ open, onClose, onCreated, editing, orgId }: Props) {
  const queryClient = useQueryClient();
  const { register, handleSubmit, reset, control, watch, setValue, formState: { errors } } =
    useForm<EmployeeRequest>();

  const { data: departments } = useQuery({
    queryKey: ['departments', orgId],
    queryFn: () => departmentApi.list(orgId),
  });
  const { data: designations } = useQuery({
    queryKey: ['designations', orgId],
    queryFn: () => designationApi.list(orgId),
  });
  const { data: locations } = useQuery({
    queryKey: ['locations', orgId],
    queryFn: () => locationApi.list(orgId),
  });

  // Inactive entries stay selectable only when they are the employee's current value.
  const locationOptions = (locations ?? []).filter((l) => l.active || l.id === editing?.locationId);
  const selectedLocationId = watch('locationId');
  const subLocationOptions = (locationOptions.find((l) => l.id === Number(selectedLocationId))?.subLocations ?? [])
    .filter((s) => s.active || s.id === editing?.subLocationId);

  useEffect(() => {
    if (editing) {
      reset({
        orgId: editing.orgId,
        firstName: editing.firstName,
        lastName: editing.lastName,
        email: editing.email,
        phoneNumber: editing.phoneNumber ?? undefined,
        dateOfBirth: editing.dateOfBirth ?? undefined,
        departmentId: editing.departmentId ?? undefined,
        designationId: editing.designationId ?? undefined,
        dateOfJoining: editing.dateOfJoining,
        employmentType: editing.employmentType ?? undefined,
        locationId: editing.locationId ?? undefined,
        subLocationId: editing.subLocationId ?? undefined,
        esic: editing.esic ?? '',
        uan: editing.uan ?? '',
        category: editing.category ?? undefined,
        aadhaar: editing.aadhaar ?? '',
        annualSalary: editing.annualSalary ?? undefined,
        fatherName: editing.fatherName ?? '',
        bankAccountNo: editing.bankAccountNo ?? '',
        ifscCode: editing.ifscCode ?? '',
        bankName: editing.bankName ?? '',
        dailyWage: editing.dailyWage ?? undefined,
        fixedTakeHome: editing.fixedTakeHome ?? undefined,
      });
    } else {
      reset({ orgId, firstName: '', lastName: '', email: '',
        esic: '', uan: '', aadhaar: '', fatherName: '', bankAccountNo: '', ifscCode: '', bankName: '',
        dateOfJoining: new Date().toISOString().slice(0, 10) });
    }
  }, [editing, orgId, reset]);

  const mutation = useMutation({
    mutationFn: (payload: EmployeeRequest) =>
      editing ? employeeApi.update(editing.id, payload) : employeeApi.create(payload),
    onSuccess: (saved) => {
      queryClient.invalidateQueries({ queryKey: ['employees'] });
      if (!editing) onCreated?.(saved);
      onClose();
    },
  });

  const onSubmit = (data: EmployeeRequest) => {
    mutation.mutate({
      ...data,
      orgId: Number(orgId),
      // An empty date box arrives as "", which the server cannot read as a date.
      dateOfBirth: data.dateOfBirth || undefined,
      departmentId: data.departmentId ? Number(data.departmentId) : undefined,
      designationId: data.designationId ? Number(data.designationId) : undefined,
      locationId: data.locationId ? Number(data.locationId) : undefined,
      subLocationId: data.locationId && data.subLocationId ? Number(data.subLocationId) : undefined,
      aadhaar: data.aadhaar?.trim() ? data.aadhaar.trim() : undefined,
      // The input yields a string; an empty box means "no salary".
      annualSalary: String(data.annualSalary ?? '').trim() === '' ? undefined : Number(data.annualSalary),
      fatherName: data.fatherName?.trim() || undefined,
      bankAccountNo: data.bankAccountNo?.trim() || undefined,
      ifscCode: data.ifscCode?.trim() ? data.ifscCode.trim().toUpperCase() : undefined,
      bankName: data.bankName?.trim() || undefined,
      dailyWage: String(data.dailyWage ?? '').trim() === '' ? undefined : Number(data.dailyWage),
      fixedTakeHome: String(data.fixedTakeHome ?? '').trim() === '' ? undefined : Number(data.fixedTakeHome),
    });
  };

  const handleClose = () => {
    mutation.reset();
    onClose();
  };

  return (
    <Dialog open={open} onClose={handleClose} maxWidth="sm" fullWidth>
      <form onSubmit={handleSubmit(onSubmit)}>
        <DialogTitle>{editing ? 'Edit Employee' : 'Add Employee'}</DialogTitle>
        <DialogContent>
          {mutation.isError && (
            <Alert severity="error">
              {isAxiosError<{ message?: string }>(mutation.error)
                ? mutation.error.response?.data?.message ?? 'Failed to save employee'
                : 'Failed to save employee'}
            </Alert>
          )}
          <Grid container spacing={2} sx={{ mt: 0 }}>
            <Grid item xs={12} sm={6}>
              <TextField fullWidth label="Employee Code" disabled
                value={editing?.employeeCode ?? 'Generated automatically'}
                InputLabelProps={{ shrink: true }} />
            </Grid>
            <Grid item xs={12} sm={6}>
              <TextField fullWidth label="Date of Joining" type="date"
                InputLabelProps={{ shrink: true }}
                {...register('dateOfJoining', { required: 'Required' })}
                error={!!errors.dateOfJoining} helperText={errors.dateOfJoining?.message} />
            </Grid>
            <Grid item xs={12} sm={6}>
              <TextField fullWidth label="First Name"
                {...register('firstName', { required: 'Required' })}
                error={!!errors.firstName} helperText={errors.firstName?.message} />
            </Grid>
            <Grid item xs={12} sm={6}>
              <TextField fullWidth label="Last Name"
                {...register('lastName', { required: 'Required' })}
                error={!!errors.lastName} helperText={errors.lastName?.message} />
            </Grid>
            <Grid item xs={12} sm={6}>
              <TextField fullWidth label="Email" type="email"
                {...register('email', { required: 'Required' })}
                error={!!errors.email} helperText={errors.email?.message} />
            </Grid>
            <Grid item xs={12} sm={6}>
              <TextField fullWidth label="Phone" {...register('phoneNumber')} />
            </Grid>
            <Grid item xs={12} sm={6}>
              <TextField fullWidth label="Date of Birth" type="date"
                InputLabelProps={{ shrink: true }}
                inputProps={{ max: new Date().toISOString().slice(0, 10) }}
                {...register('dateOfBirth', {
                  validate: (value) => !value || value <= new Date().toISOString().slice(0, 10)
                    || 'Date of birth cannot be in the future',
                })}
                error={!!errors.dateOfBirth}
                helperText={errors.dateOfBirth?.message ?? 'Used for Age in the Cluster Statement'} />
            </Grid>
            <Grid item xs={12} sm={6}>
              <Controller name="departmentId" control={control} defaultValue={undefined}
                render={({ field }) => (
                  <TextField fullWidth select label="Department"
                    value={field.value ?? ''} onChange={field.onChange}>
                    <MenuItem value=""><em>None</em></MenuItem>
                    {(departments ?? []).map((d) => (
                      <MenuItem key={d.id} value={d.id}>{d.name}</MenuItem>
                    ))}
                  </TextField>
                )} />
            </Grid>
            <Grid item xs={12} sm={6}>
              <Controller name="designationId" control={control} defaultValue={undefined}
                render={({ field }) => (
                  <TextField fullWidth select label="Designation"
                    value={field.value ?? ''} onChange={field.onChange}>
                    <MenuItem value=""><em>None</em></MenuItem>
                    {(designations ?? []).map((d) => (
                      <MenuItem key={d.id} value={d.id}>{d.name}</MenuItem>
                    ))}
                  </TextField>
                )} />
            </Grid>
            <Grid item xs={12} sm={6}>
              <TextField fullWidth select label="Employment Type" defaultValue=""
                {...register('employmentType')}>
                {employmentTypes.map((t) => (
                  <MenuItem key={t} value={t}>{t}</MenuItem>
                ))}
              </TextField>
            </Grid>
            <Grid item xs={12} sm={6}>
              <Controller name="locationId" control={control} defaultValue={undefined}
                render={({ field }) => (
                  <TextField fullWidth select label="Location"
                    value={locationOptions.some((l) => l.id === field.value) ? field.value : ''}
                    onChange={(e) => {
                      field.onChange(e);
                      setValue('subLocationId', undefined);
                    }}
                    helperText={editing?.workLocation && !editing.locationId
                      ? `Current: ${editing.workLocation} (not linked to a location)` : undefined}>
                    <MenuItem value=""><em>None</em></MenuItem>
                    {locationOptions.map((l) => (
                      <MenuItem key={l.id} value={l.id}>{l.name}</MenuItem>
                    ))}
                  </TextField>
                )} />
            </Grid>
            <Grid item xs={12} sm={6}>
              <Controller name="subLocationId" control={control} defaultValue={undefined}
                render={({ field }) => (
                  <TextField fullWidth select label="Sub Location" disabled={!selectedLocationId}
                    value={subLocationOptions.some((s) => s.id === field.value) ? field.value : ''}
                    onChange={field.onChange}>
                    <MenuItem value=""><em>None</em></MenuItem>
                    {subLocationOptions.map((s) => (
                      <MenuItem key={s.id} value={s.id}>{s.name}</MenuItem>
                    ))}
                  </TextField>
                )} />
            </Grid>
            <Grid item xs={12} sm={6}>
              <TextField fullWidth required label="ESIC" inputProps={{ maxLength: 255 }}
                {...register('esic', { validate: (value) => !!value?.trim() || 'Required' })}
                error={!!errors.esic} helperText={errors.esic?.message} />
            </Grid>
            <Grid item xs={12} sm={6}>
              <TextField fullWidth required label="UAN" inputProps={{ maxLength: 255 }}
                {...register('uan', { validate: (value) => !!value?.trim() || 'Required' })}
                error={!!errors.uan} helperText={errors.uan?.message} />
            </Grid>
            <Grid item xs={12} sm={6}>
              <Controller name="category" control={control} rules={{ required: 'Required' }}
                render={({ field }) => (
                  <TextField fullWidth required select label="Category"
                    value={field.value ?? ''} onChange={field.onChange} onBlur={field.onBlur}
                    inputRef={field.ref} error={!!errors.category} helperText={errors.category?.message}>
                    {categories.map((category) => <MenuItem key={category} value={category}>{category}</MenuItem>)}
                  </TextField>
                )} />
            </Grid>
            <Grid item xs={12} sm={6}>
              <TextField fullWidth label="Aadhaar" placeholder="12 digits"
                inputProps={{ maxLength: 12, inputMode: 'numeric' }}
                {...register('aadhaar', {
                  validate: (value) => !value?.trim() || /^\d{12}$/.test(value.trim()) || 'Aadhaar must be 12 digits',
                })}
                error={!!errors.aadhaar} helperText={errors.aadhaar?.message} />
            </Grid>
            <Grid item xs={12} sm={6}>
              <TextField fullWidth label="Annual Salary (₹)" type="number"
                inputProps={{ min: 0, step: '0.01' }}
                {...register('annualSalary', {
                  validate: (value) => {
                    const text = String(value ?? '').trim();
                    return text === '' || Number(text) >= 0 || 'Salary cannot be negative';
                  },
                })}
                error={!!errors.annualSalary} helperText={errors.annualSalary?.message} />
            </Grid>
            <Grid item xs={12} sm={6}>
              <TextField fullWidth label="Daily Wage (₹)" type="number"
                inputProps={{ min: 0, step: '0.01' }}
                {...register('dailyWage', {
                  validate: (value) => {
                    const text = String(value ?? '').trim();
                    return text === '' || Number(text) >= 0 || 'Daily wage cannot be negative';
                  },
                })}
                error={!!errors.dailyWage}
                helperText={errors.dailyWage?.message ?? 'Used in the wage Excel. Blank = standard rate for the category'} />
            </Grid>
            <Grid item xs={12} sm={6}>
              <TextField fullWidth label="Fixed Take-home (₹ / month)" type="number"
                inputProps={{ min: 0, step: '0.01' }}
                {...register('fixedTakeHome', {
                  validate: (value) => {
                    const text = String(value ?? '').trim();
                    return text === '' || Number(text) >= 0 || 'Fixed take-home cannot be negative';
                  },
                })}
                error={!!errors.fixedTakeHome}
                helperText={errors.fixedTakeHome?.message ?? 'Used in the Cluster Statement to work out Other Allow. Blank = not used'} />
            </Grid>
            <Grid item xs={12} sm={6}>
              <TextField fullWidth label="Father / Husband Name" inputProps={{ maxLength: 150 }}
                {...register('fatherName')} />
            </Grid>
            <Grid item xs={12} sm={6}>
              <TextField fullWidth label="Bank Name" inputProps={{ maxLength: 100 }}
                {...register('bankName')} />
            </Grid>
            <Grid item xs={12} sm={6}>
              <TextField fullWidth label="Bank Account No" inputProps={{ maxLength: 30, inputMode: 'numeric' }}
                {...register('bankAccountNo', {
                  validate: (value) => !value?.trim() || /^\d{6,30}$/.test(value.trim()) || 'Account number must be 6 to 30 digits',
                })}
                error={!!errors.bankAccountNo} helperText={errors.bankAccountNo?.message} />
            </Grid>
            <Grid item xs={12} sm={6}>
              <TextField fullWidth label="IFSC Code" placeholder="SBIN0001234" inputProps={{ maxLength: 11 }}
                {...register('ifscCode', {
                  validate: (value) => !value?.trim() || /^[A-Za-z]{4}0[A-Za-z0-9]{6}$/.test(value.trim())
                    || 'IFSC must look like SBIN0001234',
                })}
                error={!!errors.ifscCode} helperText={errors.ifscCode?.message} />
            </Grid>
          </Grid>
        </DialogContent>
        <DialogActions>
          <Button onClick={handleClose}>Cancel</Button>
          <Button type="submit" variant="contained" disabled={mutation.isPending}>
            {editing ? 'Save' : 'Create'}
          </Button>
        </DialogActions>
      </form>
    </Dialog>
  );
}
