package com.deere.hrms.attendance.dto;

import jakarta.validation.constraints.NotBlank;

public class AttendanceDtos {

    /** Identity of the logged-in user's employee record, shown on the attendance page. */
    public record MyEmployee(Long id, String employeeCode, String fullName, WorkSite workSite) {}

    /** The place an employee must be at to punch, taken from their assigned sub location. */
    public record WorkSite(String name, double latitude, double longitude, int radiusMeters) {}

    public record PunchInRequest(
            Long employeeId,
            Long shiftId,
            Double latitude,
            Double longitude,
            String selfieUrl,
            String deviceId,
            String source,
            Boolean faceVerified,
            Boolean biometricVerified
    ) {}

    /** Work report is mandatory to punch out. */
    public record PunchOutRequest(
            Long employeeId,
            Double latitude,
            Double longitude,
            String selfieUrl,
            Boolean faceVerified,
            Boolean biometricVerified,
            @NotBlank(message = "Tasks completed is required") String tasksCompleted,
            @NotBlank(message = "Work summary is required") String workSummary,
            String issuesFaced
    ) {}

    public record ShiftRequest(
            @NotBlank String name,
            String startTime,
            String endTime,
            Integer standardMinutes
    ) {}

    public record GeoFenceRequest(
            @NotBlank String name,
            Double latitude,
            Double longitude,
            Integer radiusMeters
    ) {}

    public record DeviceBindingRequest(
            Long employeeId,
            @NotBlank String deviceId,
            String deviceName
    ) {}

    public record AttendanceSummary(
            long presentDays,
            long absentDays,
            long leaveDays,
            long halfDays,
            int totalWorkedMinutes,
            int totalOvertimeMinutes,
            long missingPunchOutDays
    ) {}
}
