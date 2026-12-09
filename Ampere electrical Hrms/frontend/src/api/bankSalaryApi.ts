import { apiClient } from './client';
import type { ApiResponse } from '@/types';

export interface BankSalaryLine {
  slNo: number;
  employeeCode: string;
  name: string;
  bankName: string;
  accountNo: string;
  ifscCode: string;
  location: string;
  salary: number;
  bankMissing: boolean;
}

export interface BankSalarySheet {
  title: string;
  cluster: string | null;
  periodLabel: string;
  from: string;
  to: string;
  lines: BankSalaryLine[];
  total: number;
  missingBank: number;
}

/** Either month + year, or from + to (ISO dates). locationIds limits the list to those locations. */
export interface BankSalaryQuery {
  month?: number;
  year?: number;
  from?: string;
  to?: string;
  locationIds?: number[];
}

const toParams = (q: BankSalaryQuery) => ({
  month: q.month,
  year: q.year,
  from: q.from,
  to: q.to,
  locationIds: q.locationIds?.length ? q.locationIds.join(',') : undefined,
});

export const bankSalaryApi = {
  preview: async (q: BankSalaryQuery) =>
    (await apiClient.get<ApiResponse<BankSalarySheet>>('/v1/payroll/bank-salary', { params: toParams(q) })).data.data,
  download: async (format: 'excel' | 'pdf', q: BankSalaryQuery) =>
    (await apiClient.get<Blob>(`/v1/payroll/bank-salary/download/${format}`,
      { params: toParams(q), responseType: 'blob' })).data,
};
