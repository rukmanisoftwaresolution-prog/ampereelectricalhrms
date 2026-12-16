import { apiClient } from './client';
import type {
  ApiResponse,
  Department,
  Designation,
  Employee,
  EmployeeRequest,
  EmployeeStatus,
  EmployeeStatusHistory,
  Location,
  LoginCredentials,
  PageResponse,
  SubLocation,
  UserRoleName,
} from '@/types';

export interface EmployeeSearchParams {
  search?: string;
  departmentId?: number;
  designationId?: number;
  status?: EmployeeStatus;
  page?: number;
  size?: number;
}

export const employeeApi = {
  search: async (params: EmployeeSearchParams) => {
    const res = await apiClient.get<ApiResponse<PageResponse<Employee>>>('/v1/employees', {
      params,
    });
    return res.data.data;
  },

  me: async () => {
    const res = await apiClient.get<ApiResponse<{ id: number; employeeCode: string; fullName: string } | null>>(
      '/v1/employees/me'
    );
    return res.data.data;
  },

  get: async (id: number) => {
    const res = await apiClient.get<ApiResponse<Employee>>(`/v1/employees/${id}`);
    return res.data.data;
  },

  create: async (payload: EmployeeRequest) => {
    const res = await apiClient.post<ApiResponse<Employee>>('/v1/employees', payload);
    return res.data.data;
  },

  update: async (id: number, payload: EmployeeRequest) => {
    const res = await apiClient.put<ApiResponse<Employee>>(`/v1/employees/${id}`, payload);
    return res.data.data;
  },

  updateStatus: async (id: number, status: EmployeeStatus, note: string) => {
    const res = await apiClient.patch<ApiResponse<Employee>>(
      `/v1/employees/${id}/status`,
      { note },
      { params: { status } }
    );
    return res.data.data;
  },

  statusHistory: async (id: number) => {
    const res = await apiClient.get<ApiResponse<EmployeeStatusHistory[]>>(
      `/v1/employees/${id}/status-history`
    );
    return res.data.data;
  },

  createLogin: async (id: number) => {
    const res = await apiClient.post<ApiResponse<LoginCredentials>>(`/v1/employees/${id}/login`);
    return res.data.data;
  },

  resetPassword: async (id: number) => {
    const res = await apiClient.post<ApiResponse<LoginCredentials>>(
      `/v1/employees/${id}/login/reset-password`
    );
    return res.data.data;
  },

  changeRole: async (id: number, role: UserRoleName) => {
    await apiClient.put(`/v1/employees/${id}/login/role`, { role });
  },
};

export const departmentApi = {
  list: async (orgId: number) => {
    const res = await apiClient.get<ApiResponse<Department[]>>('/v1/departments', {
      params: { orgId },
    });
    return res.data.data;
  },
  create: async (payload: { orgId: number; code: string; name: string }) => {
    const res = await apiClient.post<ApiResponse<Department>>('/v1/departments', payload);
    return res.data.data;
  },
  update: async (
    id: number,
    payload: {
      orgId: number; code: string; name: string;
      parentDepartmentId?: number; headEmployeeId?: number;
    },
  ) => {
    const res = await apiClient.put<ApiResponse<Department>>(`/v1/departments/${id}`, payload);
    return res.data.data;
  },
  deactivate: async (id: number) => {
    await apiClient.delete(`/v1/departments/${id}`);
  },
};

export const designationApi = {
  list: async (orgId: number) => {
    const res = await apiClient.get<ApiResponse<Designation[]>>('/v1/designations', {
      params: { orgId },
    });
    return res.data.data;
  },
  create: async (payload: { orgId: number; code: string; name: string; gradeLevel?: number }) => {
    const res = await apiClient.post<ApiResponse<Designation>>('/v1/designations', payload);
    return res.data.data;
  },
  update: async (
    id: number,
    payload: { orgId: number; code: string; name: string; gradeLevel?: number },
  ) => {
    const res = await apiClient.put<ApiResponse<Designation>>(`/v1/designations/${id}`, payload);
    return res.data.data;
  },
  deactivate: async (id: number) => {
    await apiClient.delete(`/v1/designations/${id}`);
  },
};

export interface SubLocationPayload {
  name: string;
  latitude?: number;
  longitude?: number;
}

export const locationApi = {
  list: async (orgId: number) => {
    const res = await apiClient.get<ApiResponse<Location[]>>('/v1/locations', {
      params: { orgId },
    });
    return res.data.data;
  },
  create: async (payload: { orgId: number; name: string }) => {
    const res = await apiClient.post<ApiResponse<Location>>('/v1/locations', payload);
    return res.data.data;
  },
  deactivate: async (id: number) => {
    await apiClient.delete(`/v1/locations/${id}`);
  },
  reactivate: async (id: number) => {
    await apiClient.post(`/v1/locations/${id}/reactivate`);
  },
  addSubLocation: async (locationId: number, payload: SubLocationPayload) => {
    const res = await apiClient.post<ApiResponse<SubLocation>>(
      `/v1/locations/${locationId}/sub-locations`,
      payload
    );
    return res.data.data;
  },
  updateSubLocation: async (subLocationId: number, payload: SubLocationPayload) => {
    const res = await apiClient.put<ApiResponse<SubLocation>>(
      `/v1/locations/sub-locations/${subLocationId}`,
      payload
    );
    return res.data.data;
  },
  deactivateSubLocation: async (subLocationId: number) => {
    await apiClient.delete(`/v1/locations/sub-locations/${subLocationId}`);
  },
};
