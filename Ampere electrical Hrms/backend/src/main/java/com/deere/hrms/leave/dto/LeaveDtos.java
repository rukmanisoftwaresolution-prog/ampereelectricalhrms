package com.deere.hrms.leave.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

import java.time.LocalDate;

public class LeaveDtos {

    public record LeaveTypeRequest(
            @NotBlank String code,
            @NotBlank String name,
            @NotNull Integer maxPerYear,
            Boolean paid
    ) {}

    public record LeaveRequestBody(
            Long employeeId,
            @NotNull Long leaveTypeId,
            @NotNull LocalDate startDate,
            @NotNull LocalDate endDate,
            String reason
    ) {}

    public record HolidayRequest(
            @NotBlank String name,
            @NotNull LocalDate holidayDate,
            Boolean optional
    ) {}

    public record LeaveDecision(
            @NotBlank String decision,   // APPROVED or REJECTED
            String remarks
    ) {}

    /** A pending request that the logged-in approver is allowed to decide. */
    public record PendingLeave(
            Long id,
            Long employeeId,
            String employeeCode,
            String employeeName,
            Long leaveTypeId,
            String leaveTypeName,
            LocalDate startDate,
            LocalDate endDate,
            int totalDays,
            String reason
    ) {}
}
