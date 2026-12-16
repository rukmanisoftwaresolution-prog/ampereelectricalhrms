package com.deere.hrms.reports.service;

import com.deere.hrms.common.exception.BusinessException;
import com.deere.hrms.reports.entity.ClientInvoice;
import com.deere.hrms.reports.repository.ClientInvoiceRepository;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.PositiveOrZero;
import jakarta.validation.constraints.Size;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.List;
import java.util.Set;

/** The invoice register: invoices saved when printed, listed by month or date range, with e-way bill and payment. */
@Service
@RequiredArgsConstructor
public class ClientInvoiceService {

    private static final Set<String> PAYMENT = Set.of("UNPAID", "PARTIAL", "PAID");
    private static final int MAX_RANGE_DAYS = 366;

    public record SaveRequest(
            @NotBlank @Size(max = 100) String invoiceNo,
            @NotNull LocalDate invoiceDate,
            Long clientId,
            @NotBlank @Size(max = 150) String clientName,
            @Size(max = 500) String projectName,
            @Size(max = 30) String billType,
            @Size(max = 50) String raBillNo,
            @Size(max = 100) String workOrderNo,
            @NotNull @PositiveOrZero BigDecimal amountWithoutGst,
            @NotNull @PositiveOrZero BigDecimal gstAmount,
            @NotNull @PositiveOrZero BigDecimal amountWithGst,
            @Size(max = 3_000_000) String invoiceData) {
    }

    /** Only these can be changed after the invoice is saved. */
    public record UpdateRequest(
            @Pattern(regexp = "^$|^[0-9]{12}$", message = "E-way bill number must be 12 digits") String ewayBillNo,
            @Pattern(regexp = "^(UNPAID|PARTIAL|PAID)$", message = "Payment status must be UNPAID, PARTIAL or PAID") String paymentStatus,
            @Size(max = 30) String billType) {
    }

    public record InvoiceDto(Long id, String invoiceNo, LocalDate invoiceDate, Long clientId, String clientName,
                             String projectName, String billType, String raBillNo, String workOrderNo,
                             BigDecimal amountWithoutGst, BigDecimal gstAmount, BigDecimal amountWithGst,
                             String ewayBillNo, String paymentStatus, boolean hasData) {
    }

    private final ClientInvoiceRepository repository;

    /** Saves a new invoice, or refreshes an existing one with the same number (e-way bill and payment are kept). */
    @Transactional
    public InvoiceDto save(SaveRequest in) {
        String no = in.invoiceNo().trim();
        ClientInvoice inv = repository.findByInvoiceNo(no).orElseGet(() -> ClientInvoice.builder()
                .invoiceNo(no).paymentStatus("UNPAID").build());
        inv.setInvoiceDate(in.invoiceDate());
        inv.setClientId(in.clientId());
        inv.setClientName(in.clientName().trim());
        inv.setProjectName(clean(in.projectName()));
        inv.setBillType(clean(in.billType()));
        inv.setRaBillNo(clean(in.raBillNo()));
        inv.setWorkOrderNo(clean(in.workOrderNo()));
        inv.setAmountWithoutGst(in.amountWithoutGst());
        inv.setGstAmount(in.gstAmount());
        inv.setAmountWithGst(in.amountWithGst());
        if (in.invoiceData() != null && !in.invoiceData().isBlank()) inv.setInvoiceData(in.invoiceData());
        return toDto(repository.save(inv));
    }

    /** The stored invoice JSON, or null for an invoice saved before full invoices were kept. */
    @Transactional(readOnly = true)
    public String data(Long id) {
        return repository.findById(id)
                .orElseThrow(() -> new BusinessException("Invoice not found", HttpStatus.NOT_FOUND))
                .getInvoiceData();
    }

    @Transactional(readOnly = true)
    public List<InvoiceDto> list(Integer month, Integer year, LocalDate from, LocalDate to) {
        LocalDate start;
        LocalDate end;
        if (from != null || to != null) {
            if (from == null || to == null) {
                throw new BusinessException("Select both the from and to dates", HttpStatus.BAD_REQUEST);
            }
            if (to.isBefore(from)) {
                throw new BusinessException("The to date cannot be before the from date", HttpStatus.BAD_REQUEST);
            }
            if (ChronoUnit.DAYS.between(from, to) >= MAX_RANGE_DAYS) {
                throw new BusinessException("Choose a period of at most one year", HttpStatus.BAD_REQUEST);
            }
            start = from;
            end = to;
        } else if (month != null && year != null) {
            if (month < 1 || month > 12 || year < 2000 || year > 2100) {
                throw new BusinessException("Select a valid month and year", HttpStatus.BAD_REQUEST);
            }
            start = LocalDate.of(year, month, 1);
            end = start.withDayOfMonth(start.lengthOfMonth());
        } else if (year != null) {
            start = LocalDate.of(year, 1, 1);
            end = LocalDate.of(year, 12, 31);
        } else {
            throw new BusinessException("Select a year, a month and year, or a from and to date", HttpStatus.BAD_REQUEST);
        }
        return repository.findByInvoiceDateBetweenOrderByInvoiceDateAscIdAsc(start, end).stream().map(this::toDto).toList();
    }

    @Transactional
    public InvoiceDto update(Long id, UpdateRequest in) {
        ClientInvoice inv = repository.findById(id)
                .orElseThrow(() -> new BusinessException("Invoice not found", HttpStatus.NOT_FOUND));
        if (in.ewayBillNo() != null) {
            String eway = clean(in.ewayBillNo());
            if (eway != null && repository.existsByEwayBillNoAndIdNot(eway, id)) {
                throw new BusinessException("This e-way bill number is already recorded against another invoice",
                        HttpStatus.CONFLICT);
            }
            inv.setEwayBillNo(eway);
        }
        if (in.paymentStatus() != null && PAYMENT.contains(in.paymentStatus())) inv.setPaymentStatus(in.paymentStatus());
        if (in.billType() != null) inv.setBillType(clean(in.billType()));
        return toDto(repository.save(inv));
    }

    private static String clean(String v) {
        return v == null || v.isBlank() ? null : v.trim();
    }

    private InvoiceDto toDto(ClientInvoice i) {
        return new InvoiceDto(i.getId(), i.getInvoiceNo(), i.getInvoiceDate(), i.getClientId(), i.getClientName(),
                i.getProjectName(), i.getBillType(), i.getRaBillNo(), i.getWorkOrderNo(), i.getAmountWithoutGst(),
                i.getGstAmount(), i.getAmountWithGst(), i.getEwayBillNo(), i.getPaymentStatus(),
                i.getInvoiceData() != null);
    }
}
