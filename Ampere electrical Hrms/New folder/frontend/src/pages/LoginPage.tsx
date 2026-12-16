import { useState } from 'react';
import {
  Alert, Avatar, Box, Button, Card, CardContent, CircularProgress, Container,
  TextField, Typography,
} from '@mui/material';
import LockOutlinedIcon from '@mui/icons-material/LockOutlined';
import { useForm } from 'react-hook-form';
import { useNavigate, useLocation } from 'react-router-dom';
import { authApi } from '@/api/authApi';
import { useAppDispatch } from '@/store/hooks';
import { setCredentials } from '@/store/authSlice';

interface LoginForm {
  identifier: string;
  password: string;
}

export default function LoginPage() {
  const { register, handleSubmit, formState: { errors } } = useForm<LoginForm>();
  const [error, setError] = useState<string | null>(null);
  const [loading, setLoading] = useState(false);
  const dispatch = useAppDispatch();
  const navigate = useNavigate();
  const location = useLocation();
  const from = (location.state as { from?: { pathname: string } })?.from?.pathname ?? '/dashboard';
  const passwordChanged = (location.state as { passwordChanged?: boolean } | null)?.passwordChanged;

  const onSubmit = async (data: LoginForm) => {
    setError(null);
    setLoading(true);
    try {
      const res = await authApi.login(data.identifier, data.password);
      dispatch(setCredentials({
        accessToken: res.accessToken,
        refreshToken: res.refreshToken,
        user: res.user,
      }));
      // Only a forced change sends the user to the change-password page; otherwise don't land back on it.
      const target = from === '/change-password' && !res.user.mustChangePassword ? '/dashboard' : from;
      navigate(target, { replace: true });
    } catch (e: any) {
      setError(e?.response?.data?.message ?? 'Login failed. Check your credentials.');
    } finally {
      setLoading(false);
    }
  };

  return (
    <Box sx={{
      minHeight: '100vh', display: 'flex', alignItems: 'center',
      backgroundImage: 'linear-gradient(135deg, rgba(15,61,22,0.65) 0%, rgba(27,61,22,0.55) 100%), url(/login-bg.svg)',
      backgroundSize: 'cover',
      backgroundPosition: 'center',
      backgroundRepeat: 'no-repeat',
    }}>
      <Container maxWidth="xs">
        <Card elevation={8} sx={{ backdropFilter: 'blur(2px)' }}>
          <CardContent sx={{ p: 4 }}>
            <Box sx={{ display: 'flex', flexDirection: 'column', alignItems: 'center', mb: 2 }}>
              <Avatar sx={{ bgcolor: 'primary.main', mb: 1 }}>
                <LockOutlinedIcon />
              </Avatar>
              <Typography variant="h5">HRMS Sign In</Typography>
              <Typography variant="body2" color="text.secondary">
                Employee ID, email, or mobile
              </Typography>
            </Box>

            {passwordChanged && !error && (
              <Alert severity="success" sx={{ mb: 2 }}>Password changed. Sign in with your new password.</Alert>
            )}
            {error && <Alert severity="error" sx={{ mb: 2 }}>{error}</Alert>}

            <Box component="form" onSubmit={handleSubmit(onSubmit)} noValidate>
              <TextField
                fullWidth margin="normal" label="Identifier" autoFocus
                {...register('identifier', { required: 'Identifier is required' })}
                error={!!errors.identifier} helperText={errors.identifier?.message}
              />
              <TextField
                fullWidth margin="normal" label="Password" type="password"
                {...register('password', { required: 'Password is required' })}
                error={!!errors.password} helperText={errors.password?.message}
              />
              <Button type="submit" fullWidth variant="contained" size="large"
                disabled={loading} sx={{ mt: 3 }}>
                {loading ? <CircularProgress size={24} /> : 'Sign In'}
              </Button>
            </Box>

            <Typography variant="caption" color="text.secondary"
              sx={{ display: 'block', mt: 2, textAlign: 'center' }}>
              Demo: admin@hrms.local / Admin@123
            </Typography>
          </CardContent>
        </Card>
      </Container>
    </Box>
  );
}
