package com.deere.hrms.recruitment.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "candidates", indexes = {
        @Index(name = "idx_candidate_email", columnList = "email"),
        @Index(name = "idx_candidate_status", columnList = "status")
})
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Candidate extends Auditable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 150)
    private String fullName;

    @Column(nullable = false, length = 150)
    private String email;

    @Column(length = 20)
    private String phoneNumber;

    @Column(name = "applied_position", length = 150)
    private String appliedPosition;

    @Column(name = "experience_years")
    private Double experienceYears;

    /** PORTAL, REFERRAL, AGENCY, DIRECT, JOB_BOARD */
    @Column(length = 30)
    private String source;

    @Column(name = "resume_url", length = 500)
    private String resumeUrl;

    /** 1-5 interviewer rating. */
    private Integer rating;

    @Builder.Default
    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private CandidateStatus status = CandidateStatus.APPLIED;

    /** Set once the candidate is converted to an employee. */
    @Column(name = "converted_employee_id")
    private Long convertedEmployeeId;
}
