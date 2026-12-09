import { useEffect, useState } from 'react';
import {
  Alert, Button, Dialog, DialogActions, DialogContent, DialogTitle, Grid, TextField, Typography,
} from '@mui/material';
import { useMutation, useQueryClient } from '@tanstack/react-query';
import { invoiceApi, type CompanyProfile } from '@/api/invoiceApi';
import { errorMessage } from '@/pages/assets/common';

interface Props {
  open: boolean;
  company: CompanyProfile;
  onClose: () => void;
}

const FIELDS: { key: keyof CompanyProfile; label: string; xs?: number; upper?: boolean; hint?: string }[] = [
  { key: 'companyName', label: 'Company name', xs: 12 },
  { key: 'tagline', label: 'Tagline (under the name)', xs: 12 },
  { key: 'addressLine1', label: 'Address line 1', xs: 12 },
  { key: 'addressLine2', label: 'Address line 2', xs: 12 },
  { key: 'phone', label: 'Phone' },
  { key: 'email', label: 'Email' },
  { key: 'website', label: 'Website' },
  { key: 'signatureLine', label: 'Signature place line' },
  { key: 'gstin', label: 'GSTIN', upper: true, hint: '15 characters' },
  { key: 'pan', label: 'PAN', upper: true, hint: '10 characters' },
  { key: 'bankAccountName', label: 'Bank A/c name', xs: 12 },
  { key: 'bankAccountNo', label: 'Bank A/c no' },
  { key: 'bankName', label: 'Bank name' },
  { key: 'bankBranch', label: 'Branch (without the word "Branch")' },
  { key: 'ifscCode', label: 'IFSC', upper: true, hint: '11 characters' },
  { key: 'micr', label: 'MICR', hint: '9 digits' },
];

export default function CompanyDetailsDialog({ open, company, onClose }: Props) {
  const qc = useQueryClient();
  const [form, setForm] = useState<CompanyProfile>(company);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    if (open) { setForm(company); setError(null); }
  }, [open, company]);

  const save = useMutation({
    mutationFn: () => invoiceApi.saveCompany(form),
    onSuccess: () => { qc.invalidateQueries({ queryKey: ['companyProfile'] }); onClose(); },
    onError: (e) => setError(errorMessage(e, 'Could not save the company details')),
  });

  return (
    <Dialog open={open} onClose={onClose} maxWidth="md" fullWidth>
      <DialogTitle>Company &amp; bank details</DialogTitle>
      <DialogContent dividers>
        <Typography variant="body2" color="text.secondary" sx={{ mb: 2 }}>
          These appear on every invoice (letterhead, bank details, GSTIN and PAN).
        </Typography>
        {error && <Alert severity="error" sx={{ mb: 2 }}>{error}</Alert>}
        <Grid container spacing={2}>
          {FIELDS.map((f) => (
            <Grid item xs={12} sm={f.xs ?? 6} key={f.key}>
              <TextField fullWidth size="small" label={f.label} helperText={f.hint} required={f.key === 'companyName'}
                value={form[f.key] ?? ''}
                onChange={(e) => setForm((s) => ({ ...s, [f.key]: f.upper ? e.target.value.toUpperCase() : e.target.value }))} />
            </Grid>
          ))}
        </Grid>
      </DialogContent>
      <DialogActions>
        <Button onClick={onClose}>Cancel</Button>
        <Button variant="contained" disabled={!form.companyName?.trim() || save.isPending} onClick={() => save.mutate()}>
          Save
        </Button>
      </DialogActions>
    </Dialog>
  );
}
