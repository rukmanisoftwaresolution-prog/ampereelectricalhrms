package com.deere.hrms.attendance.repository;

import com.deere.hrms.attendance.entity.GeoFence;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface GeoFenceRepository extends JpaRepository<GeoFence, Long> {
    List<GeoFence> findByActiveTrue();
}
