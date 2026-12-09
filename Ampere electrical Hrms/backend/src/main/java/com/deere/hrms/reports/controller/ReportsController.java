package com.deere.hrms.reports.controller;

import com.deere.hrms.common.response.ApiResponse;
import com.deere.hrms.reports.service.ReportsService;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.Map;

@Tag(name = "Reporting & Analytics", description = "Dashboards and Excel/CSV exports")
@RestController
@RequestMapping("/v1/reports")
@RequiredArgsConstructor
public class ReportsController {

    private final ReportsService service;

    @PreAuthorize("hasAuthority('REPORT_READ')")
    @GetMapping("/hr-dashboard")
    public ResponseEntity<ApiResponse<Map<String, Object>>> hrDashboard() {
        return ResponseEntity.ok(ApiResponse.ok(service.hrDashboard(), "HR dashboard"));
    }

    @PreAuthorize("hasAuthority('REPORT_READ')")
    @GetMapping("/attendance")
    public ResponseEntity<ApiResponse<Map<String, Object>>> attendance(
            @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate date) {
        return ResponseEntity.ok(ApiResponse.ok(
                service.attendanceReport(date == null ? LocalDate.now() : date), "Attendance report"));
    }

    @PreAuthorize("hasAuthority('REPORT_READ')")
    @GetMapping("/payroll-dashboard")
    public ResponseEntity<ApiResponse<Map<String, Object>>> payrollDashboard() {
        return ResponseEntity.ok(ApiResponse.ok(service.payrollDashboard(), "Payroll dashboard"));
    }

    @PreAuthorize("hasAuthority('REPORT_READ')")
    @GetMapping(value = "/employees/export", produces = "text/csv")
    public ResponseEntity<byte[]> exportEmployeesCsv(
            @RequestParam(defaultValue = "csv") String format) {
        return fileResponse(service.employeesCsv(), "employees", format);
    }

    @PreAuthorize("hasAuthority('REPORT_READ')")
    @GetMapping(value = "/attendance/export", produces = "text/csv")
    public ResponseEntity<byte[]> exportAttendanceCsv(
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate date,
            @RequestParam(defaultValue = "csv") String format) {
        return fileResponse(service.attendanceCsv(date), "attendance-" + date, format);
    }

    /** Serves CSV directly; the "excel" format returns the same data with an Excel MIME type. */
    private ResponseEntity<byte[]> fileResponse(String content, String baseName, String format) {
        boolean excel = "excel".equalsIgnoreCase(format) || "xls".equalsIgnoreCase(format);
        String ext = excel ? "xls" : "csv";
        MediaType type = excel ? MediaType.parseMediaType("application/vnd.ms-excel")
                : MediaType.parseMediaType("text/csv");
        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_DISPOSITION, "attachment; filename=\"" + baseName + "." + ext + "\"")
                .contentType(type)
                .body(content.getBytes());
    }
}
