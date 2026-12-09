package com.deere.hrms.recruitment.repository;

import com.deere.hrms.recruitment.entity.Candidate;
import com.deere.hrms.recruitment.entity.CandidateStatus;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface CandidateRepository extends JpaRepository<Candidate, Long> {

    @Query("""
            SELECT c FROM Candidate c
          WHERE (:search = '' OR LOWER(c.fullName) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(c.email) LIKE LOWER(CONCAT('%', :search, '%')))
              AND (:status IS NULL OR c.status = :status)
            """)
    Page<Candidate> search(@Param("search") String search,
                           @Param("status") CandidateStatus status,
                           Pageable pageable);

    long countByStatus(CandidateStatus status);
}
