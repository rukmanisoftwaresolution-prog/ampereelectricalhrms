package com.deere.hrms.corehr.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

public record LocationRequest(
        @NotNull(message = "Organization is required") Long orgId,
        @NotBlank(message = "Name is required") @Size(max = 150, message = "Name must be at most 150 characters")
        String name
) {}
