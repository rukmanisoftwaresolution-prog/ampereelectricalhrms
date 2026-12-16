package com.deere.hrms.corehr.dto;

public record DepartmentResponse(
        Long id,
        Long orgId,
        String code,
        String name,
        Long parentDepartmentId,
        Long headEmployeeId,
        boolean active
) {}
