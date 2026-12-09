package com.deere.hrms.corehr.repository;

import com.deere.hrms.corehr.entity.Location;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface LocationRepository extends JpaRepository<Location, Long> {
    List<Location> findByOrgIdOrderByNameAsc(Long orgId);
    Optional<Location> findByOrgIdAndNameIgnoreCase(Long orgId, String name);
}
