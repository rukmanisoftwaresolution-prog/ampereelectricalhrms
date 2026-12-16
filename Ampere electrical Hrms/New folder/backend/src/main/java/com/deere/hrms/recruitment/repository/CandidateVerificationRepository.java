package com.deere.hrms.recruitment.repository;

import com.deere.hrms.recruitment.entity.CandidateVerification;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface CandidateVerificationRepository extends JpaRepository<CandidateVerification, Long> {
    List<CandidateVerification> findByCandidateId(Long candidateId);
}
