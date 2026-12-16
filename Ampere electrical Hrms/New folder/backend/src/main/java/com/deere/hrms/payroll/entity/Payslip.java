package com.deere.hrms.payroll.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

import java.math.BigDecimal;

@Entity
@Table(name = "payslips",
        uniqueConstraints = @UniqueConstraint(name = "uq_payslip", columnNames = {"employee_id", "run_id"}),
        indexes = { @Index(name = "idx_payslip_emp", columnList = "employee_id") })
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Payslip extends Auditable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "employee_id", nullable = false)
    private Long employeeId;

    @Column(name = "run_id", nullable = false)
    private Long runId;

    @Column(name = "run_month", nullable = false)
    private Integer month;

    @Column(name = "run_year", nullable = false)
    private Integer year;

    @Column(nullable = false, precision = 14, scale = 2)
    private BigDecimal basic;
    @Column(nullable = false, precision = 14, scale = 2)
    private BigDecimal hra;
    @Column(nullable = false, precision = 14, scale = 2)
    private BigDecimal allowances;
    @Column(name = "overtime_pay", nullable = false, precision = 14, scale = 2)
    private BigDecimal overtimePay;
    @Column(nullable = false, precision = 14, scale = 2)
    private BigDecimal bonus;
    @Column(name = "gross_earnings", nullable = false, precision = 14, scale = 2)
    private BigDecimal grossEarnings;

    @Column(nullable = false, precision = 14, scale = 2)
    private BigDecimal pf;
    @Column(nullable = false, precision = 14, scale = 2)
    private BigDecimal tax;
    @Column(name = "other_deductions", nullable = false, precision = 14, scale = 2)
    private BigDecimal otherDeductions;
    @Column(name = "total_deductions", nullable = false, precision = 14, scale = 2)
    private BigDecimal totalDeductions;

    @Column(name = "net_pay", nullable = false, precision = 14, scale = 2)
    private BigDecimal netPay;

    /** GENERATED, PAID */
    @Builder.Default
    @Column(nullable = false, length = 20)
    private String status = "GENERATED";
}
