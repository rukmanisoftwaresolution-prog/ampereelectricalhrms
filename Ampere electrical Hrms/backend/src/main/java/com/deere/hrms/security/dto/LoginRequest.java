package com.deere.hrms.security.dto;

import jakarta.validation.constraints.NotBlank;

/**
 * Unified login request. The identifier can be an Employee ID, email, or mobile number.
 */
public record LoginRequest(
        @NotBlank(message = "Identifier is required") String identifier,
        @NotBlank(message = "Password is required") String password,
        String mfaCode
) {}
