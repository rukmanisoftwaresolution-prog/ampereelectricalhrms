package com.deere.hrms.payroll.report;

import com.deere.hrms.payroll.report.WageData.Period;
import com.deere.hrms.payroll.report.WageData.WageRow;
import org.apache.poi.ss.usermodel.BorderStyle;
import org.apache.poi.ss.usermodel.Cell;
import org.apache.poi.ss.usermodel.CellStyle;
import org.apache.poi.ss.usermodel.CreationHelper;
import org.apache.poi.ss.usermodel.FillPatternType;
import org.apache.poi.ss.usermodel.Font;
import org.apache.poi.ss.usermodel.HorizontalAlignment;
import org.apache.poi.ss.usermodel.IndexedColors;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.VerticalAlignment;
import org.apache.poi.ss.util.CellRangeAddress;
import org.apache.poi.ss.util.CellReference;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.UncheckedIOException;
import java.time.format.TextStyle;
import java.util.List;
import java.util.Locale;

/**
 * Monthly staff salary statement: one row per employee with days worked, earnings, deductions, the
 * amount in hand and the employer's share. Totals and the service-charge block follow the last row.
 * Every amount is a live Excel formula, so the figures can still be adjusted in the file.
 */
public final class SalaryStatementWriter {

    private SalaryStatementWriter() {}

    // Column positions (0-based). The letters in the formulas below follow these.
    private static final int SL = 0, NAME = 1, ESIC = 2, UAN = 3, DESIGNATION = 4, CATEGORY = 5, LOCATION = 6,
            DOJ = 7, DOB = 8, WORKING_DAYS = 9, PRESENT = 10, ABSENT = 11, WO = 12, OT_DAYS = 13, EARN_LEAVES = 14,
            PER_DAY = 15, BASIC = 16, DA = 17, BASIC_DA = 18, EARNED = 19, HRA = 20, OT_AMT = 21, CONVEYANCE = 22,
            EARNED_CONV = 23, OTHER = 24, EARNED_OTHER = 25, LEAVE_AMT = 26, BONUS = 27, ARREAR = 28, GROSS = 29,
            PF = 30, ESIC_DED = 31, MLWF = 32, PT = 33, ADVANCE = 34, TOTAL_DED = 35, IN_HAND = 36,
            ER_PF = 37, ER_ESIC = 38, ER_MLWF = 39, CTC = 40, CTC_TOTAL = 41, BANK_AC = 42, IFSC = 43, BANK = 44;

    private static final String[] HEADERS = {
            "Sl", "Name", "ESIC", "UAN", "Designation", "Category", "Location", "D.O.J", "DOB",
            "Total Working Days", "Total Present Days", "Absent Days", "WO", "OT days", "Earn Leaves",
            "Per day Wages", "Basic", "DA", "Basic+DA", "Earned B+D", "HRA 5%", "OT Amt", "Conveyance",
            "Earned Con", "Other Allow", "Earn Allow", "Leave Amount", "Bonus", "Arrear", "Gross",
            "PF", "ESIC", "MLWF", "PT", "Advance", "Total Ded", "In hand",
            "PF", "ESIC", "MLWF", "CTC", "Total CTC+Leave+Bonus", "Bank A/c No", "IFSC", "Bank"};

    public static byte[] write(String company, String locationName, Period period, List<WageRow> rows) {
        try (XSSFWorkbook wb = new XSSFWorkbook()) {
            Sheet sheet = wb.createSheet("Salary Statement");
            Styles s = new Styles(wb);
            int last = HEADERS.length - 1;

            String month = period.from().getMonth().getDisplayName(TextStyle.FULL, Locale.ENGLISH).toUpperCase();
            title(sheet, 1, company, last, s.title);
            title(sheet, 2, (locationName == null ? "ALL LOCATIONS" : locationName.toUpperCase())
                    + " STAFF SALARY STATEMENT FOR THE MONTH OF " + month + "-" + period.from().getYear() % 100,
                    last, s.subtitle);

            Row header = sheet.createRow(3);
            header.setHeightInPoints(34);
            for (int c = 0; c < HEADERS.length; c++) {
                put(header, c, HEADERS[c], s.header);
            }
            // The employer columns repeat names used by the deductions; make that obvious.
            put(header, ER_PF, "Employer PF", s.header);
            put(header, ER_ESIC, "Employer ESIC", s.header);
            put(header, ER_MLWF, "Employer MLWF", s.header);

            int first = 4;
            int n = first;
            for (WageRow r : rows) {
                n++; // Excel row number (1-based) of this employee
                Row row = sheet.createRow(n - 1);
                put(row, SL, n - first, s.text);
                put(row, NAME, r.name(), s.text);
                put(row, ESIC, r.esic(), s.text);
                put(row, UAN, r.uan(), s.text);
                put(row, DESIGNATION, r.designation(), s.text);
                put(row, CATEGORY, r.category(), s.text);
                put(row, LOCATION, r.location(), s.text);
                putDate(row, DOJ, r.dateOfJoining(), s.date);
                putDate(row, DOB, r.dateOfBirth(), s.date);
                put(row, WORKING_DAYS, workingDays(r), s.number);
                put(row, PRESENT, r.presentUnits(), s.number);
                formula(row, ABSENT, ref(WORKING_DAYS, n) + "-" + ref(PRESENT, n), s.number);
                put(row, WO, sundays(r), s.number);
                put(row, OT_DAYS, r.overtimeUnits(), s.number);
                put(row, EARN_LEAVES, 0, s.number);
                put(row, PER_DAY, r.dailyWage().doubleValue(), s.number);
                formula(row, BASIC, ref(PER_DAY, n) + "*" + ref(PRESENT, n), s.money);
                put(row, DA, 0, s.money);
                formula(row, BASIC_DA, ref(BASIC, n) + "+" + ref(DA, n), s.money);
                formula(row, EARNED, "ROUND(" + ref(BASIC_DA, n) + ",0)", s.money);
                put(row, HRA, 0, s.money);
                formula(row, OT_AMT, "ROUND(" + ref(BASIC_DA, n) + "/26*" + ref(OT_DAYS, n) + "*2,0)", s.money);
                put(row, CONVEYANCE, 0, s.money);
                formula(row, EARNED_CONV, "IF(" + ref(WORKING_DAYS, n) + "=0,0,ROUND(" + ref(CONVEYANCE, n) + "/"
                        + ref(WORKING_DAYS, n) + "*" + ref(PRESENT, n) + ",0))", s.money);
                put(row, OTHER, 0, s.money);
                formula(row, EARNED_OTHER, "ROUND(" + ref(OTHER, n) + ",0)", s.money);
                formula(row, LEAVE_AMT, "ROUND(" + ref(BASIC_DA, n) + "/26*" + ref(EARN_LEAVES, n) + ",0)", s.money);
                formula(row, BONUS, "ROUND(" + ref(EARNED, n) + "*0.0833,0)", s.money);
                put(row, ARREAR, 0, s.money);
                formula(row, GROSS, "ROUND(" + String.join("+", ref(EARNED, n), ref(HRA, n), ref(OT_AMT, n),
                        ref(EARNED_CONV, n), ref(BONUS, n), ref(EARNED_OTHER, n), ref(ARREAR, n)) + ",0)", s.money);
                formula(row, PF, "IF(" + ref(EARNED, n) + "<=25000," + ref(EARNED, n) + "*0.12,1941)", s.money);
                formula(row, ESIC_DED, "ROUND(IF(" + ref(EARNED, n) + "<=21000," + ref(EARNED, n) + "*0.0075,0),0)", s.money);
                put(row, MLWF, 0, s.money);
                put(row, PT, 0, s.money);
                put(row, ADVANCE, 0, s.money);
                formula(row, TOTAL_DED, String.join("+", ref(PF, n), ref(ESIC_DED, n), ref(MLWF, n), ref(PT, n),
                        ref(ADVANCE, n)), s.money);
                formula(row, IN_HAND, "ROUND(" + ref(GROSS, n) + "-" + ref(TOTAL_DED, n) + ",0)", s.money);
                formula(row, ER_PF, "IF(" + ref(EARNED, n) + "<=25000," + ref(EARNED, n) + "*0.12,1941)", s.money);
                formula(row, ER_ESIC, "IF(" + ref(EARNED, n) + "<=21000,ROUNDUP(" + ref(EARNED, n) + "*0.0325,0),0)", s.money);
                put(row, ER_MLWF, 0, s.money);
                formula(row, CTC, String.join("+", ref(GROSS, n), ref(ER_PF, n), ref(ER_ESIC, n), ref(ER_MLWF, n)), s.money);
                formula(row, CTC_TOTAL, ref(CTC, n) + "+" + ref(LEAVE_AMT, n) + "+" + ref(BONUS, n), s.money);
                put(row, BANK_AC, r.bankAccountNo(), s.text);
                put(row, IFSC, r.ifscCode(), s.text);
                put(row, BANK, r.bankName(), s.text);
            }

            int total = n + 1; // Excel row number of the totals line
            Row totals = sheet.createRow(total - 1);
            put(totals, SL, "TOTAL", s.totalLabel);
            for (int c = WORKING_DAYS; c <= CTC_TOTAL; c++) {
                if (c == PER_DAY) continue;
                if (rows.isEmpty()) {
                    put(totals, c, 0, s.totalMoney);
                } else {
                    formula(totals, c, "SUM(" + ref(c, first + 1) + ":" + ref(c, n) + ")", s.totalMoney);
                }
            }

            // Service charge on the employer's cost, as in the existing statement.
            put(sheet.createRow(total + 1), ER_PF, "Service Charge 3.0%", s.totalLabel);
            formula(sheet.getRow(total + 1), CTC, "ROUND(" + ref(CTC, total) + "*0.03,0)", s.totalMoney);
            put(sheet.createRow(total + 2), ER_PF, "Total Amount", s.totalLabel);
            formula(sheet.getRow(total + 2), CTC, ref(CTC, total + 2) + "+" + ref(CTC, total), s.totalMoney);
            formula(sheet.getRow(total + 2), CTC_TOTAL, ref(CTC_TOTAL, total), s.totalMoney);
            put(sheet.createRow(total + 3), ER_PF, "Add 3.5%", s.totalLabel);
            formula(sheet.getRow(total + 3), CTC_TOTAL, "ROUND(" + ref(CTC_TOTAL, total + 3) + "*0.035,0)", s.totalMoney);
            put(sheet.createRow(total + 4), ER_PF, "Grand Total", s.totalLabel);
            formula(sheet.getRow(total + 4), CTC_TOTAL, ref(CTC_TOTAL, total + 3) + "+" + ref(CTC_TOTAL, total + 4), s.totalMoney);

            for (int c = 0; c <= last; c++) {
                sheet.setColumnWidth(c, c == NAME ? 28 * 256 : c == DESIGNATION || c == BANK ? 20 * 256
                        : c == UAN || c == ESIC || c == BANK_AC ? 16 * 256 : 12 * 256);
            }
            sheet.createFreezePane(2, 4);

            wb.getCreationHelper().createFormulaEvaluator().evaluateAll();
            return toBytes(wb);
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }
    }

    static String ref(int col, int excelRow) {
        return CellReference.convertNumToColString(col) + excelRow;
    }

    /** Days that count as working: not before joining, not yet to come, not a weekly off or holiday. */
    static int workingDays(WageRow r) {
        return (int) r.days().stream()
                .filter(d -> List.of("P", "HD", "L", "LWP", "A").contains(d.code()) && d.overtimeUnits() == 0)
                .count();
    }

    /** Sundays that fall after joining and have already happened, whether or not the employee worked. */
    static int sundays(WageRow r) {
        return (int) r.days().stream()
                .filter(d -> d.date().getDayOfWeek() == java.time.DayOfWeek.SUNDAY
                        && !d.code().isEmpty() && !d.code().equals("-"))
                .count();
    }

    private static void title(Sheet sheet, int rowIndex, String text, int lastCol, CellStyle style) {
        Row row = sheet.createRow(rowIndex);
        put(row, 0, text, style);
        sheet.addMergedRegion(new CellRangeAddress(rowIndex, rowIndex, 0, lastCol));
    }

    static void put(Row row, int col, String value, CellStyle style) {
        Cell cell = row.createCell(col);
        if (value != null) cell.setCellValue(value);
        cell.setCellStyle(style);
    }

    static void put(Row row, int col, double value, CellStyle style) {
        Cell cell = row.createCell(col);
        cell.setCellValue(value);
        cell.setCellStyle(style);
    }

    static void putDate(Row row, int col, java.time.LocalDate value, CellStyle style) {
        Cell cell = row.createCell(col);
        if (value != null) cell.setCellValue(java.sql.Date.valueOf(value));
        cell.setCellStyle(style);
    }

    static void formula(Row row, int col, String formula, CellStyle style) {
        Cell cell = row.createCell(col);
        cell.setCellFormula(formula);
        cell.setCellStyle(style);
    }

    static byte[] toBytes(XSSFWorkbook wb) throws IOException {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        wb.write(out);
        return out.toByteArray();
    }

    /** The handful of cell styles both reports use. */
    static final class Styles {
        final CellStyle title, subtitle, header, text, number, money, date, totalLabel, totalMoney, center, noBorder;

        Styles(XSSFWorkbook wb) {
            CreationHelper helper = wb.getCreationHelper();
            Font bold = wb.createFont();
            bold.setBold(true);
            Font big = wb.createFont();
            big.setBold(true);
            big.setFontHeightInPoints((short) 14);

            title = base(wb, big, false);
            title.setAlignment(HorizontalAlignment.CENTER);
            subtitle = base(wb, bold, false);
            subtitle.setAlignment(HorizontalAlignment.CENTER);

            header = base(wb, bold, true);
            header.setAlignment(HorizontalAlignment.CENTER);
            header.setVerticalAlignment(VerticalAlignment.CENTER);
            header.setWrapText(true);
            header.setFillForegroundColor(IndexedColors.LIGHT_GREEN.getIndex());
            header.setFillPattern(FillPatternType.SOLID_FOREGROUND);

            text = base(wb, null, true);
            noBorder = base(wb, bold, false);
            center = base(wb, null, true);
            center.setAlignment(HorizontalAlignment.CENTER);
            number = base(wb, null, true);
            number.setDataFormat(helper.createDataFormat().getFormat("0.##"));
            money = base(wb, null, true);
            money.setDataFormat(helper.createDataFormat().getFormat("#,##0.00"));
            date = base(wb, null, true);
            date.setDataFormat(helper.createDataFormat().getFormat("dd/mm/yyyy"));
            totalLabel = base(wb, bold, true);
            totalMoney = base(wb, bold, true);
            totalMoney.setDataFormat(helper.createDataFormat().getFormat("#,##0.00"));
        }

        private static CellStyle base(XSSFWorkbook wb, Font font, boolean border) {
            CellStyle style = wb.createCellStyle();
            if (font != null) style.setFont(font);
            if (border) {
                style.setBorderTop(BorderStyle.THIN);
                style.setBorderBottom(BorderStyle.THIN);
                style.setBorderLeft(BorderStyle.THIN);
                style.setBorderRight(BorderStyle.THIN);
            }
            return style;
        }
    }
}
