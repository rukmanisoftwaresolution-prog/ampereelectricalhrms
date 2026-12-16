package com.deere.hrms.claims.repository;

import com.deere.hrms.claims.entity.ClaimAttachment;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface ClaimAttachmentRepository extends JpaRepository<ClaimAttachment, Long> {

    List<ClaimAttachment> findByClaimIdOrderByIdAsc(Long claimId);

    long countByClaimId(Long claimId);
}
