import { apiClient } from './client';
import type { ApiResponse, PageResponse } from '@/types';

const unwrap = <T>(p: Promise<{ data: ApiResponse<T> }>) => p.then((r) => r.data.data);

// ---- Leave ----
export const leaveApi = {
  types: () => unwrap<any[]>(apiClient.get('/v1/leave/types')),
  createType: (body: any) => unwrap<any>(apiClient.post('/v1/leave/types', body)),
  requests: (employeeId?: number) =>
    unwrap<any[]>(apiClient.get('/v1/leave/requests', { params: { employeeId } })),
  request: (body: any) => unwrap<any>(apiClient.post('/v1/leave/requests', body)),
  pending: () => unwrap<any[]>(apiClient.get('/v1/leave/requests/pending')),
  decide: (id: number, decision: string, remarks?: string) =>
    unwrap<any>(apiClient.patch(`/v1/leave/requests/${id}/decision`, { decision, remarks })),
  cancel: (id: number) => unwrap<any>(apiClient.patch(`/v1/leave/requests/${id}/cancel`)),
  balances: (employeeId?: number) =>
    unwrap<any[]>(apiClient.get('/v1/leave/balances', { params: { employeeId } })),
  holidays: (year?: number) => unwrap<any[]>(apiClient.get('/v1/leave/holidays', { params: { year } })),
  addHoliday: (body: { holidayDate: string; name: string; optional: boolean }) =>
    unwrap<any>(apiClient.post('/v1/leave/holidays', body)),
  deleteHoliday: (id: number) => unwrap<any>(apiClient.delete(`/v1/leave/holidays/${id}`)),
};

// ---- Attendance ----
export const attendanceApi = {
  me: () => unwrap<{
    id: number; employeeCode: string; fullName: string;
    workSite: { name: string; latitude: number; longitude: number; radiusMeters: number } | null;
  } | null>(apiClient.get('/v1/attendance/me')),
  punchIn: (body: any) => unwrap<any>(apiClient.post('/v1/attendance/punch-in', body)),
  punchOut: (body: any) => unwrap<any>(apiClient.post('/v1/attendance/punch-out', body)),
  history: (from: string, to: string, employeeId?: number) =>
    unwrap<any[]>(apiClient.get('/v1/attendance/history', { params: { from, to, employeeId } })),
  summary: (from: string, to: string, employeeId?: number) =>
    unwrap<any>(apiClient.get('/v1/attendance/summary', { params: { from, to, employeeId } })),
  shifts: () => unwrap<any[]>(apiClient.get('/v1/attendance/shifts')),
};

// ---- Payroll ----
export const payrollApi = {
  /** Downloads the logged-in user's own payslip (PDF) for a finished month. */
  myPayslip: async (month: number, year: number) => {
    const res = await apiClient.get<Blob>('/v1/payroll/my-payslip', { params: { month, year }, responseType: 'blob' });
    return res.data;
  },
  /** Downloads one of the monthly wage Excel files as a blob. */
  wageReport: async (kind: 'salary-statement' | 'form-ix' | 'cluster-statement',
    params: { month: number; year: number; locationId?: number; period: string }) => {
    const res = await apiClient.get<Blob>(`/v1/payroll/wage-reports/${kind}`, { params, responseType: 'blob' });
    return res.data;
  },
};

// ---- Claims ----
export const claimsApi = {
  myClaims: () => unwrap<any[]>(apiClient.get('/v1/claims')),
  pending: () => unwrap<any[]>(apiClient.get('/v1/claims/pending')),
  bills: (claimId: number) => unwrap<any[]>(apiClient.get(`/v1/claims/${claimId}/attachments`)),
  uploadBill: (claimId: number, file: File) => {
    const form = new FormData();
    form.append('file', file);
    return unwrap<any>(apiClient.post(`/v1/claims/${claimId}/attachments`, form,
      { headers: { 'Content-Type': 'multipart/form-data' } }));
  },
  deleteBill: (attachmentId: number) => unwrap<any>(apiClient.delete(`/v1/claims/attachments/${attachmentId}`)),
  billFile: async (attachmentId: number) =>
    (await apiClient.get<Blob>(`/v1/claims/attachments/${attachmentId}/file`, { responseType: 'blob' })).data,
  submit: (body: any) => unwrap<any>(apiClient.post('/v1/claims', body)),
  managerDecision: (id: number, decision: string, remarks?: string) =>
    unwrap<any>(apiClient.patch(`/v1/claims/${id}/manager-decision`, { decision, remarks })),
  financeDecision: (id: number, decision: string, remarks?: string) =>
    unwrap<any>(apiClient.patch(`/v1/claims/${id}/finance-decision`, { decision, remarks })),
  travel: (employeeId?: number) =>
    unwrap<any[]>(apiClient.get('/v1/claims/travel', { params: { employeeId } })),
  createTravel: (body: any) => unwrap<any>(apiClient.post('/v1/claims/travel', body)),
};

// ---- Recruitment ----
export const recruitmentApi = {
  candidates: (search?: string, status?: string, page = 0, size = 20) =>
    unwrap<PageResponse<any>>(
      apiClient.get('/v1/recruitment/candidates', { params: { search, status, page, size } })
    ),
  createCandidate: (body: any) => unwrap<any>(apiClient.post('/v1/recruitment/candidates', body)),
  updateStatus: (id: number, status: string, rating?: number) =>
    unwrap<any>(
      apiClient.patch(`/v1/recruitment/candidates/${id}/status`, null, { params: { status, rating } })
    ),
};

// ---- Performance ----
export const performanceApi = {
  goals: (employeeId?: number) =>
    unwrap<any[]>(apiClient.get('/v1/performance/goals', { params: { employeeId } })),
  createGoal: (body: any) => unwrap<any>(apiClient.post('/v1/performance/goals', body)),
  updateProgress: (id: number, body: any) =>
    unwrap<any>(apiClient.patch(`/v1/performance/goals/${id}/progress`, body)),
};

// ---- Helpdesk ----
export const helpdeskApi = {
  tickets: (status?: string, page = 0, size = 20) =>
    unwrap<PageResponse<any>>(apiClient.get('/v1/helpdesk/tickets', { params: { status, page, size } })),
  create: (body: any) => unwrap<any>(apiClient.post('/v1/helpdesk/tickets', body)),
  updateStatus: (id: number, status: string) =>
    unwrap<any>(apiClient.patch(`/v1/helpdesk/tickets/${id}/status`, null, { params: { status } })),
  faqs: (category?: string) => unwrap<any[]>(apiClient.get('/v1/helpdesk/faqs', { params: { category } })),
};

// ---- Reports ----
export const reportsApi = {
  hrDashboard: () => unwrap<any>(apiClient.get('/v1/reports/hr-dashboard')),
  attendance: (date?: string) =>
    unwrap<any>(apiClient.get('/v1/reports/attendance', { params: { date } })),
  exportEmployees: (format: 'csv' | 'excel' = 'csv') =>
    apiClient.get('/v1/reports/employees/export', {
      params: { format },
      responseType: 'blob',
    }),
};
