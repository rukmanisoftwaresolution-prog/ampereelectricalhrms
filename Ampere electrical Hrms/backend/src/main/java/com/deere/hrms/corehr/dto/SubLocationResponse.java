package com.deere.hrms.corehr.dto;

public record SubLocationResponse(
        Long id,
        Long locationId,
        String name,
        boolean active,
        Double latitude,
        Double longitude
) {}
