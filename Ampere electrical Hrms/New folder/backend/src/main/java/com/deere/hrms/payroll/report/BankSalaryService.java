package com.deere.hrms.payroll.report;

import com.deere.hrms.common.exception.BusinessException;
import com.deere.hrms.corehr.service.LocationService;
import com.deere.hrms.payroll.report.WageData.Period;
import com.deere.hrms.payroll.report.WageData.WageRow;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.format.TextStyle;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;

/**
 * The list of salaries to send to the bank: one line per employee with their bank account and the amount to
 * pay. Amounts use the same rules as the Salary Statement and payslip (see {@link PayslipPdfWriter#figures}).
 */
@Service
@RequiredArgsConstructor
public class BankSalaryService {

    private static final int MAX_RANGE_DAYS = 366;
    private static final DateTimeFormatter DMY = DateTimeFormatter.ofPattern("dd-MM-yyyy");

    public record Line(int slNo, String employeeCode, String name, String bankName, String accountNo,
                       String ifscCode, String location, long salary, boolean bankMissing) {}

    public record Sheet(String title, String cluster, String periodLabel, LocalDate from, LocalDate to,
                        List<Line> lines, long total, int missingBank) {}

    private final WageDataService wageData;
    private final LocationService locationService;

    @Value("${app.company.name:AMPERE ELECTRICALS}")
    private String company;

    /** A whole month when from/to are not given, otherwise the date range. */
    public Sheet build(Integer month, Integer year, LocalDate from, LocalDate to, List<Long> locationIds) {
        boolean range = from != null || to != null;
        Period period;
        String title;
        String periodLabel;
        if (range) {
            if (from == null || to == null) {
                throw new BusinessException("Select both the from and to dates", HttpStatus.BAD_REQUEST);
            }
            if (to.isBefore(from)) {
                throw new BusinessException("The to date cannot be before the from date", HttpStatus.BAD_REQUEST);
            }
            if (java.time.temporal.ChronoUnit.DAYS.between(from, to) >= MAX_RANGE_DAYS) {
                throw new BusinessException("Choose a period of at most one year", HttpStatus.BAD_REQUEST);
            }
            period = new Period(from, to);
            periodLabel = DMY.format(from) + " TO " + DMY.format(to);
            title = company + " SALARY " + periodLabel;
        } else {
            if (month == null || year == null) {
                throw new BusinessException("Select a month and year, or a from and to date", HttpStatus.BAD_REQUEST);
            }
            period = WageDataService.calendarMonth(month, year);
            String monthName = monthNameOf(month);
            periodLabel = monthName + " " + year;
            title = company + " " + monthName + " SALARY-" + year;
        }

        List<WageRow> rows = new ArrayList<>();
        List<String> places = new ArrayList<>();
        if (locationIds == null || locationIds.isEmpty()) {
            rows.addAll(wageData.collect(period, null));
        } else {
            for (Long id : locationIds.stream().distinct().toList()) {
                rows.addAll(wageData.collect(period, id));
                places.add(locationService.locationName(id));
            }
            rows.sort(Comparator.comparing(WageRow::employeeCode));
        }

        List<Line> lines = new ArrayList<>();
        long total = 0;
        int missing = 0;
        for (WageRow r : rows) {
            long salary = PayslipPdfWriter.figures(r).net();
            if (salary <= 0) continue;
            boolean noBank = isBlank(r.bankAccountNo()) || isBlank(r.ifscCode());
            if (noBank) missing++;
            lines.add(new Line(lines.size() + 1, r.employeeCode(), r.name(), clean(r.bankName()),
                    clean(r.bankAccountNo()), clean(r.ifscCode()).toUpperCase(Locale.ROOT), clean(r.location()),
                    salary, noBank));
            total += salary;
        }
        String cluster = places.isEmpty() ? null : String.join(", ", places);
        return new Sheet(title, cluster, periodLabel, period.from(), period.to(), lines, total, missing);
    }

    /** File name without extension, e.g. "SALARY OCT 2026" or "SALARY 01-10-2026 TO 15-10-2026". */
    public static String fileName(Sheet s, boolean range) {
        if (range) return "SALARY " + s.periodLabel();
        return "SALARY " + s.from().getMonth().getDisplayName(TextStyle.SHORT, Locale.ENGLISH).toUpperCase(Locale.ROOT)
                + " " + s.from().getYear();
    }

    private static String monthNameOf(int month) {
        return java.time.Month.of(month).getDisplayName(TextStyle.FULL, Locale.ENGLISH).toUpperCase(Locale.ROOT);
    }

    private static boolean isBlank(String v) {
        return v == null || v.isBlank();
    }

    private static String clean(String v) {
        return v == null ? "" : v.trim();
    }
}
