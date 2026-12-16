package com.deere.hrms.claims.repository;

import com.deere.hrms.claims.entity.ExpenseClaim;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface ExpenseClaimRepository extends JpaRepository<ExpenseClaim, Long> {
    List<ExpenseClaim> findByEmployeeIdOrderByCreatedAtDesc(Long employeeId);
    Page<ExpenseClaim> findByStatus(String status, Pageable pageable);
    List<ExpenseClaim> findByStatusOrderByCreatedAtAsc(String status);
}
