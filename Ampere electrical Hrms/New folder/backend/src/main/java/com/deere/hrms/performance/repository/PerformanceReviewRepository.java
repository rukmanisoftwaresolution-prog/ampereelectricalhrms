package com.deere.hrms.performance.repository;

import com.deere.hrms.performance.entity.PerformanceReview;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface PerformanceReviewRepository extends JpaRepository<PerformanceReview, Long> {
    List<PerformanceReview> findByEmployeeIdOrderByPeriodDesc(Long employeeId);
}
