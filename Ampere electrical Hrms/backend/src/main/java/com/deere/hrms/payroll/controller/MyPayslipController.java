package com.deere.hrms.payroll.controller;

import com.deere.hrms.common.exception.BusinessException;
import com.deere.hrms.common.security.EmployeeContext;
import com.deere.hrms.corehr.entity.Employee;
import com.deere.hrms.payroll.report.PayslipPdfWriter;
import com.deere.hrms.payroll.report.WageData.Period;
import com.deere.hrms.payroll.report.WageDataService;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.ContentDisposition;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.time.LocalDate;
import java.time.Month;
import java.time.format.TextStyle;
import java.util.Locale;

@Tag(name = "My payslip", description = "A logged-in user downloads their own payslip")
@RestController
@RequestMapping("/v1/payroll/my-payslip")
@RequiredArgsConstructor
public class MyPayslipController {

    private final WageDataService wageData;
    private final EmployeeContext employeeContext;

    @Value("${app.company.name:AMPERE ELECTRICALS}")
    private String company;

    /** Always the caller's own payslip, for a month that has ended. */
    @PreAuthorize("isAuthenticated()")
    @GetMapping
    public ResponseEntity<byte[]> download(@AuthenticationPrincipal String email,
                                           @RequestParam int month, @RequestParam int year) {
        Period period = WageDataService.calendarMonth(month, year);
        if (!period.to().isBefore(LocalDate.now())) {
            throw new BusinessException("The payslip is available after the month ends", HttpStatus.BAD_REQUEST);
        }
        Employee me = employeeContext.findCurrentEmployee(email).orElseThrow(() -> new BusinessException(
                "No employee profile is linked to your login", HttpStatus.BAD_REQUEST));
        var row = wageData.collectOne(me.getId(), period).orElseThrow(() -> new BusinessException(
                "There is no payslip for this month", HttpStatus.NOT_FOUND));

        String name = me.getEmployeeCode() + " "
                + Month.of(month).getDisplayName(TextStyle.SHORT, Locale.ENGLISH).toUpperCase() + " " + year
                + " Payslip.pdf";
        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_DISPOSITION, ContentDisposition.attachment().filename(name).build().toString())
                .contentType(MediaType.APPLICATION_PDF)
                .body(PayslipPdfWriter.write(company, period, row));
    }
}
