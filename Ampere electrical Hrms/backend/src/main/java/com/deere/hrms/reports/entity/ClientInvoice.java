package com.deere.hrms.reports.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

import java.math.BigDecimal;
import java.time.LocalDate;

/**
 * One saved client invoice (the register). The invoice number is unique and is the key the e-way bill
 * number is recorded against.
 */
@Entity
@Table(name = "client_invoices", indexes = @Index(name = "idx_client_invoice_date", columnList = "invoice_date"))
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ClientInvoice extends Auditable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "invoice_no", nullable = false, unique = true, length = 100)
    private String invoiceNo;

    @Column(name = "invoice_date", nullable = false)
    private LocalDate invoiceDate;

    @Column(name = "client_id")
    private Long clientId;

    @Column(name = "client_name", nullable = false, length = 150)
    private String clientName;

    @Column(name = "project_name", length = 500)
    private String projectName;

    /** Supply, Erection, O&M, Design, RA Bill or Other. */
    @Column(name = "bill_type", length = 30)
    private String billType;

    /** The running-account bill number, e.g. RA-2. */
    @Column(name = "ra_bill_no", length = 50)
    private String raBillNo;

    @Column(name = "work_order_no", length = 100)
    private String workOrderNo;

    @Column(name = "amount_without_gst", nullable = false, precision = 16, scale = 2)
    private BigDecimal amountWithoutGst;

    @Column(name = "gst_amount", nullable = false, precision = 16, scale = 2)
    private BigDecimal gstAmount;

    @Column(name = "amount_with_gst", nullable = false, precision = 16, scale = 2)
    private BigDecimal amountWithGst;

    /** 12-digit e-way bill number from the government portal; empty until recorded. */
    @Column(name = "eway_bill_no", length = 12)
    private String ewayBillNo;

    /** UNPAID, PARTIAL or PAID. */
    @Column(name = "payment_status", nullable = false, length = 10)
    private String paymentStatus;

    /** The invoice as printed (details, line items and our letterhead) as JSON, so it can be shown again. */
    @Column(name = "invoice_data", columnDefinition = "text")
    private String invoiceData;
}
