package com.deere.hrms.assets.repository;

import com.deere.hrms.assets.entity.AssetEvent;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Collection;
import java.util.List;

public interface AssetEventRepository extends JpaRepository<AssetEvent, Long> {

    List<AssetEvent> findByAssetIdOrderByIdDesc(Long assetId);

    /** What an employee has been given, returned or lost, newest first. */
    List<AssetEvent> findByEmployeeIdAndTypeInOrderByIdDesc(Long employeeId, Collection<String> types);
}
