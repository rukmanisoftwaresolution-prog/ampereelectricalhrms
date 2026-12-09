package com.deere.hrms.corehr.repository;

import com.deere.hrms.corehr.entity.EmployeeStatusHistory;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface EmployeeStatusHistoryRepository extends JpaRepository<EmployeeStatusHistory, Long> {
    List<EmployeeStatusHistory> findByEmployeeIdOrderByIdDesc(Long employeeId);
}
