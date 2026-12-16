import { useState } from 'react';
import {
  Alert, Button, Dialog, DialogActions, DialogContent, DialogTitle, Stack, TextField,
} from '@mui/material';

export interface OrgItemValues {
  code: string;
  name: string;
  gradeLevel: string;
}

interface Props {
  title: string;
  initial: OrgItemValues;
  withGrade?: boolean;
  saving: boolean;
  error: string | null;
  onClose: () => void;
  onSave: (values: OrgItemValues) => void;
}

/** Render with a `key` unique to the edited item so the form restarts from `initial` for each item. */
export default function EditOrgItemDialog({ title, initial, withGrade, saving, error, onClose, onSave }: Props) {
  const [values, setValues] = useState(initial);
  const canSave = !saving && !!values.code.trim() && !!values.name.trim();

  return (
    <Dialog open onClose={onClose} maxWidth="xs" fullWidth>
      <DialogTitle>{title}</DialogTitle>
      <DialogContent>
        {error && <Alert severity="error" sx={{ mb: 2 }}>{error}</Alert>}
        <Stack spacing={2} sx={{ mt: 1 }}>
          <TextField label="Code" value={values.code} fullWidth
            onChange={(e) => setValues({ ...values, code: e.target.value })} />
          <TextField label="Name" value={values.name} fullWidth autoFocus
            onChange={(e) => setValues({ ...values, name: e.target.value })} />
          {withGrade && (
            <TextField label="Grade" type="number" value={values.gradeLevel} fullWidth
              onChange={(e) => setValues({ ...values, gradeLevel: e.target.value })} />
          )}
        </Stack>
      </DialogContent>
      <DialogActions>
        <Button onClick={onClose}>Cancel</Button>
        <Button variant="contained" disabled={!canSave} onClick={() => onSave(values)}>Save</Button>
      </DialogActions>
    </Dialog>
  );
}
