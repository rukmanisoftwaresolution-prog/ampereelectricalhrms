package com.deere.hrms.claims.repository;

import com.deere.hrms.claims.entity.TravelRequest;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface TravelRequestRepository extends JpaRepository<TravelRequest, Long> {
    List<TravelRequest> findByEmployeeIdOrderByFromDateDesc(Long employeeId);
}
