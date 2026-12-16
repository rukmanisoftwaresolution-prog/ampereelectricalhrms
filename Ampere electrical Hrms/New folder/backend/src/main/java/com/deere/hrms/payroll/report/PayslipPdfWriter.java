package com.deere.hrms.payroll.report;

import com.deere.hrms.payroll.report.WageData.Period;
import com.deere.hrms.payroll.report.WageData.WageRow;
import com.lowagie.text.Document;
import com.lowagie.text.DocumentException;
import com.lowagie.text.Element;
import com.lowagie.text.Font;
import com.lowagie.text.PageSize;
import com.lowagie.text.Paragraph;
import com.lowagie.text.Phrase;
import com.lowagie.text.pdf.PdfPCell;
import com.lowagie.text.pdf.PdfPTable;
import com.lowagie.text.pdf.PdfWriter;

import java.awt.Color;
import java.io.ByteArrayOutputStream;
import java.time.format.DateTimeFormatter;
import java.time.format.TextStyle;
import java.util.Locale;

/** A single employee's payslip for a calendar month, using the same rules as the Salary Statement. */
public final class PayslipPdfWriter {

    private PayslipPdfWriter() {}

    /** The money figures of one payslip, in whole rupees except PF. */
    public record Figures(int workingDays, double present, double absent, int weeklyOffs, double overtimeDays,
                          double rate, long basic, long overtime, long bonus, long gross,
                          double pf, long esic, double totalDeductions, long net) {}

    public static Figures figures(WageRow r) {
        int working = SalaryStatementWriter.workingDays(r);
        double rate = r.dailyWage().doubleValue();
        long earned = Math.round(rate * r.presentUnits());
        long overtime = Math.round(earned / 26.0 * r.overtimeUnits() * 2);
        long bonus = Math.round(earned * 0.0833);
        long gross = earned + overtime + bonus;
        double pf = earned <= 25000 ? earned * 0.12 : 1941;
        long esic = earned <= 21000 ? Math.round(earned * 0.0075) : 0;
        double deductions = pf + esic;
        return new Figures(working, r.presentUnits(), working - r.presentUnits(), SalaryStatementWriter.sundays(r),
                r.overtimeUnits(), rate, earned, overtime, bonus, gross, pf, esic, deductions,
                Math.round(gross - deductions));
    }

    public static byte[] write(String company, Period period, WageRow r) {
        Figures f = figures(r);
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        Document doc = new Document(PageSize.A4, 40, 40, 40, 40);
        try {
            PdfWriter.getInstance(doc, out);
            doc.open();
            Font title = new Font(Font.HELVETICA, 16, Font.BOLD);
            Font bold = new Font(Font.HELVETICA, 10, Font.BOLD);
            Font normal = new Font(Font.HELVETICA, 10, Font.NORMAL);
            Font small = new Font(Font.HELVETICA, 8, Font.ITALIC, Color.GRAY);

            Paragraph head = new Paragraph(company, title);
            head.setAlignment(Element.ALIGN_CENTER);
            doc.add(head);
            Paragraph sub = new Paragraph("PAYSLIP FOR THE MONTH OF "
                    + period.from().getMonth().getDisplayName(TextStyle.FULL, Locale.ENGLISH).toUpperCase()
                    + " " + period.from().getYear(), bold);
            sub.setAlignment(Element.ALIGN_CENTER);
            sub.setSpacingAfter(12);
            doc.add(sub);

            PdfPTable info = new PdfPTable(4);
            info.setWidthPercentage(100);
            info.setWidths(new float[]{1.2f, 2f, 1.2f, 2f});
            DateTimeFormatter dmy = DateTimeFormatter.ofPattern("dd-MM-yyyy");
            row(info, "Employee ID", r.employeeCode(), "Name", r.name(), bold, normal);
            row(info, "Designation", r.designation(), "Location", r.location(), bold, normal);
            row(info, "Date of joining", r.dateOfJoining().format(dmy), "Category", r.category(), bold, normal);
            row(info, "UAN", r.uan(), "ESIC No", r.esic(), bold, normal);
            row(info, "Bank A/c", r.bankAccountNo(), "IFSC", r.ifscCode(), bold, normal);
            info.setSpacingAfter(12);
            doc.add(info);

            PdfPTable days = new PdfPTable(5);
            days.setWidthPercentage(100);
            for (String h : new String[]{"Working days", "Present days", "Absent days", "Weekly offs", "OT days"}) {
                cell(days, h, bold, Element.ALIGN_CENTER, true);
            }
            for (double v : new double[]{f.workingDays(), f.present(), f.absent(), f.weeklyOffs(), f.overtimeDays()}) {
                cell(days, num(v), normal, Element.ALIGN_CENTER, false);
            }
            days.setSpacingAfter(12);
            doc.add(days);

            PdfPTable pay = new PdfPTable(4);
            pay.setWidthPercentage(100);
            pay.setWidths(new float[]{2.2f, 1f, 2.2f, 1f});
            cell(pay, "Earnings", bold, Element.ALIGN_LEFT, true);
            cell(pay, "Amount (Rs.)", bold, Element.ALIGN_RIGHT, true);
            cell(pay, "Deductions", bold, Element.ALIGN_LEFT, true);
            cell(pay, "Amount (Rs.)", bold, Element.ALIGN_RIGHT, true);
            line(pay, "Basic (" + num(f.rate()) + " x " + num(f.present()) + " days)", money(f.basic()),
                    "Provident Fund (12%)", money(f.pf()), normal);
            line(pay, "Overtime", money(f.overtime()), "ESIC (0.75%)", money(f.esic()), normal);
            line(pay, "Bonus (8.33%)", money(f.bonus()), "", "", normal);
            line(pay, "Gross earnings", money(f.gross()), "Total deductions", money(f.totalDeductions()), bold);
            doc.add(pay);

            Paragraph net = new Paragraph("Net pay: Rs. " + money(f.net()), new Font(Font.HELVETICA, 13, Font.BOLD));
            net.setSpacingBefore(14);
            doc.add(net);
            Paragraph note = new Paragraph("This is a computer generated payslip. It is based on the attendance "
                    + "recorded for the month; allowances and recoveries entered by the payroll team are not shown.", small);
            note.setSpacingBefore(18);
            doc.add(note);
            doc.close();
        } catch (DocumentException e) {
            throw new IllegalStateException("Could not create the payslip", e);
        }
        return out.toByteArray();
    }

    private static void row(PdfPTable t, String l1, String v1, String l2, String v2, Font bold, Font normal) {
        cell(t, l1, bold, Element.ALIGN_LEFT, false);
        cell(t, v1 == null ? "" : v1, normal, Element.ALIGN_LEFT, false);
        cell(t, l2, bold, Element.ALIGN_LEFT, false);
        cell(t, v2 == null ? "" : v2, normal, Element.ALIGN_LEFT, false);
    }

    private static void line(PdfPTable t, String l1, String v1, String l2, String v2, Font font) {
        cell(t, l1, font, Element.ALIGN_LEFT, false);
        cell(t, v1, font, Element.ALIGN_RIGHT, false);
        cell(t, l2, font, Element.ALIGN_LEFT, false);
        cell(t, v2, font, Element.ALIGN_RIGHT, false);
    }

    private static void cell(PdfPTable t, String text, Font font, int align, boolean shaded) {
        PdfPCell c = new PdfPCell(new Phrase(text, font));
        c.setHorizontalAlignment(align);
        c.setPadding(5);
        if (shaded) c.setBackgroundColor(new Color(220, 237, 200));
        t.addCell(c);
    }

    private static String num(double v) {
        return v == Math.floor(v) ? String.valueOf((long) v) : String.valueOf(v);
    }

    private static String money(double v) {
        return String.format(Locale.ENGLISH, "%,.2f", v);
    }
}
