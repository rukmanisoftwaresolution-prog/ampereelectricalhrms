package com.deere.hrms.reports.controller;

import com.deere.hrms.common.response.ApiResponse;
import com.deere.hrms.reports.service.CompanyProfileService;
import com.deere.hrms.reports.service.CompanyProfileService.CompanyProfileDto;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

@Tag(name = "Company profile", description = "Our letterhead, tax and bank details printed on invoices")
@RestController
@RequestMapping("/v1/company-profile")
@RequiredArgsConstructor
public class CompanyProfileController {

    private final CompanyProfileService service;

    @PreAuthorize("hasAuthority('REPORT_READ')")
    @GetMapping
    public ResponseEntity<ApiResponse<CompanyProfileDto>> get() {
        return ResponseEntity.ok(ApiResponse.ok(service.get(), "Company profile"));
    }

    @PreAuthorize("hasAuthority('COMPANY_WRITE')")
    @PutMapping
    public ResponseEntity<ApiResponse<CompanyProfileDto>> update(@Valid @RequestBody CompanyProfileDto req) {
        return ResponseEntity.ok(ApiResponse.ok(service.update(req), "Company profile saved"));
    }
}
