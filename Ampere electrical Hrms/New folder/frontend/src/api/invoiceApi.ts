import { apiClient } from './client';
import type { ApiResponse } from '@/types';

export interface CompanyProfile {
  companyName: string;
  tagline?: string | null;
  addressLine1?: string | null;
  addressLine2?: string | null;
  phone?: string | null;
  website?: string | null;
  email?: string | null;
  gstin?: string | null;
  pan?: string | null;
  bankAccountName?: string | null;
  bankAccountNo?: string | null;
  bankName?: string | null;
  bankBranch?: string | null;
  ifscCode?: string | null;
  micr?: string | null;
  signatureLine?: string | null;
}

export interface ExcelSheetData {
  sheetNames: string[];
  sheetIndex: number;
  columns: string[];
  rows: string[][];
}

export type PaymentStatus = 'UNPAID' | 'PARTIAL' | 'PAID';

export interface RegisterInvoice {
  id: number;
  invoiceNo: string;
  invoiceDate: string;
  clientId: number | null;
  clientName: string;
  projectName: string | null;
  billType: string | null;
  raBillNo: string | null;
  workOrderNo: string | null;
  amountWithoutGst: number;
  gstAmount: number;
  amountWithGst: number;
  ewayBillNo: string | null;
  paymentStatus: PaymentStatus;
  /** True when the full invoice was stored, so it can be opened again. */
  hasData: boolean;
}

export type SaveInvoiceBody = Omit<RegisterInvoice, 'id' | 'ewayBillNo' | 'paymentStatus' | 'hasData'> & {
  invoiceData?: string;
};

export interface RegisterQuery {
  month?: number;
  year?: number;
  from?: string;
  to?: string;
}

export const invoiceApi = {
  downloadRegister: async (format: 'excel' | 'pdf', q: RegisterQuery) =>
    (await apiClient.get<Blob>(`/v1/reports/invoice/register/download/${format}`,
      { params: q, responseType: 'blob' })).data,
  getInvoiceData: async (id: number) =>
    (await apiClient.get<ApiResponse<string | null>>(`/v1/reports/invoice/register/${id}/data`)).data.data,
  listRegister: async (q: RegisterQuery) =>
    (await apiClient.get<ApiResponse<RegisterInvoice[]>>('/v1/reports/invoice/register', { params: q })).data.data,
  saveToRegister: async (body: SaveInvoiceBody) =>
    (await apiClient.post<ApiResponse<RegisterInvoice>>('/v1/reports/invoice/register', body)).data.data,
  updateRegister: async (id: number, body: { ewayBillNo?: string; paymentStatus?: PaymentStatus; billType?: string }) =>
    (await apiClient.put<ApiResponse<RegisterInvoice>>(`/v1/reports/invoice/register/${id}`, body)).data.data,
  getCompany: async () => (await apiClient.get<ApiResponse<CompanyProfile>>('/v1/company-profile')).data.data,
  saveCompany: async (body: CompanyProfile) =>
    (await apiClient.put<ApiResponse<CompanyProfile>>('/v1/company-profile', body)).data.data,
  parseExcel: async (file: File, sheetIndex = 0) => {
    const form = new FormData();
    form.append('file', file);
    form.append('sheetIndex', String(sheetIndex));
    const res = await apiClient.post<ApiResponse<ExcelSheetData>>('/v1/reports/invoice/parse-excel', form,
      { headers: { 'Content-Type': 'multipart/form-data' } });
    return res.data.data;
  },
  nextNumber: async (prefix: string) => {
    const res = await apiClient.get<ApiResponse<{ prefix: string; number: number }>>(
      '/v1/reports/invoice/next-number', { params: { prefix } });
    return res.data.data;
  },
  numberUsed: async (prefix: string, number: number) => {
    const res = await apiClient.post<ApiResponse<{ prefix: string; number: number }>>(
      '/v1/reports/invoice/number-used', { prefix, number });
    return res.data.data;
  },
};
