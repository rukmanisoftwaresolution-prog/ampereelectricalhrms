package com.deere.hrms.attendance.repository;

import com.deere.hrms.attendance.entity.Shift;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ShiftRepository extends JpaRepository<Shift, Long> {
}
