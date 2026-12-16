package com.deere.hrms.reports.service;

import com.deere.hrms.reports.service.ExcelSheetReader.SheetData;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;

class ExcelSheetReaderTest {

    @Test
    void readsPlainNumbersEvaluatesFormulasAndTrimsBlankEdges() throws Exception {
        try (Workbook wb = new XSSFWorkbook()) {
            wb.createSheet("Summary");
            Sheet sheet = wb.createSheet("Items");
            Row header = sheet.createRow(0);
            header.createCell(0).setCellValue("Sl No");
            header.createCell(1).setCellValue("Description");
            header.createCell(2).setCellValue("Qty");
            header.createCell(3).setCellValue("Rate");
            header.createCell(4).setCellValue("Amount");
            Row item = sheet.createRow(1);
            item.createCell(0).setCellValue(1);
            item.createCell(1).setCellValue("Cable laying");
            item.createCell(2).setCellValue(2.5);
            item.createCell(3).setCellValue(400000);
            item.createCell(4).setCellFormula("C2*D2");
            sheet.createRow(2).createCell(1).setCellValue("");

            SheetData data = new ExcelSheetReader().read(wb, 1);

            assertThat(data.sheetNames()).containsExactly("Summary", "Items");
            assertThat(data.sheetIndex()).isEqualTo(1);
            assertThat(data.columns()).containsExactly("A", "B", "C", "D", "E");
            assertThat(data.rows()).hasSize(2);
            assertThat(data.rows().get(1)).isEqualTo(List.of("1", "Cable laying", "2.5", "400000", "1000000"));
        }
    }
}
