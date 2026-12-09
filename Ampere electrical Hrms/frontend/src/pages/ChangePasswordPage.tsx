import { useState } from 'react';
import { Alert, Box, Button, Card, CardContent, CircularProgress, TextField, Typography } from '@mui/material';
import { useForm } from 'react-hook-form';
import { useNavigate } from 'react-router-dom';
import { isAxiosError } from 'axios';
import { authApi } from '@/api/authApi';
import { useAppDispatch, useAppSelector } from '@/store/hooks';
import { logout } from '@/store/authSlice';

interface Form {
  currentPassword: string;
  newPassword: string;
  confirmPassword: string;
}

export default function ChangePasswordPage() {
  const { register, handleSubmit, watch, formState: { errors } } = useForm<Form>();
  const [error, setError] = useState<string | null>(null);
  const [saving, setSaving] = useState(false);
  const dispatch = useAppDispatch();
  const navigate = useNavigate();
  const forced = useAppSelector((s) => s.auth.user?.mustChangePassword) ?? false;

  const onSubmit = async (data: Form) => {
    setError(null);
    setSaving(true);
    try {
      await authApi.changePassword(data.currentPassword, data.newPassword);
      // Changing the password signs out every session, so sign in again with the new one.
      dispatch(logout());
      navigate('/login', { replace: true, state: { passwordChanged: true } });
    } catch (e) {
      setError(isAxiosError<{ message?: string }>(e)
        ? e.response?.data?.message ?? 'Could not change the password'
        : 'Could not change the password');
    } finally {
      setSaving(false);
    }
  };

  return (
    <Box sx={{ maxWidth: 440 }}>
      <Typography variant="h5" gutterBottom>Change Password</Typography>
      {forced && (
        <Alert severity="warning" sx={{ mb: 2 }}>
          You are using a temporary password. Choose your own password to continue.
        </Alert>
      )}
      <Card>
        <CardContent>
          {error && <Alert severity="error" sx={{ mb: 2 }}>{error}</Alert>}
          <Box component="form" onSubmit={handleSubmit(onSubmit)} noValidate>
            <TextField fullWidth margin="normal" type="password" label="Current password"
              {...register('currentPassword', { required: 'Required' })}
              error={!!errors.currentPassword} helperText={errors.currentPassword?.message} />
            <TextField fullWidth margin="normal" type="password" label="New password"
              {...register('newPassword', {
                required: 'Required',
                validate: (v) => (v.length >= 8 && /[A-Z]/.test(v) && /[a-z]/.test(v) && /\d/.test(v))
                  || 'At least 8 characters with an upper-case letter, a lower-case letter and a digit',
              })}
              error={!!errors.newPassword}
              helperText={errors.newPassword?.message ?? '8+ characters, with upper, lower and a digit'} />
            <TextField fullWidth margin="normal" type="password" label="Confirm new password"
              {...register('confirmPassword', {
                required: 'Required',
                validate: (v) => v === watch('newPassword') || 'Passwords do not match',
              })}
              error={!!errors.confirmPassword} helperText={errors.confirmPassword?.message} />
            <Button type="submit" variant="contained" disabled={saving} sx={{ mt: 2 }}>
              {saving ? <CircularProgress size={22} /> : 'Change password'}
            </Button>
          </Box>
        </CardContent>
      </Card>
    </Box>
  );
}
