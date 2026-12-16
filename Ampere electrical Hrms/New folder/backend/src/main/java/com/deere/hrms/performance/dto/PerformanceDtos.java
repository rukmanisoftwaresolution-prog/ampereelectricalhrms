package com.deere.hrms.performance.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

public class PerformanceDtos {

    public record GoalRequest(
            Long employeeId,
            @NotBlank String title,
            String description,
            @NotBlank String goalType,   // KPI or OKR
            @NotBlank String period,
            String target
    ) {}

    public record GoalProgress(
            @NotNull Integer progressPct,
            String status,
            Integer rating
    ) {}

    public record ReviewRequest(
            @NotNull Long employeeId,
            @NotBlank String period,
            Integer rating,
            String strengths,
            String improvements
    ) {}
}
