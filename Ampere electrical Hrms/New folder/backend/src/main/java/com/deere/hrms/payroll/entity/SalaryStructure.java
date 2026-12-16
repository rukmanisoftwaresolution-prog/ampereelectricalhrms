package com.deere.hrms.payroll.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

import java.math.BigDecimal;
import java.time.LocalDate;

/** Per-employee salary structure (earnings components). */
@Entity
@Table(name = "salary_structures", indexes = {
        @Index(name = "idx_salary_emp", columnList = "employee_id")
})
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class SalaryStructure extends Auditable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "employee_id", nullable = false)
    private Long employeeId;

    @Column(nullable = false, precision = 14, scale = 2)
    private BigDecimal basic;

    @Builder.Default
    @Column(nullable = false, precision = 14, scale = 2)
    private BigDecimal hra = BigDecimal.ZERO;

    @Builder.Default
    @Column(name = "other_allowances", nullable = false, precision = 14, scale = 2)
    private BigDecimal otherAllowances = BigDecimal.ZERO;

    @Column(name = "effective_from", nullable = false)
    private LocalDate effectiveFrom;

    @Builder.Default
    @Column(nullable = false)
    private boolean active = true;
}
