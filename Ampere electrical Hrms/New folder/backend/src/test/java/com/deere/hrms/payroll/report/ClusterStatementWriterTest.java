package com.deere.hrms.payroll.report;

import com.deere.hrms.payroll.report.WageData.Day;
import com.deere.hrms.payroll.report.WageData.Period;
import com.deere.hrms.payroll.report.WageData.WageRow;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.junit.jupiter.api.Test;

import java.io.ByteArrayInputStream;
import java.math.BigDecimal;
import java.time.DayOfWeek;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.within;

class ClusterStatementWriterTest {

    // Column positions in the sheet (0-based), as in ClusterStatementWriter.
    private static final int OTHER = 24, GROSS = 29, TOTAL_DED = 35, IN_HAND = 36, PER_DAY = 37, SALARY = 38,
            DIFF = 39, FIXED = 40, REVISED = 41, CTC_TOTAL = 46, AGE = 47, ANNUAL = 48;

    private static final Period OCTOBER = new Period(LocalDate.of(2026, 10, 1), LocalDate.of(2026, 10, 31));

    /** October 2026 has 4 Sundays, so 27 working days; the employee is present on the first presentDays of them. */
    private static WageRow employee(String name, double dailyWage, BigDecimal fixed, int presentDays, LocalDate dob) {
        List<Day> days = new ArrayList<>();
        int worked = 0;
        for (LocalDate d = OCTOBER.from(); !d.isAfter(OCTOBER.to()); d = d.plusDays(1)) {
            if (d.getDayOfWeek() == DayOfWeek.SUNDAY) days.add(new Day(d, "W/O", 0));
            else if (worked++ < presentDays) days.add(new Day(d, "P", 0));
            else days.add(new Day(d, "A", 0));
        }
        return new WageRow("AE000001", name, null, "M", "Lineman", "Skilled", "Cluster-III", dob,
                LocalDate.of(2025, 8, 5), "4404942381", "101421078517", null, null, null,
                BigDecimal.valueOf(dailyWage), fixed, days, presentDays, 4, 0, 0);
    }

    private static Sheet sheetOf(byte[] file) throws Exception {
        Workbook wb = new XSSFWorkbook(new ByteArrayInputStream(file));
        return wb.getSheetAt(0);
    }

    @Test
    void matchesTheClusterSheetForAFullMonthEmployee() throws Exception {
        // MANORANJAN ADHA in CL-III OCTOBER 26 WAGES: fixed 19310 -> revised 19472, Other Allow 4556, Gross 21462.
        byte[] file = ClusterStatementWriter.write("AMPERE ELECTRICALS", "Cluster-III", OCTOBER,
                List.of(employee("MANORANJAN ADHA", 578, new BigDecimal("19310"), 27, LocalDate.of(2000, 1, 15))), 6);
        Sheet sheet = sheetOf(file);

        assertThat(sheet.getRow(2).getCell(0).getStringCellValue())
                .isEqualTo("CLUSTER-III STAFF SALARY STATEMENT FOR THE MONTH OF OCTOBER-26");
        Row row = sheet.getRow(4);
        assertThat(row.getCell(REVISED).getNumericCellValue()).isEqualTo(19472);
        assertThat(row.getCell(OTHER).getNumericCellValue()).isEqualTo(4556);
        assertThat(row.getCell(GROSS).getNumericCellValue()).isEqualTo(21462);
        assertThat(row.getCell(TOTAL_DED).getNumericCellValue()).isCloseTo(1989.72, within(0.001));
        assertThat(row.getCell(IN_HAND).getNumericCellValue()).isEqualTo(19472);
        assertThat(row.getCell(DIFF).getNumericCellValue()).isCloseTo(0, within(0.001));
        assertThat(row.getCell(ANNUAL).getNumericCellValue()).isEqualTo(21462 * 12);
        assertThat(row.getCell(AGE).getStringCellValue()).contains("Years");
    }

    @Test
    void withoutAFixedTakeHomeOtherAllowStaysZeroAndAgeIsBlankWithoutDob() throws Exception {
        byte[] file = ClusterStatementWriter.write("AMPERE ELECTRICALS", "Cluster-III", OCTOBER,
                List.of(employee("NO FIXED", 578, null, 27, null)), 6);
        Row row = sheetOf(file).getRow(4);
        assertThat(row.getCell(FIXED).getNumericCellValue()).isZero();
        assertThat(row.getCell(OTHER).getNumericCellValue()).isZero();
        assertThat(row.getCell(DIFF).getNumericCellValue()).isZero();
        assertThat(row.getCell(AGE).getStringCellValue()).isEmpty();
    }

    @Test
    void absentDaysReduceTheTargetAndTotalsCoverEveryEmployee() throws Exception {
        byte[] file = ClusterStatementWriter.write("AMPERE ELECTRICALS", "Cluster-III", OCTOBER, List.of(
                employee("FULL", 578, new BigDecimal("19310"), 27, null),
                employee("PART", 578, new BigDecimal("19310"), 20, null),
                employee("LAST", 478, new BigDecimal("12600"), 27, null)), 6);
        Sheet sheet = sheetOf(file);

        Row part = sheet.getRow(5);
        // 19472 / 27 days x 20 days present = 14423.70; In hand is balanced to it (within a rupee of rounding).
        assertThat(part.getCell(SALARY).getNumericCellValue()).isCloseTo(14423.70, within(0.01));
        assertThat(part.getCell(IN_HAND).getNumericCellValue()).isCloseTo(part.getCell(SALARY).getNumericCellValue(), within(1.0));

        // The totals row adds all three employees (the source sheet's own totals stopped short of the last rows).
        Row totals = sheet.getRow(7);
        double sumInHand = 0;
        for (int r = 4; r <= 6; r++) sumInHand += sheet.getRow(r).getCell(IN_HAND).getNumericCellValue();
        assertThat(totals.getCell(IN_HAND).getNumericCellValue()).isEqualTo(sumInHand);
        double sumCtc = 0;
        for (int r = 4; r <= 6; r++) sumCtc += sheet.getRow(r).getCell(CTC_TOTAL).getNumericCellValue();
        assertThat(totals.getCell(CTC_TOTAL).getNumericCellValue()).isEqualTo(sumCtc);
        // Service-charge block as in the sheet: 3.5% (rounded) of the full total, added to the unrounded total.
        long add35 = Math.round(sumCtc * 0.035);
        assertThat(sheet.getRow(11).getCell(CTC_TOTAL).getNumericCellValue()).isEqualTo(add35);
        assertThat(sheet.getRow(12).getCell(CTC_TOTAL).getNumericCellValue()).isCloseTo(sumCtc + add35, within(0.001));
    }
}
