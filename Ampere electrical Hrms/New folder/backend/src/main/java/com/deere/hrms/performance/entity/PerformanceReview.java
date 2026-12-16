package com.deere.hrms.performance.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "performance_reviews", indexes = {
        @Index(name = "idx_review_emp", columnList = "employee_id")
})
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class PerformanceReview extends Auditable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "employee_id", nullable = false)
    private Long employeeId;

    @Column(nullable = false, length = 20)
    private String period;

    @Column(name = "reviewer_user_id")
    private Long reviewerUserId;

    /** 1-5 overall rating. */
    private Integer rating;

    @Column(length = 1000)
    private String strengths;

    @Column(length = 1000)
    private String improvements;

    /** DRAFT, SUBMITTED, FINALIZED */
    @Builder.Default
    @Column(nullable = false, length = 20)
    private String status = "DRAFT";
}
