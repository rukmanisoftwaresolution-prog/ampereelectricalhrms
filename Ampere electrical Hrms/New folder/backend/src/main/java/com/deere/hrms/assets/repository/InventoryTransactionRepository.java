package com.deere.hrms.assets.repository;

import com.deere.hrms.assets.entity.InventoryTransaction;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.math.BigDecimal;
import java.util.List;

public interface InventoryTransactionRepository extends JpaRepository<InventoryTransaction, Long> {

    List<InventoryTransaction> findByItemIdOrderByIdDesc(Long itemId);

    /** Issues and returns involving one employee, newest first. */
    @Query("""
            SELECT t FROM InventoryTransaction t
            WHERE t.employeeId = :employeeId AND t.type IN ('ISSUE', 'RETURN')
            ORDER BY t.id DESC
            """)
    List<InventoryTransaction> findHandovers(@Param("employeeId") Long employeeId);

    /** How much of an item the employee still holds: everything issued to them minus what they returned. */
    @Query("""
            SELECT COALESCE(SUM(-t.quantityChange), 0) FROM InventoryTransaction t
            WHERE t.itemId = :itemId AND t.employeeId = :employeeId AND t.type IN ('ISSUE', 'RETURN')
            """)
    BigDecimal netIssued(@Param("itemId") Long itemId, @Param("employeeId") Long employeeId);
}
