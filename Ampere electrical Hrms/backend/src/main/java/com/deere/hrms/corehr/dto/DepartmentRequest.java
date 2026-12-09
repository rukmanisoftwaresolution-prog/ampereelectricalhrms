package com.deere.hrms.corehr.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

public record DepartmentRequest(
        @NotNull(message = "Organization is required") Long orgId,
        @NotBlank(message = "Code is required") String code,
        @NotBlank(message = "Name is required") String name,
        Long parentDepartmentId,
        Long headEmployeeId
) {}
