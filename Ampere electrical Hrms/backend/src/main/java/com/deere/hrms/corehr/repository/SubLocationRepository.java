package com.deere.hrms.corehr.repository;

import com.deere.hrms.corehr.entity.SubLocation;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Collection;
import java.util.List;
import java.util.Optional;

public interface SubLocationRepository extends JpaRepository<SubLocation, Long> {
    List<SubLocation> findByLocationIdOrderByNameAsc(Long locationId);
    List<SubLocation> findByLocationIdInOrderByNameAsc(Collection<Long> locationIds);
    Optional<SubLocation> findByLocationIdAndNameIgnoreCase(Long locationId, String name);
    boolean existsByLocationIdAndNameIgnoreCase(Long locationId, String name);
}
