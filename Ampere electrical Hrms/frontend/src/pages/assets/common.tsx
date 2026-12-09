import { useState } from 'react';
import { Autocomplete, Chip, TextField } from '@mui/material';
import { useQuery } from '@tanstack/react-query';
import { employeeApi } from '@/api/employeeApi';
import type { Employee } from '@/types';
import type { AssetStatus } from '@/api/assetsApi';

export const errorMessage = (e: any, fallback: string) => e?.response?.data?.message ?? fallback;

/** 2026-11-25 (or a full timestamp) as 25 Nov 2026. */
export const dateText = (value?: string | null) => {
  if (!value) return '—';
  const d = new Date(value.length <= 10 ? `${value}T00:00:00` : value);
  return Number.isNaN(d.getTime()) ? value : d.toLocaleDateString('en-IN', { day: '2-digit', month: 'short', year: 'numeric' });
};

export const dateTimeText = (value?: string | null) => {
  if (!value) return '—';
  const d = new Date(value);
  return Number.isNaN(d.getTime()) ? value : d.toLocaleString('en-IN', { day: '2-digit', month: 'short', year: 'numeric', hour: '2-digit', minute: '2-digit' });
};

export const today = () => {
  const d = new Date();
  return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`;
};

export const CATEGORIES = ['Tool', 'Laptop', 'Mobile', 'Vehicle', 'Safety Equipment', 'Furniture', 'Measuring Instrument', 'Other'];
export const CONDITIONS = ['NEW', 'GOOD', 'FAIR', 'DAMAGED'];

export const statusLabel: Record<string, string> = {
  AVAILABLE: 'Available', ASSIGNED: 'Assigned', IN_REPAIR: 'In repair', LOST: 'Lost', RETIRED: 'Retired',
};

const statusColor: Record<AssetStatus, 'success' | 'info' | 'warning' | 'error' | 'default'> = {
  AVAILABLE: 'success', ASSIGNED: 'info', IN_REPAIR: 'warning', LOST: 'error', RETIRED: 'default',
};

export function StatusChip({ status }: { status: AssetStatus }) {
  return <Chip size="small" label={statusLabel[status] ?? status} color={statusColor[status] ?? 'default'} />;
}

export const eventLabel: Record<string, string> = {
  CREATED: 'Added', ASSIGNED: 'Assigned', RETURNED: 'Returned', SENT_TO_REPAIR: 'Sent to repair',
  REPAIRED: 'Repaired', LOST: 'Marked lost', FOUND: 'Found', RETIRED: 'Retired',
};

export const stockLabel: Record<string, string> = {
  STOCK_IN: 'Stock in', ISSUE: 'Issued', RETURN: 'Returned', ADJUSTMENT: 'Correction',
};

interface PickerProps {
  value: Employee | null;
  onChange: (employee: Employee | null) => void;
  label?: string;
}

/** Search-as-you-type employee chooser. */
export function EmployeePicker({ value, onChange, label = 'Employee' }: PickerProps) {
  const [input, setInput] = useState('');
  const { data } = useQuery({
    queryKey: ['employeePicker', input],
    queryFn: () => employeeApi.search({ search: input, size: 20 }),
  });
  return (
    <Autocomplete
      size="small"
      options={data?.content ?? []}
      value={value}
      onChange={(_, v) => onChange(v)}
      inputValue={input}
      onInputChange={(_, v) => setInput(v)}
      isOptionEqualToValue={(a, b) => a.id === b.id}
      getOptionLabel={(e) => `${e.fullName} (${e.employeeCode})`}
      filterOptions={(options) => options}
      renderInput={(params) => <TextField {...params} label={label} placeholder="Type a name or code" />}
    />
  );
}
