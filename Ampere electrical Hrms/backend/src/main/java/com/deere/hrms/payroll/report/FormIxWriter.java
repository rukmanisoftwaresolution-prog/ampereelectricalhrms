package com.deere.hrms.payroll.report;

import com.deere.hrms.payroll.report.SalaryStatementWriter.Styles;
import com.deere.hrms.payroll.report.WageData.Day;
import com.deere.hrms.payroll.report.WageData.Period;
import com.deere.hrms.payroll.report.WageData.WageRow;
import org.apache.poi.ss.usermodel.CellStyle;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.util.CellRangeAddress;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.time.format.DateTimeFormatter;
import java.util.List;

import static com.deere.hrms.payroll.report.SalaryStatementWriter.formula;
import static com.deere.hrms.payroll.report.SalaryStatementWriter.put;
import static com.deere.hrms.payroll.report.SalaryStatementWriter.putDate;
import static com.deere.hrms.payroll.report.SalaryStatementWriter.ref;

/**
 * FORM IX, the register of wages cum muster roll required under the Odisha Contract Labour rules.
 * Each employee takes two rows: "Normal" with the day-by-day attendance and "O. T." with the days worked
 * on a weekly off or holiday. Amounts are live Excel formulas.
 */
public final class FormIxWriter {

    private FormIxWriter() {}

    private static final DateTimeFormatter DMY = DateTimeFormatter.ofPattern("dd-MM-yyyy");
    private static final int LABEL = 11;      // "Normal" / "O. T."
    private static final int DAY_START = 12;  // first daily attendance column

    private static final String[] PERSON = {
            "Sl. No.", "Sl. No. in Register of workmen employed by contractor", "EIP ID / WISA ID",
            "Name of employees", "Father/Husband Name", "Sex M/F", "Designation / Nature of work",
            "Date of Birth/ Age", "Date of joining", "PF No. / UAN No.", "ESIC NO."};

    public static byte[] write(String company, String locationName, Period period, List<WageRow> rows) {
        try (XSSFWorkbook wb = new XSSFWorkbook()) {
            Sheet sheet = wb.createSheet("Form IX");
            Styles s = new Styles(wb);
            int n = period.days();
            // Columns after the daily attendance
            int basic = DAY_START + n, sunday = basic + 1, holidays = basic + 2, totalDays = basic + 3,
                    rate = basic + 4, basicEarned = basic + 5, bonus = basic + 6, conveyance = basic + 7,
                    hra = basic + 8, other = basic + 9, otWages = basic + 10, gross = basic + 11,
                    esi = basic + 12, advance = basic + 13, otherRecovery = basic + 14, epf = basic + 15,
                    totalRecovery = basic + 16, net = basic + 17, petrol = basic + 18, payable = basic + 19,
                    erEsi = basic + 20, erPf = basic + 21, cost = basic + 22, place = basic + 23,
                    paidOn = basic + 24, signature = basic + 25, bankAc = basic + 26, ifsc = basic + 27,
                    bank = basic + 28;
            int lastCol = bank;

            titleRow(sheet, 0, "FORM IX", lastCol, s.title);
            titleRow(sheet, 1, "[See Rule 78(2) (a) Under Odisha C.L. (R&A) Rules, 1975)", lastCol, s.subtitle);
            titleRow(sheet, 2, "REGISTER OF WAGES CUM MUSTER ROLL", lastCol, s.title);
            put(sheet.createRow(3), 0, "Name and address of contractor : " + company, s.noBorder);
            put(sheet.getRow(3), DAY_START, "Wage Period: MONTHLY", s.noBorder);
            put(sheet.createRow(4), DAY_START, "From " + period.from().format(DMY) + " To " + period.to().format(DMY),
                    s.noBorder);
            put(sheet.createRow(5), 0, "Nature and Location of Work: "
                    + (locationName == null ? "All locations" : locationName), s.noBorder);
            put(sheet.createRow(7), DAY_START, "Name and Address of Principal Employer:", s.noBorder);

            Row group = sheet.createRow(9);
            Row sub = sheet.createRow(10);
            group.setHeightInPoints(34);
            sub.setHeightInPoints(48);
            for (int c = 0; c < PERSON.length; c++) single(sheet, group, sub, c, PERSON[c], s.header);
            single(sheet, group, sub, LABEL, "", s.header);
            groupOf(sheet, group, DAY_START, basic - 1, "DAILY ATTENDANCE UNITS WORKED", s.header);
            for (int i = 0; i < n; i++) {
                put(sub, DAY_START + i, period.from().plusDays(i).getDayOfMonth(), s.header);
            }
            groupOf(sheet, group, basic, totalDays, "Total Attendance Units Of Work Done", s.header);
            put(sub, basic, "No. of Basic days", s.header);
            put(sub, sunday, "Sunday", s.header);
            put(sub, holidays, "Holidays", s.header);
            put(sub, totalDays, "Total Days", s.header);
            groupOf(sheet, group, rate, gross, "Amount of wages Earned Rs.", s.header);
            String[] earned = {"Basic + DA Wages Rs.", "Basic Wages Earned Rs.", "Bonus (8.33%) (D=B*8.33%) Rs.",
                    "Conveyance Allowance", "HRA", "Other Allowance Rs.", "OT Wages Earned Rs.", "Total Gross Wage Rs."};
            for (int i = 0; i < earned.length; i++) put(sub, rate + i, earned[i], s.header);
            groupOf(sheet, group, esi, totalRecovery, "Deductions, if any (indicate nature) Rs.", s.header);
            String[] deductions = {"ESI 0.75% Rs.", "Advance Recovery Rs.", "Other Recovery Rs.", "EPF 12% Rs.",
                    "Total Recovery Rs."};
            for (int i = 0; i < deductions.length; i++) put(sub, esi + i, deductions[i], s.header);
            single(sheet, group, sub, net, "Net Payble Rs.", s.header);
            single(sheet, group, sub, petrol, "Petrol Expenses", s.header);
            single(sheet, group, sub, payable, "Total payble Rs.", s.header);
            groupOf(sheet, group, erEsi, erPf, "Employer Share", s.header);
            put(sub, erEsi, "ESI 3.25% Rs.", s.header);
            put(sub, erPf, "PF 13% Rs.", s.header);
            single(sheet, group, sub, cost, "Cost To Contractor", s.header);
            single(sheet, group, sub, place, "Place of Payment", s.header);
            single(sheet, group, sub, paidOn, "Time and date of payment", s.header);
            single(sheet, group, sub, signature, "Signature Or Thumb Impression", s.header);
            single(sheet, group, sub, bankAc, "Bank Account No", s.header);
            single(sheet, group, sub, ifsc, "IFSC CODE", s.header);
            single(sheet, group, sub, bank, "Bank Name", s.header);

            int serial = 0;
            int excelRow = 12; // Excel row number (1-based) of the next employee's "Normal" row
            for (WageRow r : rows) {
                serial++;
                Row normal = sheet.createRow(excelRow - 1);
                Row ot = sheet.createRow(excelRow);
                int a = excelRow;
                int b = excelRow + 1;

                put(normal, 0, serial, s.center);
                put(normal, 1, serial, s.center);
                put(normal, 2, r.employeeCode(), s.text);
                put(normal, 3, r.name(), s.text);
                put(normal, 4, r.fatherName(), s.text);
                put(normal, 5, r.sex(), s.center);
                put(normal, 6, r.designation(), s.text);
                put(normal, 7, r.dateOfBirth() == null ? "" : r.dateOfBirth().format(DateTimeFormatter.ofPattern("dd/MM/yyyy")), s.text);
                putDate(normal, 8, r.dateOfJoining(), s.date);
                put(normal, 9, r.uan(), s.text);
                put(normal, 10, r.esic(), s.text);
                put(normal, LABEL, "Normal", s.text);
                put(ot, LABEL, "O. T.", s.text);
                for (int c = 0; c <= 10; c++) {
                    if (ot.getCell(c) == null) put(ot, c, "", s.text);
                    sheet.addMergedRegion(new CellRangeAddress(a - 1, b - 1, c, c));
                }

                for (int i = 0; i < n; i++) {
                    Day d = r.days().get(i);
                    put(normal, DAY_START + i, d.code(), s.center);
                    if (d.overtimeUnits() > 0) put(ot, DAY_START + i, d.overtimeUnits(), s.center);
                    else put(ot, DAY_START + i, "", s.center);
                }
                String dayRange = ref(DAY_START, b) + ":" + ref(basic - 1, b);

                put(normal, basic, r.presentUnits(), s.number);
                put(normal, sunday, r.weeklyOffs(), s.number);
                put(normal, holidays, r.holidays(), s.number);
                formula(normal, totalDays, "SUM(" + ref(basic, a) + ":" + ref(holidays, a) + ")", s.number);
                formula(ot, totalDays, "SUM(" + dayRange + ")", s.number);
                for (int c = basic; c < totalDays; c++) put(ot, c, "", s.text);

                put(normal, rate, r.dailyWage().doubleValue(), s.money);
                formula(normal, basicEarned, ref(rate, a) + "*" + ref(basic, a), s.money);
                formula(normal, bonus, ref(basicEarned, a) + "*0.0833", s.money);
                put(normal, conveyance, 0, s.money);
                put(normal, hra, 0, s.money);
                put(normal, other, 0, s.money);
                formula(normal, otWages, ref(rate, a) + "*" + ref(totalDays, b), s.money);
                formula(normal, gross, "SUM(" + ref(basicEarned, a) + ":" + ref(otWages, b) + ")", s.money);
                formula(normal, esi, "IF(" + ref(gross, a) + ">21000,0,ROUNDUP(" + ref(gross, a) + "*0.0075,0))", s.money);
                put(normal, advance, 0, s.money);
                put(normal, otherRecovery, 0, s.money);
                formula(normal, epf, ref(basicEarned, a) + "*0.12", s.money);
                formula(normal, totalRecovery, String.join("+", ref(esi, a), ref(advance, a),
                        ref(otherRecovery, a), ref(epf, a)), s.money);
                formula(normal, net, "ROUND(" + ref(gross, a) + "-" + ref(totalRecovery, a) + ",0)", s.money);
                put(normal, petrol, 0, s.money);
                formula(normal, payable, "ROUND(" + ref(net, a) + "+" + ref(petrol, a) + ",0)", s.money);
                formula(normal, erEsi, "IF(" + ref(gross, a) + ">21000,0,ROUNDUP(" + ref(gross, a) + "*0.0325,0))", s.money);
                formula(normal, erPf, ref(basicEarned, a) + "*0.13", s.money);
                formula(normal, cost, String.join("+", ref(net, a), ref(esi, a), ref(epf, a), ref(erEsi, a),
                        ref(erPf, a)), s.money);
                put(normal, place, "", s.text);
                put(normal, paidOn, "", s.text);
                put(normal, signature, "", s.text);
                put(normal, bankAc, r.bankAccountNo(), s.text);
                put(normal, ifsc, r.ifscCode(), s.text);
                put(normal, bank, r.bankName(), s.text);
                for (int c = rate; c <= lastCol; c++) {
                    put(ot, c, "", s.text);
                    sheet.addMergedRegion(new CellRangeAddress(a - 1, b - 1, c, c));
                }
                excelRow += 2;
            }

            Row totals = sheet.createRow(excelRow - 1);
            put(totals, 0, "TOTAL", s.totalLabel);
            for (int c : new int[]{basicEarned, bonus, conveyance, hra, other, otWages, gross, esi, advance,
                    otherRecovery, epf, totalRecovery, net, petrol, payable, erEsi, erPf, cost}) {
                if (rows.isEmpty()) put(totals, c, 0, s.totalMoney);
                else formula(totals, c, "SUM(" + ref(c, 12) + ":" + ref(c, excelRow - 1) + ")", s.totalMoney);
            }

            for (int c = 0; c <= lastCol; c++) {
                int width = c == 3 || c == 4 ? 26 : c == 6 ? 22 : c == 9 || c == 10 || c == bankAc ? 16
                        : c >= DAY_START && c < basic ? 5 : c >= basic ? 13 : 12;
                sheet.setColumnWidth(c, width * 256);
            }
            sheet.createFreezePane(4, 11);

            wb.getCreationHelper().createFormulaEvaluator().evaluateAll();
            return SalaryStatementWriter.toBytes(wb);
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }
    }

    private static void titleRow(Sheet sheet, int rowIndex, String text, int lastCol, CellStyle style) {
        put(sheet.createRow(rowIndex), 0, text, style);
        sheet.addMergedRegion(new CellRangeAddress(rowIndex, rowIndex, 0, lastCol));
    }

    /** A header that spans both header rows. */
    private static void single(Sheet sheet, Row group, Row sub, int col, String text, CellStyle style) {
        put(group, col, text, style);
        put(sub, col, "", style);
        sheet.addMergedRegion(new CellRangeAddress(group.getRowNum(), sub.getRowNum(), col, col));
    }

    /** A header in the top row that spans several columns; the sub headers go underneath. */
    private static void groupOf(Sheet sheet, Row group, int from, int to, String text, CellStyle style) {
        put(group, from, text, style);
        for (int c = from + 1; c <= to; c++) put(group, c, "", style);
        if (to > from) sheet.addMergedRegion(new CellRangeAddress(group.getRowNum(), group.getRowNum(), from, to));
    }
}
