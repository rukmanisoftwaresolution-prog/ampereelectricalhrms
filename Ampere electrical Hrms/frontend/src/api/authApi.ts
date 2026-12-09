import { apiClient } from './client';
import type { ApiResponse, AuthResponse, UserSummary } from '@/types';

export const authApi = {
  login: async (identifier: string, password: string, mfaCode?: string) => {
    const res = await apiClient.post<ApiResponse<AuthResponse>>('/v1/auth/login', {
      identifier,
      password,
      mfaCode,
    });
    return res.data.data;
  },

  me: async () => {
    const res = await apiClient.get<ApiResponse<UserSummary>>('/v1/auth/me');
    return res.data.data;
  },

  logout: async (refreshToken: string) => {
    await apiClient.post('/v1/auth/logout', { refreshToken });
  },

  changePassword: async (currentPassword: string, newPassword: string) => {
    await apiClient.post('/v1/auth/change-password', { currentPassword, newPassword });
  },
};
