package com.deere.hrms.payroll.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

import java.math.BigDecimal;

@Entity
@Table(name = "payroll_runs",
        uniqueConstraints = @UniqueConstraint(name = "uq_payroll_run", columnNames = {"run_month", "run_year"}))
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class PayrollRun extends Auditable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "run_month", nullable = false)
    private Integer month;

    @Column(name = "run_year", nullable = false)
    private Integer year;

    /** DRAFT, PROCESSED, PAID */
    @Builder.Default
    @Column(nullable = false, length = 20)
    private String status = "DRAFT";

    @Builder.Default
    @Column(name = "total_net", nullable = false, precision = 16, scale = 2)
    private BigDecimal totalNet = BigDecimal.ZERO;

    @Column(name = "payslip_count")
    private Integer payslipCount;
}
