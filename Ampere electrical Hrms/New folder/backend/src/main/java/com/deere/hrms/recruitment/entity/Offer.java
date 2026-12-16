package com.deere.hrms.recruitment.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

import java.math.BigDecimal;
import java.time.LocalDate;

@Entity
@Table(name = "offers", indexes = {
        @Index(name = "idx_offer_candidate", columnList = "candidate_id")
})
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Offer extends Auditable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "candidate_id", nullable = false)
    private Long candidateId;

    @Column(name = "designation_id")
    private Long designationId;

    @Column(name = "department_id")
    private Long departmentId;

    @Column(name = "offered_ctc", precision = 14, scale = 2)
    private BigDecimal offeredCtc;

    @Column(name = "joining_date")
    private LocalDate joiningDate;

    /** DRAFT, SENT, ACCEPTED, DECLINED, REVOKED, EXPIRED */
    @Builder.Default
    @Column(nullable = false, length = 20)
    private String status = "DRAFT";

    @Column(name = "offer_letter_url", length = 500)
    private String offerLetterUrl;
}
