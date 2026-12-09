package com.deere.hrms.payroll.report;

import com.deere.hrms.payroll.report.BankSalaryService.Line;
import com.deere.hrms.payroll.report.BankSalaryService.Sheet;
import com.deere.hrms.payroll.report.SalaryStatementWriter.Styles;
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
import org.apache.poi.ss.usermodel.CellStyle;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.util.CellRangeAddress;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import java.awt.Color;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.UncheckedIOException;
import java.text.NumberFormat;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.Locale;

/** The bank salary list as an Excel file or a PDF, with the same columns as the existing salary sheet. */
public final class BankSalaryWriter {

    private BankSalaryWriter() {}

    private static final String[] HEADERS = {"Sl.No", "Name of Employees", "Bank name", "Account number",
            "IFSC details", "Salary to be paid"};

    public static byte[] excel(Sheet data) {
        try (XSSFWorkbook wb = new XSSFWorkbook()) {
            org.apache.poi.ss.usermodel.Sheet sheet = wb.createSheet("Bank Salary");
            Styles s = new Styles(wb);
            CellStyle wholeMoney = wb.createCellStyle();
            wholeMoney.cloneStyleFrom(s.money);
            wholeMoney.setDataFormat(wb.getCreationHelper().createDataFormat().getFormat("#,##0"));
            CellStyle wholeTotal = wb.createCellStyle();
            wholeTotal.cloneStyleFrom(s.totalMoney);
            wholeTotal.setDataFormat(wb.getCreationHelper().createDataFormat().getFormat("#,##0"));

            int last = HEADERS.length - 1;
            int rowIndex = 0;
            Row titleRow = sheet.createRow(rowIndex);
            SalaryStatementWriter.put(titleRow, 0, data.title(), s.title);
            sheet.addMergedRegion(new CellRangeAddress(rowIndex, rowIndex, 0, last));
            rowIndex++;
            if (data.cluster() != null) {
                Row clusterRow = sheet.createRow(rowIndex);
                SalaryStatementWriter.put(clusterRow, 0, "CLUSTER: " + data.cluster().toUpperCase(Locale.ROOT), s.subtitle);
                sheet.addMergedRegion(new CellRangeAddress(rowIndex, rowIndex, 0, last));
                rowIndex++;
            }

            Row header = sheet.createRow(rowIndex);
            header.setHeightInPoints(22);
            for (int c = 0; c < HEADERS.length; c++) SalaryStatementWriter.put(header, c, HEADERS[c], s.header);
            int headerRow = rowIndex;
            rowIndex++;

            for (Line l : data.lines()) {
                Row row = sheet.createRow(rowIndex++);
                SalaryStatementWriter.put(row, 0, l.slNo(), s.center);
                SalaryStatementWriter.put(row, 1, l.name(), s.text);
                SalaryStatementWriter.put(row, 2, l.bankName(), s.text);
                SalaryStatementWriter.put(row, 3, l.accountNo(), s.text);
                SalaryStatementWriter.put(row, 4, l.ifscCode(), s.text);
                SalaryStatementWriter.put(row, 5, l.salary(), wholeMoney);
            }

            Row total = sheet.createRow(rowIndex);
            SalaryStatementWriter.put(total, 0, "", s.totalLabel);
            for (int c = 1; c < last; c++) SalaryStatementWriter.put(total, c, c == 4 ? "TOTAL" : "", s.totalLabel);
            if (data.lines().isEmpty()) {
                SalaryStatementWriter.put(total, last, 0, wholeTotal);
            } else {
                SalaryStatementWriter.formula(total, last, "SUM(F" + (headerRow + 2) + ":F" + rowIndex + ")", wholeTotal);
            }

            int[] widths = {8, 32, 30, 22, 16, 18};
            for (int c = 0; c < widths.length; c++) sheet.setColumnWidth(c, widths[c] * 256);
            sheet.createFreezePane(0, headerRow + 1);

            wb.getCreationHelper().createFormulaEvaluator().evaluateAll();
            return SalaryStatementWriter.toBytes(wb);
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }
    }

    public static byte[] pdf(Sheet data) {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        Document doc = new Document(PageSize.A4, 30, 30, 36, 36);
        try {
            PdfWriter.getInstance(doc, out);
            doc.open();
            Font title = new Font(Font.HELVETICA, 14, Font.BOLD);
            Font bold = new Font(Font.HELVETICA, 9, Font.BOLD);
            Font normal = new Font(Font.HELVETICA, 9, Font.NORMAL);
            Font small = new Font(Font.HELVETICA, 8, Font.ITALIC, Color.GRAY);

            Paragraph head = new Paragraph(data.title(), title);
            head.setAlignment(Element.ALIGN_CENTER);
            head.setSpacingAfter(data.cluster() == null ? 12 : 2);
            doc.add(head);
            if (data.cluster() != null) {
                Paragraph cluster = new Paragraph("CLUSTER: " + data.cluster().toUpperCase(Locale.ROOT), bold);
                cluster.setAlignment(Element.ALIGN_CENTER);
                cluster.setSpacingAfter(12);
                doc.add(cluster);
            }

            PdfPTable table = new PdfPTable(new float[]{6, 27, 22, 20, 14, 14});
            table.setWidthPercentage(100);
            table.setHeaderRows(1);
            for (String h : HEADERS) {
                PdfPCell cell = cell(h, bold, Element.ALIGN_CENTER);
                cell.setBackgroundColor(new Color(0xE0, 0xE0, 0xE0));
                table.addCell(cell);
            }
            NumberFormat inr = NumberFormat.getIntegerInstance(new Locale("en", "IN"));
            for (Line l : data.lines()) {
                table.addCell(cell(String.valueOf(l.slNo()), normal, Element.ALIGN_CENTER));
                table.addCell(cell(l.name(), normal, Element.ALIGN_LEFT));
                table.addCell(cell(l.bankName(), normal, Element.ALIGN_LEFT));
                table.addCell(cell(l.accountNo(), normal, Element.ALIGN_LEFT));
                table.addCell(cell(l.ifscCode(), normal, Element.ALIGN_LEFT));
                table.addCell(cell(inr.format(l.salary()), normal, Element.ALIGN_RIGHT));
            }
            PdfPCell totalLabel = cell("TOTAL", bold, Element.ALIGN_RIGHT);
            totalLabel.setColspan(5);
            table.addCell(totalLabel);
            table.addCell(cell(inr.format(data.total()), bold, Element.ALIGN_RIGHT));
            doc.add(table);

            Paragraph note = new Paragraph("Generated on "
                    + LocalDate.now().format(DateTimeFormatter.ofPattern("dd-MM-yyyy")) + " from attendance and payroll data.", small);
            note.setSpacingBefore(10);
            doc.add(note);
        } catch (DocumentException e) {
            throw new IllegalStateException("Could not create the PDF", e);
        } finally {
            doc.close();
        }
        return out.toByteArray();
    }

    private static PdfPCell cell(String text, Font font, int align) {
        PdfPCell cell = new PdfPCell(new Phrase(text == null ? "" : text, font));
        cell.setHorizontalAlignment(align);
        cell.setPadding(4);
        return cell;
    }
}
