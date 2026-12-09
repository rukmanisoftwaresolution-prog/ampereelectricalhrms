package com.deere.hrms.corehr.dto;

import com.deere.hrms.corehr.entity.EmployeeStatus;
import com.deere.hrms.corehr.entity.EmploymentType;

import java.math.BigDecimal;
import java.time.LocalDate;

public record EmployeeResponse(
        Long id,
        String employeeCode,
        Long orgId,
        String firstName,
        String lastName,
        String fullName,
        String email,
        String phoneNumber,
        LocalDate dateOfBirth,
        String gender,
        Long departmentId,
        String departmentName,
        Long designationId,
        String designationName,
        Long reportingManagerId,
        String reportingManagerName,
        LocalDate dateOfJoining,
        EmploymentType employmentType,
        EmployeeStatus status,
        String photoUrl,
        String workLocation,
        String esic,
        String uan,
        String category,
        Long locationId,
        String locationName,
        Long subLocationId,
        String subLocationName,
        String aadhaar,
        BigDecimal annualSalary,
        String fatherName,
        String bankAccountNo,
        String ifscCode,
        String bankName,
        BigDecimal dailyWage,
        BigDecimal fixedTakeHome,
        boolean hasLogin,
        /** Role of the linked login (EMPLOYEE, ADMIN or SUPER_ADMIN); null when there is no login. */
        String role,
        /** Set only in the response to creating an employee; never stored or returned again. */
        String temporaryPassword
) {}
