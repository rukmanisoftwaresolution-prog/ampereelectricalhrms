import { apiClient } from './client';
import type { ApiResponse } from '@/types';

export type AssetStatus = 'AVAILABLE' | 'ASSIGNED' | 'IN_REPAIR' | 'LOST' | 'RETIRED';
export type AssetCondition = 'NEW' | 'GOOD' | 'FAIR' | 'DAMAGED';

export interface Asset {
  id: number;
  assetTag: string;
  category: string;
  name: string;
  brand?: string | null;
  model?: string | null;
  serialNumber?: string | null;
  purchaseDate?: string | null;
  purchaseCost?: number | null;
  warrantyUntil?: string | null;
  warrantyExpired: boolean;
  locationId?: number | null;
  locationName?: string | null;
  condition?: AssetCondition | null;
  status: AssetStatus;
  assignedEmployeeId?: number | null;
  assignedEmployeeCode?: string | null;
  assignedEmployeeName?: string | null;
  assignedOn?: string | null;
  expectedReturnOn?: string | null;
  overdue: boolean;
  notes?: string | null;
}

export interface AssetRequest {
  assetTag?: string;
  category: string;
  name: string;
  brand?: string;
  model?: string;
  serialNumber?: string;
  purchaseDate?: string;
  purchaseCost?: number;
  warrantyUntil?: string;
  locationId?: number;
  condition?: AssetCondition;
  notes?: string;
}

export interface AssetEvent {
  id: number;
  assetId: number;
  assetTag?: string | null;
  assetName?: string | null;
  type: string;
  employeeId?: number | null;
  employeeCode?: string | null;
  employeeName?: string | null;
  eventDate: string;
  condition?: string | null;
  expectedReturnOn?: string | null;
  notes?: string | null;
  performedBy?: string | null;
  recordedAt?: string | null;
}

export interface AssetSummary {
  total: number;
  available: number;
  assigned: number;
  inRepair: number;
  lost: number;
  retired: number;
  overdue: number;
  warrantyExpiringSoon: number;
  lowStockItems: number;
}

export interface InventoryItem {
  id: number;
  itemCode: string;
  name: string;
  category?: string | null;
  unit: string;
  quantityOnHand: number;
  reorderLevel?: number | null;
  lowStock: boolean;
  locationId?: number | null;
  locationName?: string | null;
  active: boolean;
  notes?: string | null;
}

export interface InventoryItemRequest {
  itemCode?: string;
  name: string;
  category?: string;
  unit: string;
  reorderLevel?: number;
  locationId?: number;
  active?: boolean;
  notes?: string;
}

export interface InventoryTransaction {
  id: number;
  itemId: number;
  itemCode?: string | null;
  itemName?: string | null;
  unit?: string | null;
  type: string;
  quantityChange: number;
  balanceAfter: number;
  employeeId?: number | null;
  employeeCode?: string | null;
  employeeName?: string | null;
  reference?: string | null;
  notes?: string | null;
  performedBy?: string | null;
  recordedAt?: string | null;
}

const data = async <T>(p: Promise<{ data: ApiResponse<T> }>) => (await p).data.data;

export const assetApi = {
  list: (params: { search?: string; status?: string; category?: string }) =>
    data<Asset[]>(apiClient.get('/v1/assets', { params })),
  summary: () => data<AssetSummary>(apiClient.get('/v1/assets/summary')),
  mine: () => data<Asset[]>(apiClient.get('/v1/assets/mine')),
  create: (body: AssetRequest) => data<Asset>(apiClient.post('/v1/assets', body)),
  update: (id: number, body: AssetRequest) => data<Asset>(apiClient.put(`/v1/assets/${id}`, body)),
  history: (id: number) => data<AssetEvent[]>(apiClient.get(`/v1/assets/${id}/history`)),
  assign: (id: number, body: { employeeId: number; expectedReturnOn?: string; notes?: string }) =>
    data<Asset>(apiClient.post(`/v1/assets/${id}/assign`, body)),
  returnAsset: (id: number, body: { condition: string; notes?: string }) =>
    data<Asset>(apiClient.post(`/v1/assets/${id}/return`, body)),
  changeStatus: (id: number, body: { status: string; notes?: string }) =>
    data<Asset>(apiClient.post(`/v1/assets/${id}/status`, body)),
  employeeHistory: (employeeId: number) =>
    data<AssetEvent[]>(apiClient.get(`/v1/assets/employee/${employeeId}/history`)),
  heldBy: (employeeId: number) => data<Asset[]>(apiClient.get(`/v1/assets/employee/${employeeId}`)),
};

export const inventoryApi = {
  list: (params: { search?: string; category?: string; lowOnly?: boolean; includeInactive?: boolean }) =>
    data<InventoryItem[]>(apiClient.get('/v1/inventory/items', { params })),
  create: (body: InventoryItemRequest) => data<InventoryItem>(apiClient.post('/v1/inventory/items', body)),
  update: (id: number, body: InventoryItemRequest) =>
    data<InventoryItem>(apiClient.put(`/v1/inventory/items/${id}`, body)),
  stockIn: (id: number, body: { quantity: number; reference?: string; notes?: string }) =>
    data<InventoryItem>(apiClient.post(`/v1/inventory/items/${id}/stock-in`, body)),
  issue: (id: number, body: { quantity: number; employeeId: number; notes?: string }) =>
    data<InventoryItem>(apiClient.post(`/v1/inventory/items/${id}/issue`, body)),
  returnStock: (id: number, body: { quantity: number; employeeId: number; notes?: string }) =>
    data<InventoryItem>(apiClient.post(`/v1/inventory/items/${id}/return`, body)),
  adjust: (id: number, body: { newQuantity: number; notes: string }) =>
    data<InventoryItem>(apiClient.post(`/v1/inventory/items/${id}/adjust`, body)),
  history: (id: number) => data<InventoryTransaction[]>(apiClient.get(`/v1/inventory/items/${id}/history`)),
  employeeHistory: (employeeId: number) =>
    data<InventoryTransaction[]>(apiClient.get(`/v1/inventory/employee/${employeeId}/history`)),
};
