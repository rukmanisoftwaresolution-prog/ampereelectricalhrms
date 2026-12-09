package com.deere.hrms.attendance.controller;

import com.deere.hrms.attendance.dto.AttendanceDtos.*;
import com.deere.hrms.attendance.entity.*;
import com.deere.hrms.attendance.service.AttendanceService;
import com.deere.hrms.common.response.ApiResponse;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.List;

@Tag(name = "Attendance & Time", description = "Punch in/out, shifts, geo-fences, devices, timesheets")
@RestController
@RequestMapping("/v1/attendance")
@RequiredArgsConstructor
public class AttendanceController {

    private final AttendanceService service;

    @Operation(summary = "The logged-in user's employee profile (null when none is linked)")
    @PreAuthorize("hasAuthority('ATTENDANCE_READ')")
    @GetMapping("/me")
    public ResponseEntity<ApiResponse<MyEmployee>> me(@AuthenticationPrincipal String email) {
        return ResponseEntity.ok(ApiResponse.ok(service.currentEmployee(email).orElse(null), "Current employee"));
    }

    @Operation(summary = "Punch in (GPS/selfie/device captured)")
    @PreAuthorize("hasAuthority('ATTENDANCE_WRITE')")
    @PostMapping("/punch-in")
    public ResponseEntity<ApiResponse<Attendance>> punchIn(@AuthenticationPrincipal String email,
            @Valid @RequestBody PunchInRequest req) {
        return ResponseEntity.ok(ApiResponse.ok(service.punchIn(email, req), "Punched in"));
    }

    @Operation(summary = "Punch out (mandatory work report)")
    @PreAuthorize("hasAuthority('ATTENDANCE_WRITE')")
    @PostMapping("/punch-out")
    public ResponseEntity<ApiResponse<Attendance>> punchOut(@AuthenticationPrincipal String email,
            @Valid @RequestBody PunchOutRequest req) {
        return ResponseEntity.ok(ApiResponse.ok(service.punchOut(email, req), "Punched out"));
    }

    @PreAuthorize("hasAuthority('ATTENDANCE_READ')")
    @GetMapping("/history")
    public ResponseEntity<ApiResponse<List<Attendance>>> history(@AuthenticationPrincipal String email,
            @RequestParam(required = false) Long employeeId,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate from,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate to) {
        return ResponseEntity.ok(ApiResponse.ok(service.history(email, employeeId, from, to), "Attendance history"));
    }

    @PreAuthorize("hasAuthority('ATTENDANCE_READ')")
    @GetMapping("/summary")
    public ResponseEntity<ApiResponse<AttendanceSummary>> summary(@AuthenticationPrincipal String email,
            @RequestParam(required = false) Long employeeId,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate from,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate to) {
        return ResponseEntity.ok(ApiResponse.ok(service.summary(email, employeeId, from, to), "Summary"));
    }

    // Shifts
    @PreAuthorize("hasAuthority('ATTENDANCE_APPROVE')")
    @PostMapping("/shifts")
    public ResponseEntity<ApiResponse<Shift>> createShift(@Valid @RequestBody ShiftRequest req) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.created(service.createShift(req), "Shift created"));
    }

    @PreAuthorize("hasAuthority('ATTENDANCE_READ')")
    @GetMapping("/shifts")
    public ResponseEntity<ApiResponse<List<Shift>>> shifts() {
        return ResponseEntity.ok(ApiResponse.ok(service.listShifts(), "Shifts"));
    }

    // Geo-fences
    @PreAuthorize("hasAuthority('ATTENDANCE_APPROVE')")
    @PostMapping("/geofences")
    public ResponseEntity<ApiResponse<GeoFence>> createGeoFence(@Valid @RequestBody GeoFenceRequest req) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.created(service.createGeoFence(req), "Geo-fence created"));
    }

    @PreAuthorize("hasAuthority('ATTENDANCE_READ')")
    @GetMapping("/geofences")
    public ResponseEntity<ApiResponse<List<GeoFence>>> geofences() {
        return ResponseEntity.ok(ApiResponse.ok(service.listGeoFences(), "Geo-fences"));
    }

    // Device binding
    @PreAuthorize("hasAuthority('ATTENDANCE_WRITE')")
    @PostMapping("/devices")
    public ResponseEntity<ApiResponse<DeviceBinding>> bindDevice(@AuthenticationPrincipal String email,
            @Valid @RequestBody DeviceBindingRequest req) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.created(service.bindDevice(email, req), "Device bound"));
    }

    @PreAuthorize("hasAuthority('ATTENDANCE_READ')")
    @GetMapping("/employees/{employeeId}/devices")
    public ResponseEntity<ApiResponse<List<DeviceBinding>>> devices(@PathVariable Long employeeId) {
        return ResponseEntity.ok(ApiResponse.ok(service.devices(employeeId), "Devices"));
    }

    // Timesheets
    @PreAuthorize("hasAuthority('ATTENDANCE_WRITE')")
    @PostMapping("/timesheets/generate")
    public ResponseEntity<ApiResponse<Timesheet>> generate(@AuthenticationPrincipal String email,
            @RequestParam(required = false) Long employeeId,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate weekStart) {
        return ResponseEntity.ok(ApiResponse.ok(service.generateWeeklyTimesheet(email, employeeId, weekStart), "Timesheet"));
    }

    @PreAuthorize("hasAuthority('ATTENDANCE_APPROVE')")
    @PatchMapping("/timesheets/{id}/status")
    public ResponseEntity<ApiResponse<Timesheet>> tsStatus(@PathVariable Long id,
            @RequestParam String status, @RequestParam(required = false) Long approverUserId) {
        return ResponseEntity.ok(ApiResponse.ok(service.updateTimesheetStatus(id, status, approverUserId), "Updated"));
    }

    @PreAuthorize("hasAuthority('ATTENDANCE_READ')")
    @GetMapping("/timesheets")
    public ResponseEntity<ApiResponse<List<Timesheet>>> timesheets(@AuthenticationPrincipal String email,
            @RequestParam(required = false) Long employeeId) {
        return ResponseEntity.ok(ApiResponse.ok(service.timesheets(email, employeeId), "Timesheets"));
    }
}
