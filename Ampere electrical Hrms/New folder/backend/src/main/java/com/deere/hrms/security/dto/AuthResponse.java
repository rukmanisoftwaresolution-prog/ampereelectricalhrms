package com.deere.hrms.security.dto;

import java.util.Set;

public record AuthResponse(
        String accessToken,
        String refreshToken,
        String tokenType,
        long expiresIn,
        UserSummary user
) {
    public record UserSummary(
            Long id,
            String employeeCode,
            String email,
            String fullName,
            Set<String> roles,
            Set<String> permissions,
            boolean mfaEnabled,
            boolean mustChangePassword
    ) {}
}
