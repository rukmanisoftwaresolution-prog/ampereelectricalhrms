package com.deere.hrms.payroll.repository;

import com.deere.hrms.payroll.entity.SalaryStructure;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface SalaryStructureRepository extends JpaRepository<SalaryStructure, Long> {
    List<SalaryStructure> findByActiveTrue();
    Optional<SalaryStructure> findFirstByEmployeeIdAndActiveTrueOrderByEffectiveFromDesc(Long employeeId);
}
