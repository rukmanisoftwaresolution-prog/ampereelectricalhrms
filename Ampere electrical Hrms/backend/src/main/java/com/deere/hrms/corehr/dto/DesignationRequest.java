package com.deere.hrms.corehr.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

public record DesignationRequest(
        @NotNull(message = "Organization is required") Long orgId,
        @NotBlank(message = "Code is required") String code,
        @NotBlank(message = "Name is required") String name,
        Integer gradeLevel
) {}
