package com.deere.hrms.payroll.dto;

import jakarta.validation.constraints.NotNull;

import java.math.BigDecimal;
import java.time.LocalDate;

public class PayrollDtos {

    public record SalaryStructureRequest(
            @NotNull Long employeeId,
            @NotNull BigDecimal basic,
            BigDecimal hra,
            BigDecimal otherAllowances,
            LocalDate effectiveFrom
    ) {}

    public record PayrollRunRequest(
            @NotNull Integer month,
            @NotNull Integer year
    ) {}

    public record FnfRequest(
            @NotNull Long employeeId,
            @NotNull LocalDate lastWorkingDay,
            BigDecimal leaveEncashment,
            BigDecimal gratuity,
            BigDecimal deductions
    ) {}
}
