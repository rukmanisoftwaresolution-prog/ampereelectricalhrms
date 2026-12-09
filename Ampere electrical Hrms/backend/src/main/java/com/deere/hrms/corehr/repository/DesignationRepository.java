package com.deere.hrms.corehr.repository;

import com.deere.hrms.corehr.entity.Designation;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface DesignationRepository extends JpaRepository<Designation, Long> {
    List<Designation> findByOrgId(Long orgId);
    Optional<Designation> findByOrgIdAndCode(Long orgId, String code);
    boolean existsByOrgIdAndCode(Long orgId, String code);
}
