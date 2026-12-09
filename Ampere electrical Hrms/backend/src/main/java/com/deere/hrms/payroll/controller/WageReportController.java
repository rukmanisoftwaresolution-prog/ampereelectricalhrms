package com.deere.hrms.payroll.controller;

import com.deere.hrms.corehr.service.LocationService;
import com.deere.hrms.payroll.report.ClusterStatementWriter;
import com.deere.hrms.payroll.report.FormIxWriter;
import com.deere.hrms.payroll.report.SalaryStatementWriter;
import com.deere.hrms.payroll.report.WageData.Period;
import com.deere.hrms.payroll.report.WageData.WageRow;
import com.deere.hrms.payroll.report.WageDataService;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.ContentDisposition;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.time.Month;
import java.time.format.TextStyle;
import java.util.List;
import java.util.Locale;

@Tag(name = "Wage reports", description = "Monthly wage Excel files built from attendance")
@RestController
@RequestMapping("/v1/payroll/wage-reports")
@RequiredArgsConstructor
public class WageReportController {

    private static final MediaType XLSX =
            MediaType.parseMediaType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");

    private final WageDataService wageData;
    private final LocationService locationService;

    @Value("${app.company.name:AMPERE ELECTRICALS}")
    private String company;

    /** Added per working day to an employee's fixed take-home to give the revised fixed amount (Cluster Statement). */
    @Value("${app.wages.revised-increase-per-day:6}")
    private double revisedIncreasePerDay;

    /**
     * period: SAMPLE (default) uses the calendar month for the salary statement and the 26th to 25th cycle
     * for Form IX, as in the existing files; CALENDAR or CYCLE forces one period for the file.
     */
    @PreAuthorize("hasAuthority('PAYROLL_PROCESS')")
    @GetMapping("/salary-statement")
    public ResponseEntity<byte[]> salaryStatement(@RequestParam int month, @RequestParam int year,
            @RequestParam(required = false) Long locationId, @RequestParam(defaultValue = "SAMPLE") String period) {
        return build("Salary Statement", month, year, locationId, period, false, SalaryStatementWriter::write);
    }

    @PreAuthorize("hasAuthority('PAYROLL_PROCESS')")
    @GetMapping("/form-ix")
    public ResponseEntity<byte[]> formIx(@RequestParam int month, @RequestParam int year,
            @RequestParam(required = false) Long locationId, @RequestParam(defaultValue = "SAMPLE") String period) {
        return build("Form IX", month, year, locationId, period, true, FormIxWriter::write);
    }

    /** Salary Statement laid out like the cluster wages sheet (calendar month); the location is the cluster. */
    @PreAuthorize("hasAuthority('PAYROLL_PROCESS')")
    @GetMapping("/cluster-statement")
    public ResponseEntity<byte[]> clusterStatement(@RequestParam int month, @RequestParam int year,
            @RequestParam(required = false) Long locationId) {
        return build("Cluster Statement", month, year, locationId, "CALENDAR", false,
                (name, location, period, rows) ->
                        ClusterStatementWriter.write(name, location, period, rows, revisedIncreasePerDay));
    }

    private interface Writer {
        byte[] write(String company, String location, Period period, List<WageRow> rows);
    }

    private ResponseEntity<byte[]> build(String kind, int month, int year, Long locationId, String periodMode,
                                         boolean cycleByDefault, Writer writer) {
        boolean cycle = "CYCLE".equalsIgnoreCase(periodMode)
                || (cycleByDefault && !"CALENDAR".equalsIgnoreCase(periodMode));
        Period period = cycle ? WageDataService.cycle26To25(month, year) : WageDataService.calendarMonth(month, year);
        String location = locationId == null ? null : locationService.locationName(locationId);
        byte[] file = writer.write(company, location, period, wageData.collect(period, locationId));

        String name = (location == null ? "ALL" : location) + " "
                + Month.of(month).getDisplayName(TextStyle.SHORT, Locale.ENGLISH).toUpperCase()
                + " " + year + " " + kind + ".xlsx";
        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_DISPOSITION, ContentDisposition.attachment().filename(name).build().toString())
                .contentType(XLSX)
                .body(file);
    }
}
