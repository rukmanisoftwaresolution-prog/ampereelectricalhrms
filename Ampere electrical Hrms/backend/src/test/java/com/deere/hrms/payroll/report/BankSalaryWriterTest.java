package com.deere.hrms.payroll.report;

import com.deere.hrms.payroll.report.BankSalaryService.Line;
import com.deere.hrms.payroll.report.BankSalaryService.Sheet;
import org.apache.poi.ss.usermodel.CellType;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.junit.jupiter.api.Test;

import java.io.ByteArrayInputStream;
import java.time.LocalDate;
import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;

class BankSalaryWriterTest {

    private static Sheet sample() {
        List<Line> lines = List.of(
                new Line(1, "AE000001", "Purna Chandra Kanti", "STATE BANK OF INDIA", "032217669297", "SBIN0003383", "Site A", 36327, false),
                new Line(2, "AE000002", "Gupteswar Sahu", "INDIAN BANK", "50462038005", "IDIB000K654", "Site A", 34458, false));
        return new Sheet("AMPERE ELECTRICALS OCTOBER SALARY-2026", "Site A", "OCTOBER 2026",
                LocalDate.of(2026, 10, 1), LocalDate.of(2026, 10, 31), lines, 70785, 0);
    }

    @Test
    void excelKeepsAccountNumbersAsTextAndTotalsTheSalaries() throws Exception {
        try (Workbook wb = new XSSFWorkbook(new ByteArrayInputStream(BankSalaryWriter.excel(sample())))) {
            var sheet = wb.getSheetAt(0);
            assertThat(sheet.getRow(0).getCell(0).getStringCellValue()).isEqualTo("AMPERE ELECTRICALS OCTOBER SALARY-2026");
            assertThat(sheet.getRow(1).getCell(0).getStringCellValue()).isEqualTo("CLUSTER: SITE A");
            assertThat(sheet.getRow(2).getCell(1).getStringCellValue()).isEqualTo("Name of Employees");

            var first = sheet.getRow(3);
            assertThat(first.getCell(3).getCellType()).isEqualTo(CellType.STRING);
            assertThat(first.getCell(3).getStringCellValue()).isEqualTo("032217669297");
            assertThat(first.getCell(5).getNumericCellValue()).isEqualTo(36327);

            assertThat(sheet.getRow(5).getCell(5).getNumericCellValue()).isEqualTo(70785);
        }
    }

    @Test
    void pdfIsCreated() {
        assertThat(new String(BankSalaryWriter.pdf(sample()), 0, 4)).isEqualTo("%PDF");
    }
}
