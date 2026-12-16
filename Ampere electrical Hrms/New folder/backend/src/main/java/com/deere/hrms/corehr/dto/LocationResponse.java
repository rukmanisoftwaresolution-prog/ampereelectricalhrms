package com.deere.hrms.corehr.dto;

import java.util.List;

public record LocationResponse(
        Long id,
        Long orgId,
        String name,
        boolean active,
        List<SubLocationResponse> subLocations
) {}
