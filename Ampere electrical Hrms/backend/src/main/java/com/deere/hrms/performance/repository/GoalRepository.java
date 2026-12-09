package com.deere.hrms.performance.repository;

import com.deere.hrms.performance.entity.Goal;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface GoalRepository extends JpaRepository<Goal, Long> {
    List<Goal> findByEmployeeIdOrderByCreatedAtDesc(Long employeeId);
}
