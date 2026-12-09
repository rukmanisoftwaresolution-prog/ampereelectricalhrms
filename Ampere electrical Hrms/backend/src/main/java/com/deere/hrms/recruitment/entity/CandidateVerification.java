package com.deere.hrms.recruitment.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

/**
 * Document / background verification record for a candidate.
 */
@Entity
@Table(name = "candidate_verifications", indexes = {
        @Index(name = "idx_cand_verif_candidate", columnList = "candidate_id")
})
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class CandidateVerification extends Auditable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "candidate_id", nullable = false)
    private Long candidateId;

    /** DOCUMENT or BACKGROUND */
    @Column(name = "verification_kind", nullable = false, length = 20)
    private String verificationKind;

    /** e.g. AADHAAR, PAN, DEGREE, EMPLOYMENT_HISTORY, CRIMINAL_CHECK */
    @Column(name = "verification_type", nullable = false, length = 50)
    private String verificationType;

    @Column(name = "document_url", length = 500)
    private String documentUrl;

    /** PENDING, IN_PROGRESS, VERIFIED, FAILED */
    @Builder.Default
    @Column(nullable = false, length = 20)
    private String status = "PENDING";

    @Column(length = 500)
    private String remarks;
}
