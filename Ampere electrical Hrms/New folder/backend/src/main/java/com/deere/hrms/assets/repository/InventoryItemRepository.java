package com.deere.hrms.assets.repository;

import com.deere.hrms.assets.entity.InventoryItem;
import jakarta.persistence.LockModeType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Lock;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface InventoryItemRepository extends JpaRepository<InventoryItem, Long> {

    boolean existsByItemCodeIgnoreCase(String itemCode);

    /** Locks the row so two stock movements cannot overwrite each other's balance. */
    @Lock(LockModeType.PESSIMISTIC_WRITE)
    @Query("SELECT i FROM InventoryItem i WHERE i.id = :id")
    Optional<InventoryItem> findByIdForUpdate(@Param("id") Long id);

    @Query("""
            SELECT i FROM InventoryItem i
            WHERE (:search = '' OR LOWER(i.itemCode) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(i.name) LIKE LOWER(CONCAT('%', :search, '%')))
              AND (:category = '' OR i.category = :category)
              AND (:lowOnly = FALSE OR (i.reorderLevel IS NOT NULL AND i.quantityOnHand <= i.reorderLevel))
              AND (:includeInactive = TRUE OR i.active = TRUE)
            ORDER BY i.name ASC
            """)
    List<InventoryItem> search(@Param("search") String search, @Param("category") String category,
                               @Param("lowOnly") boolean lowOnly, @Param("includeInactive") boolean includeInactive);

    @Query("""
            SELECT COUNT(i) FROM InventoryItem i
            WHERE i.active = TRUE AND i.reorderLevel IS NOT NULL AND i.quantityOnHand <= i.reorderLevel
            """)
    long countLowStock();
}
