import { apiClient } from './client';
import type { ApiResponse } from '@/types';

export type PartnerKind = 'clients' | 'vendors';

export interface Partner {
  id: number;
  kind: 'CLIENT' | 'VENDOR';
  code: string;
  name: string;
  contactPerson?: string | null;
  phone?: string | null;
  email?: string | null;
  addressLine?: string | null;
  city?: string | null;
  state?: string | null;
  pincode?: string | null;
  gstin?: string | null;
  pan?: string | null;
  ourVendorCode?: string | null;
  category?: string | null;
  bankName?: string | null;
  bankAccountNo?: string | null;
  ifscCode?: string | null;
  notes?: string | null;
  active: boolean;
}

export type PartnerRequest = Omit<Partner, 'id' | 'kind' | 'code' | 'active'>;

const data = async <T>(p: Promise<{ data: ApiResponse<T> }>) => (await p).data.data;

export const partnerApi = {
  list: (kind: PartnerKind) =>
    data<Partner[]>(apiClient.get(`/v1/partners/${kind}`, { params: { includeInactive: true } })),
  create: (kind: PartnerKind, body: PartnerRequest) => data<Partner>(apiClient.post(`/v1/partners/${kind}`, body)),
  update: (kind: PartnerKind, id: number, body: PartnerRequest) =>
    data<Partner>(apiClient.put(`/v1/partners/${kind}/${id}`, body)),
  deactivate: (kind: PartnerKind, id: number) => data<Partner>(apiClient.post(`/v1/partners/${kind}/${id}/deactivate`)),
  reactivate: (kind: PartnerKind, id: number) => data<Partner>(apiClient.post(`/v1/partners/${kind}/${id}/reactivate`)),
};
