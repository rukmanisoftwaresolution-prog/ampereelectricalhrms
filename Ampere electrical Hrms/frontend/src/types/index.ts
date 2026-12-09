export interface UserSummary {
  id: number;
  employeeCode: string | null;
  email: string;
  fullName: string | null;
  roles: string[];
  permissions: string[];
  mfaEnabled: boolean;
  mustChangePassword?: boolean;
}

/** Credentials HR hands to an employee; the temporary password is shown only once. */
export interface LoginCredentials {
  loginId: string;
  email: string;
  temporaryPassword: string;
}

export interface AuthResponse {
  accessToken: string;
  refreshToken: string;
  tokenType: string;
  expiresIn: number;
  user: UserSummary;
}

export interface ApiResponse<T> {
  success: boolean;
  statusCode: number;
  message: string;
  data: T;
  errors?: { field: string; message: string }[];
  timestamp: string;
  path?: string;
}

export interface PageResponse<T> {
  content: T[];
  pageNumber: number;
  pageSize: number;
  totalElements: number;
  totalPages: number;
  first: boolean;
  last: boolean;
}

export type EmployeeStatus =
  | 'ACTIVE'
  | 'INACTIVE'
  | 'ON_LEAVE'
  | 'SUSPENDED'
  | 'RESIGNED'
  | 'TERMINATED'
  | 'RETIRED';

export type EmploymentType = 'PERMANENT' | 'CONTRACT' | 'TEMPORARY' | 'INTERNSHIP';
export type EmployeeCategory = 'Unskilled' | 'Semi-skilled' | 'Skilled' | 'Highly skilled';

export interface EmployeeStatusHistory {
  id: number;
  previousStatus: EmployeeStatus;
  newStatus: EmployeeStatus;
  note: string;
  createdAt?: string | null;
  createdBy?: string | null;
}

export interface Employee {
  id: number;
  employeeCode: string;
  orgId: number;
  firstName: string;
  lastName: string;
  fullName: string;
  email: string;
  phoneNumber: string | null;
  dateOfBirth: string | null;
  gender: string | null;
  departmentId: number | null;
  departmentName: string | null;
  designationId: number | null;
  designationName: string | null;
  reportingManagerId: number | null;
  reportingManagerName: string | null;
  dateOfJoining: string;
  employmentType: EmploymentType | null;
  status: EmployeeStatus;
  photoUrl: string | null;
  workLocation: string | null;
  esic?: string | null;
  uan?: string | null;
  category?: EmployeeCategory | null;
  locationId?: number | null;
  locationName?: string | null;
  subLocationId?: number | null;
  subLocationName?: string | null;
  aadhaar?: string | null;
  annualSalary?: number | null;
  fatherName?: string | null;
  bankAccountNo?: string | null;
  ifscCode?: string | null;
  bankName?: string | null;
  dailyWage?: number | null;
  fixedTakeHome?: number | null;
  hasLogin?: boolean;
  /** Role of the linked login; null when the employee has no login yet. */
  role?: UserRoleName | null;
  /** Present only on the response to creating an employee. */
  temporaryPassword?: string | null;
}

export type UserRoleName = 'EMPLOYEE' | 'ADMIN' | 'SUPER_ADMIN';

export const userRoleLabels: Record<UserRoleName, string> = {
  EMPLOYEE: 'Employee',
  ADMIN: 'Admin (HR)',
  SUPER_ADMIN: 'Super Admin',
};

export interface EmployeeRequest {
  orgId: number;
  firstName: string;
  lastName: string;
  email: string;
  phoneNumber?: string;
  dateOfBirth?: string;
  gender?: string;
  departmentId?: number;
  designationId?: number;
  reportingManagerId?: number;
  dateOfJoining: string;
  employmentType?: EmploymentType;
  locationId?: number;
  subLocationId?: number;
  esic: string;
  uan: string;
  category: EmployeeCategory;
  aadhaar?: string;
  annualSalary?: number;
  fatherName?: string;
  bankAccountNo?: string;
  ifscCode?: string;
  bankName?: string;
  dailyWage?: number;
  fixedTakeHome?: number;
}

export interface Department {
  id: number;
  orgId: number;
  code: string;
  name: string;
  parentDepartmentId: number | null;
  headEmployeeId: number | null;
  active: boolean;
}

export interface Designation {
  id: number;
  orgId: number;
  code: string;
  name: string;
  gradeLevel: number | null;
  active: boolean;
}

export interface SubLocation {
  id: number;
  locationId: number;
  name: string;
  active: boolean;
  latitude: number | null;
  longitude: number | null;
}

export interface Location {
  id: number;
  orgId: number;
  name: string;
  active: boolean;
  subLocations: SubLocation[];
}
