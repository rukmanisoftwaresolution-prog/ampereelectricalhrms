package com.deere.hrms.payroll.controller;

import com.deere.hrms.common.response.ApiResponse;
import com.deere.hrms.payroll.report.BankSalaryService;
import com.deere.hrms.payroll.report.BankSalaryService.Sheet;
import com.deere.hrms.payroll.report.BankSalaryWriter;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.ContentDisposition;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.time.LocalDate;
import java.util.List;

/**
 * The salary list to send to the bank. Give a month and year, or a from and to date; optionally limit it to
 * some locations (a "cluster").
 */
@Tag(name = "Bank salary", description = "Salary list for the bank as Excel or PDF")
@RestController
@RequestMapping("/v1/payroll/bank-salary")
@RequiredArgsConstructor
public class BankSalaryController {

    private static final MediaType XLSX =
            MediaType.parseMediaType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");

    private final BankSalaryService service;

    @PreAuthorize("hasAuthority('PAYROLL_PROCESS')")
    @GetMapping
    public ResponseEntity<ApiResponse<Sheet>> preview(
            @RequestParam(required = false) Integer month, @RequestParam(required = false) Integer year,
            @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate from,
            @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate to,
            @RequestParam(required = false) List<Long> locationIds) {
        return ResponseEntity.ok(ApiResponse.ok(service.build(month, year, from, to, locationIds), "Bank salary list"));
    }

    @PreAuthorize("hasAuthority('PAYROLL_PROCESS')")
    @GetMapping("/download/{format}")
    public ResponseEntity<byte[]> download(@PathVariable String format,
            @RequestParam(required = false) Integer month, @RequestParam(required = false) Integer year,
            @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate from,
            @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate to,
            @RequestParam(required = false) List<Long> locationIds) {
        boolean pdf = "pdf".equalsIgnoreCase(format);
        if (!pdf && !"excel".equalsIgnoreCase(format) && !"xlsx".equalsIgnoreCase(format)) {
            return ResponseEntity.badRequest().build();
        }
        Sheet sheet = service.build(month, year, from, to, locationIds);
        byte[] file = pdf ? BankSalaryWriter.pdf(sheet) : BankSalaryWriter.excel(sheet);
        String name = BankSalaryService.fileName(sheet, from != null || to != null) + (pdf ? ".pdf" : ".xlsx");
        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_DISPOSITION, ContentDisposition.attachment().filename(name).build().toString())
                .contentType(pdf ? MediaType.APPLICATION_PDF : XLSX)
                .body(file);
    }
}
