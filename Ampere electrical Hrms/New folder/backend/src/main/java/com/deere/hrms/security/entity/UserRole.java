package com.deere.hrms.security.entity;

import java.util.List;
import java.util.Set;

/**
 * The role of a login, stored in the users.role column. Each login has exactly one role, and the
 * role fixes its permissions. To change what a role may do, change its list below.
 */
public enum UserRole {

    /** Everyone else: drivers, engineers, contractor labour, store-in-charge and so on. */
    EMPLOYEE(Set.of(
            "EMPLOYEE_READ", "ATTENDANCE_READ", "ATTENDANCE_WRITE", "LEAVE_READ", "LEAVE_WRITE",
            "CLAIM_READ", "CLAIM_WRITE", "PAYROLL_READ", "PERFORMANCE_READ", "HELPDESK_WRITE")),

    /** HR and admin level. */
    ADMIN(Set.of(
            "EMPLOYEE_READ", "EMPLOYEE_WRITE", "DEPARTMENT_READ", "DEPARTMENT_WRITE",
            "DESIGNATION_READ", "DESIGNATION_WRITE", "ATTENDANCE_READ", "ATTENDANCE_WRITE",
            "ATTENDANCE_APPROVE", "LEAVE_READ", "LEAVE_WRITE", "LEAVE_APPROVE",
            "CLAIM_READ", "CLAIM_WRITE", "CLAIM_APPROVE",
            "RECRUITMENT_READ", "RECRUITMENT_WRITE", "ASSET_READ", "ASSET_WRITE",
            "PARTNER_READ", "PARTNER_WRITE", "COMPANY_WRITE",
            "PERFORMANCE_READ", "PERFORMANCE_WRITE",
            "REPORT_READ", "HELPDESK_READ", "HELPDESK_WRITE")),

    /** CEO level: everything, including changing roles. */
    SUPER_ADMIN(null);

    private static final Set<String> ALL_PERMISSIONS = Set.copyOf(List.of(
            "EMPLOYEE_READ", "EMPLOYEE_WRITE",
            "DEPARTMENT_READ", "DEPARTMENT_WRITE",
            "DESIGNATION_READ", "DESIGNATION_WRITE",
            "RECRUITMENT_READ", "RECRUITMENT_WRITE",
            "ASSET_READ", "ASSET_WRITE",
            "PARTNER_READ", "PARTNER_WRITE", "COMPANY_WRITE",
            "ATTENDANCE_READ", "ATTENDANCE_WRITE", "ATTENDANCE_APPROVE",
            "LEAVE_READ", "LEAVE_WRITE", "LEAVE_APPROVE",
            "PAYROLL_READ", "PAYROLL_PROCESS",
            "CLAIM_READ", "CLAIM_WRITE", "CLAIM_APPROVE",
            "PERFORMANCE_READ", "PERFORMANCE_WRITE",
            "HELPDESK_READ", "HELPDESK_WRITE",
            "REPORT_READ",
            "USER_MANAGE", "ROLE_MANAGE", "AUDIT_READ"));

    private final Set<String> permissions;

    UserRole(Set<String> permissions) {
        this.permissions = permissions;
    }

    public Set<String> permissions() {
        return permissions == null ? ALL_PERMISSIONS : permissions;
    }
}
