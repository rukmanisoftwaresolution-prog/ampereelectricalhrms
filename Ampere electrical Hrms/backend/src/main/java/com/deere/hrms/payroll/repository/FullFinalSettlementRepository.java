package com.deere.hrms.payroll.repository;

import com.deere.hrms.payroll.entity.FullFinalSettlement;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface FullFinalSettlementRepository extends JpaRepository<FullFinalSettlement, Long> {
    List<FullFinalSettlement> findByEmployeeId(Long employeeId);
}
