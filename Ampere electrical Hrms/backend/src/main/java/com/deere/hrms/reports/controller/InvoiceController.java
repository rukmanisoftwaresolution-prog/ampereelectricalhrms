package com.deere.hrms.reports.controller;

import com.deere.hrms.common.response.ApiResponse;
import com.deere.hrms.reports.service.ExcelSheetReader;
import com.deere.hrms.reports.service.ExcelSheetReader.SheetData;
import com.deere.hrms.reports.service.InvoiceNumberService;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import lombok.RequiredArgsConstructor;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

/** Invoice generator support: the invoice itself is composed and printed in the browser. */
@Tag(name = "Invoices", description = "Client invoice generation from Excel")
@RestController
@RequestMapping("/v1/reports/invoice")
@RequiredArgsConstructor
public class InvoiceController {

    public record NextNumber(String prefix, int number) {}

    public record UsedNumberRequest(@NotBlank String prefix, @Min(1) int number) {}

    private final ExcelSheetReader reader;
    private final InvoiceNumberService numbers;

    @PreAuthorize("hasAuthority('REPORT_READ')")
    @PostMapping(value = "/parse-excel", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    public ResponseEntity<ApiResponse<SheetData>> parseExcel(@RequestParam("file") MultipartFile file,
            @RequestParam(defaultValue = "0") int sheetIndex) {
        return ResponseEntity.ok(ApiResponse.ok(reader.read(file, sheetIndex), "Excel parsed"));
    }

    @PreAuthorize("hasAuthority('REPORT_READ')")
    @GetMapping("/next-number")
    public ResponseEntity<ApiResponse<NextNumber>> nextNumber(@RequestParam String prefix) {
        return ResponseEntity.ok(ApiResponse.ok(new NextNumber(prefix, numbers.nextNumber(prefix)), "Next invoice number"));
    }

    @PreAuthorize("hasAuthority('REPORT_READ')")
    @PostMapping("/number-used")
    public ResponseEntity<ApiResponse<NextNumber>> numberUsed(@Valid @RequestBody UsedNumberRequest req) {
        return ResponseEntity.ok(ApiResponse.ok(
                new NextNumber(req.prefix(), numbers.markUsed(req.prefix(), req.number())), "Invoice number recorded"));
    }
}
