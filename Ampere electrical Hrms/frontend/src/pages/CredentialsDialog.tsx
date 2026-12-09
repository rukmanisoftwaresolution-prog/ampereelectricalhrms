import { useState } from 'react';
import {
  Alert, Button, Dialog, DialogActions, DialogContent, DialogTitle, IconButton, InputAdornment,
  Stack, TextField, Tooltip, Typography,
} from '@mui/material';
import ContentCopyIcon from '@mui/icons-material/ContentCopy';
import type { LoginCredentials } from '@/types';

interface Props {
  title: string;
  employeeName: string;
  credentials: LoginCredentials;
  onClose: () => void;
}

/** Shows a freshly issued temporary password. It is not stored anywhere, so this is the only chance to copy it. */
export default function CredentialsDialog({ title, employeeName, credentials, onClose }: Props) {
  const [copied, setCopied] = useState<string | null>(null);

  const copy = async (label: string, value: string) => {
    try {
      await navigator.clipboard.writeText(value);
      setCopied(label);
    } catch {
      setCopied(null);
    }
  };

  const field = (label: string, value: string) => (
    <TextField label={label} value={value} fullWidth size="small"
      InputProps={{
        readOnly: true,
        endAdornment: (
          <InputAdornment position="end">
            <Tooltip title={copied === label ? 'Copied' : 'Copy'}>
              <IconButton size="small" aria-label={`Copy ${label}`} onClick={() => copy(label, value)}>
                <ContentCopyIcon fontSize="small" />
              </IconButton>
            </Tooltip>
          </InputAdornment>
        ),
      }} />
  );

  return (
    <Dialog open onClose={onClose} maxWidth="xs" fullWidth>
      <DialogTitle>{title}</DialogTitle>
      <DialogContent>
        <Typography sx={{ mb: 2 }}>{employeeName}</Typography>
        <Alert severity="warning" sx={{ mb: 2 }}>
          This temporary password is shown only once. Give it to the employee now; they must choose
          their own password when they first sign in.
        </Alert>
        <Stack spacing={2}>
          {field('Employee ID (login)', credentials.loginId)}
          {field('Email (also works to sign in)', credentials.email)}
          {field('Temporary password', credentials.temporaryPassword)}
        </Stack>
      </DialogContent>
      <DialogActions>
        <Button variant="contained" onClick={onClose}>Done</Button>
      </DialogActions>
    </Dialog>
  );
}
