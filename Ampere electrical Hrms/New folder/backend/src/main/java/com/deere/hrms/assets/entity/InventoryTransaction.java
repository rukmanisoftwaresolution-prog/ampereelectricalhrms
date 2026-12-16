package com.deere.hrms.assets.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

import java.math.BigDecimal;

/** One stock movement of an inventory item. Entries are only ever added, never changed. */
@Entity
@Table(name = "inventory_transactions", indexes = {
        @Index(name = "idx_inv_tx_item", columnList = "item_id"),
        @Index(name = "idx_inv_tx_employee", columnList = "employee_id")
})
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class InventoryTransaction extends Auditable {

    public static final String STOCK_IN = "STOCK_IN";
    public static final String ISSUE = "ISSUE";
    public static final String RETURN = "RETURN";
    public static final String ADJUSTMENT = "ADJUSTMENT";

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "item_id", nullable = false)
    private Long itemId;

    @Column(nullable = false, length = 20)
    private String type;

    /** Signed: positive adds to stock, negative takes from it. */
    @Column(name = "quantity_change", nullable = false, precision = 14, scale = 2)
    private BigDecimal quantityChange;

    @Column(name = "balance_after", nullable = false, precision = 14, scale = 2)
    private BigDecimal balanceAfter;

    /** The employee an item was issued to or came back from. */
    @Column(name = "employee_id")
    private Long employeeId;

    /** Purchase order, challan or bill number. */
    @Column(length = 100)
    private String reference;

    @Column(length = 500)
    private String notes;
}
