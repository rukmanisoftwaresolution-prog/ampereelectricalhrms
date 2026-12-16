package com.deere.hrms.corehr.dto;

import com.deere.hrms.corehr.entity.EmployeeStatus;

import java.time.Instant;

public record EmployeeStatusHistoryResponse(
        Long id,
        EmployeeStatus previousStatus,
        EmployeeStatus newStatus,
        String note,
        Instant createdAt,
        String createdBy
) {}
