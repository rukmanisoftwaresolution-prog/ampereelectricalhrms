package com.deere.hrms.claims.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

import java.math.BigDecimal;
import java.time.LocalDate;

@Entity
@Table(name = "travel_requests", indexes = {
        @Index(name = "idx_travel_emp", columnList = "employee_id")
})
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class TravelRequest extends Auditable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "employee_id", nullable = false)
    private Long employeeId;

    @Column(name = "from_location", nullable = false, length = 150)
    private String fromLocation;

    @Column(name = "to_location", nullable = false, length = 150)
    private String toLocation;

    @Column(length = 500)
    private String purpose;

    @Column(name = "from_date", nullable = false)
    private LocalDate fromDate;

    @Column(name = "to_date", nullable = false)
    private LocalDate toDate;

    /** FLIGHT, TRAIN, BUS, CAB, OWN_VEHICLE */
    @Column(length = 20)
    private String mode;

    @Column(name = "estimated_cost", precision = 14, scale = 2)
    private BigDecimal estimatedCost;

    /** PENDING, APPROVED, REJECTED, CANCELLED */
    @Builder.Default
    @Column(nullable = false, length = 20)
    private String status = "PENDING";

    @Column(name = "approver_user_id")
    private Long approverUserId;
}
