package com.deere.hrms.claims.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

import java.math.BigDecimal;
import java.time.LocalDate;

/**
 * Expense/reimbursement claim. Supports KM-based (fuel) claims via distance * rate,
 * a two-step approval (manager then finance), and payroll settlement.
 */
@Entity
@Table(name = "expense_claims", indexes = {
        @Index(name = "idx_claim_emp", columnList = "employee_id"),
        @Index(name = "idx_claim_status", columnList = "status")
})
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ExpenseClaim extends Auditable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "employee_id", nullable = false)
    private Long employeeId;

    @Column(name = "travel_request_id")
    private Long travelRequestId;

    /** TRAVEL, FUEL, KM, MEAL, ACCOMMODATION, OTHER */
    @Column(nullable = false, length = 20)
    private String category;

    @Column(length = 500)
    private String description;

    @Column(name = "km_distance")
    private Double kmDistance;

    @Column(name = "rate_per_km", precision = 8, scale = 2)
    private BigDecimal ratePerKm;

    @Column(nullable = false, precision = 14, scale = 2)
    private BigDecimal amount;

    @Column(name = "receipt_url", length = 500)
    private String receiptUrl;

    /** The date the expense was incurred; older rows have none. */
    @Column(name = "claim_date")
    private LocalDate claimDate;

    /**
     * SUBMITTED (waiting for Admin/HR), MANAGER_APPROVED (HR approved, or filed by an Admin: waiting for
     * Super Admin), FINANCE_APPROVED (final approval), REJECTED, PAID
     */
    @Builder.Default
    @Column(nullable = false, length = 20)
    private String status = "SUBMITTED";

    @Column(name = "manager_user_id")
    private Long managerUserId;

    @Column(name = "finance_user_id")
    private Long financeUserId;

    @Column(name = "decision_remarks", length = 500)
    private String decisionRemarks;
}
