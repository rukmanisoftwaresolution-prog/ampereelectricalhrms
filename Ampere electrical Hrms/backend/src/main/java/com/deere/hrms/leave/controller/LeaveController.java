package com.deere.hrms.leave.controller;

import com.deere.hrms.common.response.ApiResponse;
import com.deere.hrms.leave.dto.LeaveDtos.*;
import com.deere.hrms.leave.entity.*;
import com.deere.hrms.leave.service.LeaveService;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.time.Year;
import java.util.List;

@Tag(name = "Leave Management", description = "Leave types, requests, approvals, balances, holidays")
@RestController
@RequestMapping("/v1/leave")
@RequiredArgsConstructor
public class LeaveController {

    private final LeaveService service;

    @PreAuthorize("hasAuthority('LEAVE_APPROVE')")
    @PostMapping("/types")
    public ResponseEntity<ApiResponse<LeaveType>> createType(@Valid @RequestBody LeaveTypeRequest req) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.created(service.createType(req), "Leave type created"));
    }

    @PreAuthorize("hasAuthority('LEAVE_READ')")
    @GetMapping("/types")
    public ResponseEntity<ApiResponse<List<LeaveType>>> types() {
        return ResponseEntity.ok(ApiResponse.ok(service.listTypes(), "Leave types"));
    }

    @PreAuthorize("hasAuthority('LEAVE_WRITE')")
    @PostMapping("/requests")
    public ResponseEntity<ApiResponse<LeaveRequest>> request(@AuthenticationPrincipal String email,
            @Valid @RequestBody LeaveRequestBody req) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.created(service.requestLeave(email, req), "Leave requested"));
    }

    @PreAuthorize("hasAuthority('LEAVE_APPROVE')")
    @GetMapping("/requests/pending")
    public ResponseEntity<ApiResponse<List<PendingLeave>>> pending(@AuthenticationPrincipal String email) {
        return ResponseEntity.ok(ApiResponse.ok(service.pendingFor(email), "Leave requests waiting for you"));
    }

    @PreAuthorize("hasAuthority('LEAVE_APPROVE')")
    @PatchMapping("/requests/{id}/decision")
    public ResponseEntity<ApiResponse<LeaveRequest>> decide(@AuthenticationPrincipal String email,
            @PathVariable Long id, @Valid @RequestBody LeaveDecision decision) {
        return ResponseEntity.ok(ApiResponse.ok(service.decide(email, id, decision), "Decision recorded"));
    }

    @PreAuthorize("hasAuthority('LEAVE_WRITE')")
    @PatchMapping("/requests/{id}/cancel")
    public ResponseEntity<ApiResponse<LeaveRequest>> cancel(@AuthenticationPrincipal String email,
            @PathVariable Long id) {
        return ResponseEntity.ok(ApiResponse.ok(service.cancel(email, id), "Leave cancelled"));
    }

    @PreAuthorize("hasAuthority('LEAVE_READ')")
    @GetMapping("/requests")
    public ResponseEntity<ApiResponse<List<LeaveRequest>>> myRequests(@AuthenticationPrincipal String email,
            @RequestParam(required = false) Long employeeId) {
        return ResponseEntity.ok(ApiResponse.ok(service.myRequests(email, employeeId), "Leave requests"));
    }

    @PreAuthorize("hasAuthority('LEAVE_READ')")
    @GetMapping("/balances")
    public ResponseEntity<ApiResponse<List<LeaveBalance>>> balances(@AuthenticationPrincipal String email,
            @RequestParam(required = false) Long employeeId) {
        return ResponseEntity.ok(ApiResponse.ok(service.balances(email, employeeId), "Leave balances"));
    }

    @PreAuthorize("hasAuthority('LEAVE_APPROVE')")
    @PostMapping("/holidays")
    public ResponseEntity<ApiResponse<Holiday>> addHoliday(@Valid @RequestBody HolidayRequest req) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.created(service.addHoliday(req), "Holiday added"));
    }

    @PreAuthorize("hasAuthority('LEAVE_APPROVE')")
    @DeleteMapping("/holidays/{id}")
    public ResponseEntity<ApiResponse<Void>> deleteHoliday(@PathVariable Long id) {
        service.deleteHoliday(id);
        return ResponseEntity.ok(ApiResponse.ok(null, "Holiday deleted"));
    }

    @PreAuthorize("hasAuthority('LEAVE_READ')")
    @GetMapping("/holidays")
    public ResponseEntity<ApiResponse<List<Holiday>>> holidays(
            @RequestParam(required = false) Integer year) {
        return ResponseEntity.ok(ApiResponse.ok(
                service.holidays(year == null ? Year.now().getValue() : year), "Holidays"));
    }
}
