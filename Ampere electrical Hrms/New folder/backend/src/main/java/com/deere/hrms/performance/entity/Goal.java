package com.deere.hrms.performance.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "goals", indexes = {
        @Index(name = "idx_goal_emp", columnList = "employee_id")
})
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Goal extends Auditable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "employee_id", nullable = false)
    private Long employeeId;

    @Column(nullable = false, length = 200)
    private String title;

    @Column(length = 1000)
    private String description;

    /** KPI or OKR */
    @Column(name = "goal_type", nullable = false, length = 10)
    private String goalType;

    /** e.g. "2026-Q1" or "2026". */
    @Column(nullable = false, length = 20)
    private String period;

    @Column(length = 200)
    private String target;

    @Builder.Default
    @Column(name = "progress_pct", nullable = false)
    private Integer progressPct = 0;

    /** DRAFT, ACTIVE, COMPLETED, CANCELLED */
    @Builder.Default
    @Column(nullable = false, length = 20)
    private String status = "ACTIVE";

    /** 1-5 final rating. */
    private Integer rating;
}
