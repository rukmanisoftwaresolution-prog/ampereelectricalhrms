package com.deere.hrms.payroll.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

import java.math.BigDecimal;
import java.time.LocalDate;

@Entity
@Table(name = "full_final_settlements", indexes = {
        @Index(name = "idx_fnf_emp", columnList = "employee_id")
})
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class FullFinalSettlement extends Auditable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "employee_id", nullable = false)
    private Long employeeId;

    @Column(name = "last_working_day", nullable = false)
    private LocalDate lastWorkingDay;

    @Builder.Default
    @Column(name = "leave_encashment", nullable = false, precision = 14, scale = 2)
    private BigDecimal leaveEncashment = BigDecimal.ZERO;

    @Builder.Default
    @Column(nullable = false, precision = 14, scale = 2)
    private BigDecimal gratuity = BigDecimal.ZERO;

    @Builder.Default
    @Column(nullable = false, precision = 14, scale = 2)
    private BigDecimal deductions = BigDecimal.ZERO;

    @Column(name = "net_payable", nullable = false, precision = 14, scale = 2)
    private BigDecimal netPayable;

    /** DRAFT, SETTLED, PAID */
    @Builder.Default
    @Column(nullable = false, length = 20)
    private String status = "DRAFT";
}
