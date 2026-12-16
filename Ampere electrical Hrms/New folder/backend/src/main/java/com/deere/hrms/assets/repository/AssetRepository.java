package com.deere.hrms.assets.repository;

import com.deere.hrms.assets.entity.Asset;
import jakarta.persistence.LockModeType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Lock;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

public interface AssetRepository extends JpaRepository<Asset, Long> {

    boolean existsByAssetTagIgnoreCase(String assetTag);

    boolean existsBySerialNumberIgnoreCase(String serialNumber);

    boolean existsBySerialNumberIgnoreCaseAndIdNot(String serialNumber, Long id);

    /** Locks the row so two people cannot assign or return the same asset at the same moment. */
    @Lock(LockModeType.PESSIMISTIC_WRITE)
    @Query("SELECT a FROM Asset a WHERE a.id = :id")
    Optional<Asset> findByIdForUpdate(@Param("id") Long id);

    /** Empty text means "any" for the three text filters. */
    @Query("""
            SELECT a FROM Asset a
            WHERE (:search = '' OR LOWER(a.assetTag) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(a.name) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(COALESCE(a.serialNumber, '')) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(COALESCE(a.brand, '')) LIKE LOWER(CONCAT('%', :search, '%')))
              AND (:status = '' OR a.status = :status)
              AND (:category = '' OR a.category = :category)
            ORDER BY a.id DESC
            """)
    List<Asset> search(@Param("search") String search, @Param("status") String status,
                       @Param("category") String category);

    List<Asset> findByAssignedEmployeeIdOrderByAssignedOnDesc(Long employeeId);

    long countByStatus(String status);

    long countByStatusAndExpectedReturnOnBefore(String status, LocalDate date);

    long countByWarrantyUntilBetweenAndStatusNot(LocalDate from, LocalDate to, String status);
}
