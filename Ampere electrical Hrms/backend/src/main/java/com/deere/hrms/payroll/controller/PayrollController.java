package com.deere.hrms.payroll.controller;

import com.deere.hrms.common.response.ApiResponse;
import com.deere.hrms.payroll.dto.PayrollDtos.*;
import com.deere.hrms.payroll.entity.*;
import com.deere.hrms.payroll.service.PayrollService;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Tag(name = "Payroll", description = "Salary structures, payroll processing, payslips, F&F settlement")
@RestController
@RequestMapping("/v1/payroll")
@RequiredArgsConstructor
public class PayrollController {

    private final PayrollService service;

    @PreAuthorize("hasAuthority('PAYROLL_PROCESS')")
    @PostMapping("/structures")
    public ResponseEntity<ApiResponse<SalaryStructure>> upsertStructure(@Valid @RequestBody SalaryStructureRequest req) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.created(service.upsertStructure(req), "Salary structure saved"));
    }

    @PreAuthorize("hasAuthority('PAYROLL_READ')")
    @GetMapping("/structures/{employeeId}")
    public ResponseEntity<ApiResponse<SalaryStructure>> structure(@PathVariable Long employeeId) {
        return ResponseEntity.ok(ApiResponse.ok(service.structureFor(employeeId), "Salary structure"));
    }

    @PreAuthorize("hasAuthority('PAYROLL_PROCESS')")
    @PostMapping("/runs")
    public ResponseEntity<ApiResponse<PayrollRun>> process(@Valid @RequestBody PayrollRunRequest req) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.created(service.process(req), "Payroll processed"));
    }

    @PreAuthorize("hasAuthority('PAYROLL_PROCESS')")
    @PatchMapping("/runs/{id}/pay")
    public ResponseEntity<ApiResponse<PayrollRun>> pay(@PathVariable Long id) {
        return ResponseEntity.ok(ApiResponse.ok(service.markPaid(id), "Marked paid"));
    }

    @PreAuthorize("hasAuthority('PAYROLL_READ')")
    @GetMapping("/runs")
    public ResponseEntity<ApiResponse<List<PayrollRun>>> runs() {
        return ResponseEntity.ok(ApiResponse.ok(service.runs(), "Payroll runs"));
    }

    @PreAuthorize("hasAuthority('PAYROLL_READ')")
    @GetMapping("/runs/{id}/payslips")
    public ResponseEntity<ApiResponse<List<Payslip>>> runPayslips(@PathVariable Long id) {
        return ResponseEntity.ok(ApiResponse.ok(service.payslipsForRun(id), "Payslips"));
    }

    @PreAuthorize("hasAuthority('PAYROLL_READ')")
    @GetMapping("/payslips")
    public ResponseEntity<ApiResponse<List<Payslip>>> myPayslips(@AuthenticationPrincipal String email,
            @RequestParam(required = false) Long employeeId) {
        return ResponseEntity.ok(ApiResponse.ok(service.myPayslips(email, employeeId), "Payslips"));
    }

    @PreAuthorize("hasAuthority('PAYROLL_PROCESS')")
    @PostMapping("/fnf")
    public ResponseEntity<ApiResponse<FullFinalSettlement>> createFnf(@Valid @RequestBody FnfRequest req) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.created(service.createFnf(req), "Settlement created"));
    }

    @PreAuthorize("hasAuthority('PAYROLL_PROCESS')")
    @PatchMapping("/fnf/{id}/status")
    public ResponseEntity<ApiResponse<FullFinalSettlement>> fnfStatus(@PathVariable Long id, @RequestParam String status) {
        return ResponseEntity.ok(ApiResponse.ok(service.updateFnfStatus(id, status), "Updated"));
    }
}
