package com.deere.hrms.reports.service;

import com.deere.hrms.reports.service.ClientInvoiceService.InvoiceDto;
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
import org.apache.poi.ss.usermodel.BorderStyle;
import org.apache.poi.ss.usermodel.Cell;
import org.apache.poi.ss.usermodel.CellStyle;
import org.apache.poi.ss.usermodel.FillPatternType;
import org.apache.poi.ss.usermodel.HorizontalAlignment;
import org.apache.poi.ss.usermodel.IndexedColors;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.VerticalAlignment;
import org.apache.poi.ss.util.CellRangeAddress;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import java.awt.Color;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.UncheckedIOException;
import java.math.BigDecimal;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Locale;

/** The invoice register as an Excel file or a PDF, with the columns of the master invoice sheet. */
public final class InvoiceRegisterWriter {

    private InvoiceRegisterWriter() {}

    private static final String[] HEADERS = {"Sl no", "Invoice Date", "Invoice No", "Eway bill No", "RA bill No",
            "Bill Type", "Bill Amount without GST", "Bill Amount with GST", "Project Name", "Client Name",
            "Payment status"};
    private static final DateTimeFormatter DMY = DateTimeFormatter.ofPattern("dd/MM/yyyy");

    /** Excel format that groups digits the Indian way (1,39,99,944.00) whatever the computer's region is. */
    private static final String INR_FORMAT = "[>=10000000]##\\,##\\,##\\,##0.00;[>=100000]##\\,##\\,##0.00;##,##0.00";

    public static byte[] excel(String title, List<InvoiceDto> rows) {
        try (XSSFWorkbook wb = new XSSFWorkbook()) {
            Sheet sheet = wb.createSheet("Sale Bill");
            org.apache.poi.ss.usermodel.Font bold = wb.createFont();
            bold.setBold(true);
            org.apache.poi.ss.usermodel.Font big = wb.createFont();
            big.setBold(true);
            big.setFontHeightInPoints((short) 14);

            CellStyle titleStyle = style(wb, big, false);
            titleStyle.setAlignment(HorizontalAlignment.CENTER);
            CellStyle header = style(wb, bold, true);
            header.setAlignment(HorizontalAlignment.CENTER);
            header.setVerticalAlignment(VerticalAlignment.CENTER);
            header.setWrapText(true);
            header.setFillForegroundColor(IndexedColors.LIGHT_GREEN.getIndex());
            header.setFillPattern(FillPatternType.SOLID_FOREGROUND);
            CellStyle text = style(wb, null, true);
            CellStyle center = style(wb, null, true);
            center.setAlignment(HorizontalAlignment.CENTER);
            CellStyle money = style(wb, null, true);
            money.setDataFormat(wb.getCreationHelper().createDataFormat().getFormat(INR_FORMAT));
            CellStyle totalLabel = style(wb, bold, true);
            CellStyle totalMoney = style(wb, bold, true);
            totalMoney.setDataFormat(wb.getCreationHelper().createDataFormat().getFormat(INR_FORMAT));

            int last = HEADERS.length - 1;
            Row titleRow = sheet.createRow(0);
            put(titleRow, 0, title, titleStyle);
            sheet.addMergedRegion(new CellRangeAddress(0, 0, 0, last));

            Row head = sheet.createRow(1);
            head.setHeightInPoints(32);
            for (int c = 0; c < HEADERS.length; c++) put(head, c, HEADERS[c], header);

            int r = 2;
            for (InvoiceDto i : rows) {
                Row row = sheet.createRow(r);
                putNumber(row, 0, r - 1, center);
                put(row, 1, i.invoiceDate().format(DMY), center);
                put(row, 2, i.invoiceNo(), text);
                put(row, 3, nz(i.ewayBillNo()), text);
                put(row, 4, nz(i.raBillNo()), text);
                put(row, 5, nz(i.billType()), text);
                putNumber(row, 6, i.amountWithoutGst().doubleValue(), money);
                putNumber(row, 7, i.amountWithGst().doubleValue(), money);
                put(row, 8, nz(i.projectName()), text);
                put(row, 9, i.clientName(), text);
                put(row, 10, label(i.paymentStatus()), text);
                r++;
            }

            Row total = sheet.createRow(r);
            for (int c = 0; c <= last; c++) put(total, c, c == 5 ? "TOTAL" : "", totalLabel);
            for (int c = 6; c <= 7; c++) {
                String col = String.valueOf((char) ('A' + c));
                Cell cell = total.createCell(c);
                if (rows.isEmpty()) cell.setCellValue(0); else cell.setCellFormula("SUM(" + col + "3:" + col + r + ")");
                cell.setCellStyle(totalMoney);
            }

            int[] widths = {7, 13, 20, 16, 12, 12, 18, 18, 38, 30, 14};
            for (int c = 0; c < widths.length; c++) sheet.setColumnWidth(c, widths[c] * 256);
            sheet.createFreezePane(0, 2);

            wb.getCreationHelper().createFormulaEvaluator().evaluateAll();
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            wb.write(out);
            return out.toByteArray();
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }
    }

    public static byte[] pdf(String title, List<InvoiceDto> rows) {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        Document doc = new Document(PageSize.A4.rotate(), 24, 24, 30, 30);
        try {
            PdfWriter.getInstance(doc, out);
            doc.open();
            Font titleFont = new Font(Font.HELVETICA, 13, Font.BOLD);
            Font bold = new Font(Font.HELVETICA, 8, Font.BOLD);
            Font normal = new Font(Font.HELVETICA, 8, Font.NORMAL);

            Paragraph head = new Paragraph(title, titleFont);
            head.setAlignment(Element.ALIGN_CENTER);
            head.setSpacingAfter(10);
            doc.add(head);

            PdfPTable table = new PdfPTable(new float[]{4, 8, 12, 10, 7, 8, 11, 11, 17, 13, 8});
            table.setWidthPercentage(100);
            table.setHeaderRows(1);
            for (String h : HEADERS) {
                PdfPCell cell = cell(h, bold, Element.ALIGN_CENTER);
                cell.setBackgroundColor(new Color(0xE0, 0xE0, 0xE0));
                table.addCell(cell);
            }
            BigDecimal without = BigDecimal.ZERO;
            BigDecimal with = BigDecimal.ZERO;
            int n = 0;
            for (InvoiceDto i : rows) {
                table.addCell(cell(String.valueOf(++n), normal, Element.ALIGN_CENTER));
                table.addCell(cell(i.invoiceDate().format(DMY), normal, Element.ALIGN_CENTER));
                table.addCell(cell(i.invoiceNo(), normal, Element.ALIGN_LEFT));
                table.addCell(cell(nz(i.ewayBillNo()), normal, Element.ALIGN_LEFT));
                table.addCell(cell(nz(i.raBillNo()), normal, Element.ALIGN_LEFT));
                table.addCell(cell(nz(i.billType()), normal, Element.ALIGN_LEFT));
                table.addCell(cell(inr(i.amountWithoutGst()), normal, Element.ALIGN_RIGHT));
                table.addCell(cell(inr(i.amountWithGst()), normal, Element.ALIGN_RIGHT));
                table.addCell(cell(nz(i.projectName()), normal, Element.ALIGN_LEFT));
                table.addCell(cell(i.clientName(), normal, Element.ALIGN_LEFT));
                table.addCell(cell(label(i.paymentStatus()), normal, Element.ALIGN_LEFT));
                without = without.add(i.amountWithoutGst());
                with = with.add(i.amountWithGst());
            }
            PdfPCell totalLabel = cell("TOTAL", bold, Element.ALIGN_RIGHT);
            totalLabel.setColspan(6);
            table.addCell(totalLabel);
            table.addCell(cell(inr(without), bold, Element.ALIGN_RIGHT));
            table.addCell(cell(inr(with), bold, Element.ALIGN_RIGHT));
            PdfPCell rest = cell("", bold, Element.ALIGN_LEFT);
            rest.setColspan(3);
            table.addCell(rest);
            doc.add(table);
        } catch (DocumentException e) {
            throw new IllegalStateException("Could not create the PDF", e);
        } finally {
            doc.close();
        }
        return out.toByteArray();
    }

    /** Indian digit grouping with two decimals, e.g. 1,39,99,944.00. */
    static String inr(BigDecimal amount) {
        String plain = amount.setScale(2, java.math.RoundingMode.HALF_UP).abs().toPlainString();
        String whole = plain.substring(0, plain.indexOf('.'));
        String fraction = plain.substring(plain.indexOf('.'));
        StringBuilder grouped = new StringBuilder();
        int len = whole.length();
        for (int i = 0; i < len; i++) {
            int after = len - i - 1; // digits still to come after this one
            grouped.append(whole.charAt(i));
            if (after == 3 || (after > 3 && (after - 3) % 2 == 0)) grouped.append(',');
        }
        return (amount.signum() < 0 ? "-" : "") + grouped + fraction;
    }

    private static String label(String status) {
        if (status == null) return "";
        return status.substring(0, 1) + status.substring(1).toLowerCase(Locale.ROOT);
    }

    private static String nz(String v) {
        return v == null ? "" : v;
    }

    private static PdfPCell cell(String text, Font font, int align) {
        PdfPCell cell = new PdfPCell(new Phrase(text == null ? "" : text, font));
        cell.setHorizontalAlignment(align);
        cell.setPadding(3);
        return cell;
    }

    private static CellStyle style(XSSFWorkbook wb, org.apache.poi.ss.usermodel.Font font, boolean border) {
        CellStyle s = wb.createCellStyle();
        if (font != null) s.setFont(font);
        if (border) {
            s.setBorderTop(BorderStyle.THIN);
            s.setBorderBottom(BorderStyle.THIN);
            s.setBorderLeft(BorderStyle.THIN);
            s.setBorderRight(BorderStyle.THIN);
        }
        return s;
    }

    private static void put(Row row, int col, String value, CellStyle style) {
        Cell cell = row.createCell(col);
        cell.setCellValue(value == null ? "" : value);
        cell.setCellStyle(style);
    }

    private static void putNumber(Row row, int col, double value, CellStyle style) {
        Cell cell = row.createCell(col);
        cell.setCellValue(value);
        cell.setCellStyle(style);
    }
}
