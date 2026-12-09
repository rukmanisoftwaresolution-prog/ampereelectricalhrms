package com.deere.hrms.leave.repository;

import com.deere.hrms.leave.entity.LeaveBalance;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface LeaveBalanceRepository extends JpaRepository<LeaveBalance, Long> {
    List<LeaveBalance> findByEmployeeIdAndLeaveYear(Long employeeId, Integer leaveYear);
    Optional<LeaveBalance> findByEmployeeIdAndLeaveTypeIdAndLeaveYear(Long employeeId, Long leaveTypeId, Integer year);
}
