package com.deere.hrms.corehr.dto;

import com.deere.hrms.corehr.entity.EmploymentType;
import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.Digits;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Past;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;

import java.math.BigDecimal;
import java.time.LocalDate;

public record EmployeeRequest(
        @NotNull(message = "Organization is required") Long orgId,
        @NotBlank(message = "First name is required") String firstName,
        @NotBlank(message = "Last name is required") String lastName,
        @NotBlank(message = "Email is required") @Email(message = "Email must be valid") String email,
        String phoneNumber,
        @Past(message = "Date of birth must be in the past") LocalDate dateOfBirth,
        String gender,
        Long departmentId,
        Long designationId,
        Long reportingManagerId,
        @NotNull(message = "Date of joining is required") LocalDate dateOfJoining,
        EmploymentType employmentType,
        Long locationId,
        Long subLocationId,
        @NotBlank(message = "ESIC is required") @Size(max = 255) String esic,
        @NotBlank(message = "UAN is required") @Size(max = 255) String uan,
        @NotBlank(message = "Category is required")
        @Pattern(regexp = "Unskilled|Semi-skilled|Skilled|Highly skilled", message = "Invalid category")
        String category,
        @Pattern(regexp = "\\d{12}", message = "Aadhaar must be 12 digits") String aadhaar,
        @DecimalMin(value = "0", message = "Annual salary cannot be negative")
        @Digits(integer = 12, fraction = 2, message = "Annual salary must have at most 12 digits and 2 decimals")
        BigDecimal annualSalary,
        @Size(max = 150) String fatherName,
        @Pattern(regexp = "\\d{6,30}", message = "Bank account number must be 6 to 30 digits") String bankAccountNo,
        @Pattern(regexp = "[A-Za-z]{4}0[A-Za-z0-9]{6}", message = "IFSC must look like SBIN0001234") String ifscCode,
        @Size(max = 100) String bankName,
        @DecimalMin(value = "0", message = "Daily wage cannot be negative")
        @Digits(integer = 8, fraction = 2, message = "Daily wage must have at most 8 digits and 2 decimals")
        BigDecimal dailyWage,
        @DecimalMin(value = "0", message = "Fixed take-home cannot be negative")
        @Digits(integer = 10, fraction = 2, message = "Fixed take-home must have at most 10 digits and 2 decimals")
        BigDecimal fixedTakeHome
) {}
