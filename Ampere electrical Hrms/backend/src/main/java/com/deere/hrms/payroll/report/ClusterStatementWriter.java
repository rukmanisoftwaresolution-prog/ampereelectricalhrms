package com.deere.hrms.payroll.report;

import com.deere.hrms.payroll.report.SalaryStatementWriter.Styles;
import com.deere.hrms.payroll.report.WageData.Period;
import com.deere.hrms.payroll.report.WageData.WageRow;
import org.apache.poi.ss.usermodel.CellStyle;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.util.CellRangeAddress;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.time.LocalDate;
import java.time.format.TextStyle;
import java.util.List;
import java.util.Locale;

import static com.deere.hrms.payroll.report.SalaryStatementWriter.formula;
import static com.deere.hrms.payroll.report.SalaryStatementWriter.put;
import static com.deere.hrms.payroll.report.SalaryStatementWriter.putDate;
import static com.deere.hrms.payroll.report.SalaryStatementWriter.ref;

/**
 * Cluster salary statement, laid out like the "CL-III WAGES" sheet: the monthly Salary Statement columns, then
 * Per day / Salary / Difference / Fixed take-home / Revised fixed beside In hand, the employer's share, and
 * Age and Gross x 12 at the end.
 *
 * <p>Where an employee has a fixed take-home, Other Allow is worked out so that In hand equals their revised
 * fixed amount for the days present (what the sheet does by typing a balancing sum). Without one, Other Allow is 0.
 * Every amount is a live Excel formula and the totals cover every row.
 */
public final class ClusterStatementWriter {

    private ClusterStatementWriter() {}

    private static final int SL = 0, NAME = 1, ESIC = 2, UAN = 3, DESIGNATION = 4, CATEGORY = 5, LOCATION = 6,
            DOJ = 7, DOB = 8, WORKING_DAYS = 9, PRESENT = 10, ABSENT = 11, WO = 12, OT_DAYS = 13, EARN_LEAVES = 14,
            WAGE = 15, BASIC = 16, DA = 17, BASIC_DA = 18, EARNED = 19, HRA = 20, OT_AMT = 21, CONVEYANCE = 22,
            EARNED_CONV = 23, OTHER = 24, EARNED_OTHER = 25, LEAVE_AMT = 26, BONUS = 27, ARREAR = 28, GROSS = 29,
            PF = 30, ESIC_DED = 31, MLWF = 32, PT = 33, ADVANCE = 34, TOTAL_DED = 35, IN_HAND = 36,
            PER_DAY = 37, SALARY = 38, DIFF = 39, FIXED = 40, REVISED = 41,
            ER_PF = 42, ER_ESIC = 43, ER_MLWF = 44, CTC = 45, CTC_TOTAL = 46, AGE = 47, ANNUAL = 48;

    private static final String[] HEADERS = {
            "Sl", "Name", "ESIC", "UAN", "Designation", "Category", "Location", "D.O.J", "DOB",
            "Total Working Days", "Total Present Days", "Absent Days", "WO", "OT days", "Earn Leaves",
            "Per day Wages", "Basic", "DA", "Basic+DA", "Earned B+D", "HRA 5%", "OT Amt", "Conveyance",
            "Earned Con", "Other Allow", "Earn Allow", "Leave Amount", "Bonus", "Arrear", "Gross",
            "PF", "ESIC", "MLWF", "PT", "Advance", "Total Ded", "In hand",
            "Per day", "Salary", "Difference", "Fixed take-home", "Revised fixed",
            "Employer PF", "Employer ESIC", "Employer MLWF", "CTC", "Total CTC+Leave+Bonus", "Age", "Gross x 12"};

    /** revisedIncreasePerDay is added to the fixed take-home for every working day to give the revised fixed amount. */
    public static byte[] write(String company, String locationName, Period period, List<WageRow> rows,
                               double revisedIncreasePerDay) {
        try (XSSFWorkbook wb = new XSSFWorkbook()) {
            Sheet sheet = wb.createSheet("Cluster Statement");
            Styles s = new Styles(wb);
            int last = HEADERS.length - 1;

            String month = period.from().getMonth().getDisplayName(TextStyle.FULL, Locale.ENGLISH).toUpperCase();
            title(sheet, 1, company, last, s.title);
            title(sheet, 2, (locationName == null ? "ALL LOCATIONS" : locationName.toUpperCase())
                    + " STAFF SALARY STATEMENT FOR THE MONTH OF " + month + "-" + period.from().getYear() % 100,
                    last, s.subtitle);

            Row header = sheet.createRow(3);
            header.setHeightInPoints(34);
            for (int c = 0; c < HEADERS.length; c++) put(header, c, HEADERS[c], s.header);
            put(header, REVISED, "Revised fixed (+" + trim(revisedIncreasePerDay) + "/day)", s.header);

            int first = 4;
            int n = first;
            LocalDate today = LocalDate.now();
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
                put(row, WORKING_DAYS, SalaryStatementWriter.workingDays(r), s.number);
                put(row, PRESENT, r.presentUnits(), s.number);
                formula(row, ABSENT, ref(WORKING_DAYS, n) + "-" + ref(PRESENT, n), s.number);
                put(row, WO, SalaryStatementWriter.sundays(r), s.number);
                put(row, OT_DAYS, r.overtimeUnits(), s.number);
                put(row, EARN_LEAVES, 0, s.number);
                put(row, WAGE, r.dailyWage().doubleValue(), s.number);
                formula(row, BASIC, ref(WAGE, n) + "*" + ref(PRESENT, n), s.money);
                put(row, DA, 0, s.money);
                formula(row, BASIC_DA, ref(BASIC, n) + "+" + ref(DA, n), s.money);
                formula(row, EARNED, "ROUND(" + ref(BASIC_DA, n) + ",0)", s.money);
                put(row, HRA, 0, s.money);
                formula(row, OT_AMT, "ROUND(" + ref(BASIC_DA, n) + "/26*" + ref(OT_DAYS, n) + "*2,0)", s.money);
                put(row, CONVEYANCE, 0, s.money);
                formula(row, EARNED_CONV, "IF(" + ref(WORKING_DAYS, n) + "=0,0,ROUND(" + ref(CONVEYANCE, n) + "/"
                        + ref(WORKING_DAYS, n) + "*" + ref(PRESENT, n) + ",0))", s.money);

                // Other Allow balances In hand to the Salary column; it needs the deductions, which depend only
                // on Earned B+D, so there is no circular reference.
                String earnedParts = String.join("+", ref(EARNED, n), ref(HRA, n), ref(OT_AMT, n),
                        ref(EARNED_CONV, n), ref(BONUS, n), ref(ARREAR, n));
                formula(row, OTHER, "IF(" + ref(FIXED, n) + "=0,0,ROUND(MAX(0," + ref(SALARY, n) + "+"
                        + ref(TOTAL_DED, n) + "-(" + earnedParts + ")),0))", s.money);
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

                if (r.fixedTakeHome() == null) {
                    put(row, FIXED, 0, s.money);
                } else {
                    put(row, FIXED, r.fixedTakeHome().doubleValue(), s.money);
                }
                formula(row, REVISED, "IF(" + ref(FIXED, n) + "=0,0," + ref(FIXED, n) + "+" + ref(WORKING_DAYS, n)
                        + "*" + trim(revisedIncreasePerDay) + ")", s.money);
                formula(row, PER_DAY, "IF(" + ref(WORKING_DAYS, n) + "=0,0," + ref(REVISED, n) + "/"
                        + ref(WORKING_DAYS, n) + ")", s.money);
                formula(row, SALARY, ref(PER_DAY, n) + "*" + ref(PRESENT, n), s.money);
                formula(row, DIFF, "IF(" + ref(FIXED, n) + "=0,0," + ref(SALARY, n) + "-" + ref(IN_HAND, n) + ")", s.money);

                formula(row, ER_PF, "IF(" + ref(EARNED, n) + "<=25000," + ref(EARNED, n) + "*0.12,1941)", s.money);
                formula(row, ER_ESIC, "IF(" + ref(EARNED, n) + "<=21000,ROUNDUP(" + ref(EARNED, n) + "*0.0325,0),0)", s.money);
                put(row, ER_MLWF, 0, s.money);
                formula(row, CTC, String.join("+", ref(GROSS, n), ref(ER_PF, n), ref(ER_ESIC, n), ref(ER_MLWF, n)), s.money);
                formula(row, CTC_TOTAL, ref(CTC, n) + "+" + ref(LEAVE_AMT, n) + "+" + ref(BONUS, n), s.money);
                put(row, AGE, age(r.dateOfBirth(), today), s.text);
                formula(row, ANNUAL, ref(GROSS, n) + "*12", s.money);
            }

            int total = n + 1; // Excel row number of the totals line
            Row totals = sheet.createRow(total - 1);
            put(totals, SL, "TOTAL", s.totalLabel);
            for (int c = WORKING_DAYS; c <= last; c++) {
                if (c == WAGE || c == PER_DAY || c == AGE) {
                    put(totals, c, "", s.totalLabel);
                } else if (rows.isEmpty()) {
                    put(totals, c, 0, s.totalMoney);
                } else {
                    formula(totals, c, "SUM(" + ref(c, first + 1) + ":" + ref(c, n) + ")", s.totalMoney);
                }
            }

            // Service charge on the employer's cost, as in the Salary Statement.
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
                sheet.setColumnWidth(c, c == NAME ? 28 * 256 : c == DESIGNATION ? 20 * 256
                        : c == UAN || c == ESIC ? 16 * 256 : c == AGE ? 20 * 256 : c == REVISED ? 18 * 256 : 12 * 256);
            }
            sheet.createFreezePane(2, 4);

            wb.getCreationHelper().createFormulaEvaluator().evaluateAll();
            return SalaryStatementWriter.toBytes(wb);
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }
    }

    /** "24 Years, 3 Months" as of today, or empty when the date of birth is not recorded. */
    static String age(LocalDate dateOfBirth, LocalDate today) {
        if (dateOfBirth == null || dateOfBirth.isAfter(today)) return "";
        java.time.Period p = java.time.Period.between(dateOfBirth, today);
        return p.getYears() + " Years, " + p.getMonths() + " Months";
    }

    private static String trim(double v) {
        return v == Math.rint(v) ? String.valueOf((long) v) : String.valueOf(v);
    }

    private static void title(Sheet sheet, int rowIndex, String text, int lastCol, CellStyle style) {
        Row row = sheet.createRow(rowIndex);
        put(row, 0, text, style);
        sheet.addMergedRegion(new CellRangeAddress(rowIndex, rowIndex, 0, lastCol));
    }
}
