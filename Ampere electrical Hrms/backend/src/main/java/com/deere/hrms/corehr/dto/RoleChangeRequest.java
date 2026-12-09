package com.deere.hrms.corehr.dto;

import com.deere.hrms.security.entity.UserRole;
import jakarta.validation.constraints.NotNull;

public record RoleChangeRequest(@NotNull(message = "Role is required") UserRole role) {}
