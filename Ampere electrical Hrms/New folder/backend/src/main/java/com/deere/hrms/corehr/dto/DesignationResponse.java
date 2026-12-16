package com.deere.hrms.corehr.dto;

public record DesignationResponse(
        Long id,
        Long orgId,
        String code,
        String name,
        Integer gradeLevel,
        boolean active
) {}
