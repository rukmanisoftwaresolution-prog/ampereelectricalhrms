package com.deere.hrms.reports.controller;

import com.deere.hrms.common.response.ApiResponse;
import com.deere.hrms.reports.service.ClientInvoiceService;
import com.deere.hrms.reports.service.ClientInvoiceService.InvoiceDto;
import com.deere.hrms.reports.service.ClientInvoiceService.SaveRequest;
import com.deere.hrms.reports.service.ClientInvoiceService.UpdateRequest;
import com.deere.hrms.reports.service.InvoiceRegisterWriter;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.ContentDisposition;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.time.Month;
import java.time.format.DateTimeFormatter;
import java.time.format.TextStyle;
import java.util.List;
import java.util.Locale;

@Tag(name = "Invoice register", description = "Saved client invoices with e-way bill and payment status")
@RestController
@RequestMapping("/v1/reports/invoice/register")
@RequiredArgsConstructor
public class ClientInvoiceController {

    private final ClientInvoiceService service;

    @Value("${app.company.name:AMPERE ELECTRICALS}")
    private String company;

    private static final DateTimeFormatter DMY = DateTimeFormatter.ofPattern("dd-MM-yyyy");

    /** The register for the same month or dates as the list, as Excel or PDF. */
    @PreAuthorize("hasAuthority('REPORT_READ')")
    @GetMapping("/download/{format}")
    public ResponseEntity<byte[]> download(@PathVariable String format,
            @RequestParam(required = false) Integer month, @RequestParam(required = false) Integer year,
            @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate from,
            @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate to) {
        boolean pdf = "pdf".equalsIgnoreCase(format);
        if (!pdf && !"excel".equalsIgnoreCase(format) && !"xlsx".equalsIgnoreCase(format)) {
            return ResponseEntity.badRequest().build();
        }
        List<InvoiceDto> rows = service.list(month, year, from, to);

        String period;
        String fileSuffix;
        if (from != null && to != null) {
            period = DMY.format(from) + " TO " + DMY.format(to);
            fileSuffix = period;
        } else if (month != null) {
            period = Month.of(month).getDisplayName(TextStyle.FULL, Locale.ENGLISH).toUpperCase(Locale.ROOT) + " " + year;
            fileSuffix = Month.of(month).getDisplayName(TextStyle.SHORT, Locale.ENGLISH).toUpperCase(Locale.ROOT) + " " + year;
        } else {
            period = "YEAR " + year;
            fileSuffix = String.valueOf(year);
        }
        String title = company + " INVOICE REGISTER - " + period;
        byte[] file = pdf ? InvoiceRegisterWriter.pdf(title, rows) : InvoiceRegisterWriter.excel(title, rows);
        String name = "INVOICE REGISTER " + fileSuffix + (pdf ? ".pdf" : ".xlsx");
        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_DISPOSITION, ContentDisposition.attachment().filename(name).build().toString())
                .contentType(pdf ? MediaType.APPLICATION_PDF : MediaType.parseMediaType(
                        "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"))
                .body(file);
    }

    @PreAuthorize("hasAuthority('REPORT_READ')")
    @GetMapping
    public ResponseEntity<ApiResponse<List<InvoiceDto>>> list(
            @RequestParam(required = false) Integer month, @RequestParam(required = false) Integer year,
            @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate from,
            @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate to) {
        return ResponseEntity.ok(ApiResponse.ok(service.list(month, year, from, to), "Invoices"));
    }

    @PreAuthorize("hasAuthority('REPORT_READ')")
    @GetMapping("/{id}/data")
    public ResponseEntity<ApiResponse<String>> data(@PathVariable Long id) {
        return ResponseEntity.ok(ApiResponse.ok(service.data(id), "Invoice data"));
    }

    @PreAuthorize("hasAuthority('REPORT_READ')")
    @PostMapping
    public ResponseEntity<ApiResponse<InvoiceDto>> save(@Valid @RequestBody SaveRequest req) {
        return ResponseEntity.ok(ApiResponse.ok(service.save(req), "Invoice saved"));
    }

    @PreAuthorize("hasAuthority('REPORT_READ')")
    @PutMapping("/{id}")
    public ResponseEntity<ApiResponse<InvoiceDto>> update(@PathVariable Long id, @Valid @RequestBody UpdateRequest req) {
        return ResponseEntity.ok(ApiResponse.ok(service.update(id, req), "Invoice updated"));
    }
}
