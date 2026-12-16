package com.deere.hrms.reports.service;

import com.deere.hrms.common.exception.BusinessException;
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.ss.util.CellReference;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.io.InputStream;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

/** Reads an uploaded .xls/.xlsx sheet into a plain grid of cell text so the UI can map columns. */
@Service
public class ExcelSheetReader {

    static final int MAX_ROWS = 5000;
    static final int MAX_COLUMNS = 52;

    public record SheetData(List<String> sheetNames, int sheetIndex, List<String> columns, List<List<String>> rows) {}

    public SheetData read(MultipartFile file, int sheetIndex) {
        if (file == null || file.isEmpty()) {
            throw new BusinessException("Please choose an Excel file", HttpStatus.BAD_REQUEST);
        }
        try (InputStream in = file.getInputStream(); Workbook wb = WorkbookFactory.create(in)) {
            return read(wb, sheetIndex);
        } catch (IOException | RuntimeException e) {
            if (e instanceof BusinessException be) throw be;
            throw new BusinessException("Could not read the Excel file. Upload a valid .xlsx or .xls file.",
                    HttpStatus.BAD_REQUEST);
        }
    }

    SheetData read(Workbook wb, int sheetIndex) {
        if (wb.getNumberOfSheets() == 0) {
            throw new BusinessException("The Excel file has no sheets", HttpStatus.BAD_REQUEST);
        }
        List<String> names = new ArrayList<>();
        for (int i = 0; i < wb.getNumberOfSheets(); i++) names.add(wb.getSheetName(i));
        int idx = Math.max(0, Math.min(sheetIndex, wb.getNumberOfSheets() - 1));

        Sheet sheet = wb.getSheetAt(idx);
        FormulaEvaluator evaluator = wb.getCreationHelper().createFormulaEvaluator();
        DataFormatter formatter = new DataFormatter();

        int lastRow = Math.min(sheet.getLastRowNum(), MAX_ROWS - 1);
        int width = 0;
        List<List<String>> rows = new ArrayList<>();
        for (int r = 0; r <= lastRow; r++) {
            Row row = sheet.getRow(r);
            List<String> values = new ArrayList<>();
            if (row != null) {
                int lastCell = Math.min(row.getLastCellNum(), MAX_COLUMNS);
                for (int c = 0; c < lastCell; c++) {
                    values.add(cellText(row.getCell(c), evaluator, formatter));
                }
            }
            while (!values.isEmpty() && values.get(values.size() - 1).isEmpty()) values.remove(values.size() - 1);
            width = Math.max(width, values.size());
            rows.add(values);
        }
        while (!rows.isEmpty() && rows.get(rows.size() - 1).isEmpty()) rows.remove(rows.size() - 1);

        List<String> columns = new ArrayList<>();
        for (int c = 0; c < width; c++) columns.add(CellReference.convertNumToColString(c));
        return new SheetData(names, idx, columns, rows);
    }

    /** Numbers are returned as plain values (no grouping) so the UI can do arithmetic; everything else as displayed. */
    private String cellText(Cell cell, FormulaEvaluator evaluator, DataFormatter formatter) {
        if (cell == null) return "";
        try {
            CellType type = cell.getCellType() == CellType.FORMULA ? evaluator.evaluateFormulaCell(cell) : cell.getCellType();
            if (type == CellType.NUMERIC && !DateUtil.isCellDateFormatted(cell)) {
                return BigDecimal.valueOf(cell.getNumericCellValue()).stripTrailingZeros().toPlainString();
            }
            return formatter.formatCellValue(cell, evaluator).trim();
        } catch (RuntimeException e) {
            return formatter.formatCellValue(cell).trim();
        }
    }
}
