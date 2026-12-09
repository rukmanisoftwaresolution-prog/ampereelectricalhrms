package com.deere.hrms.assets.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

import java.math.BigDecimal;

/** A consumable stock item counted by quantity: cables, bolts, gloves, cartridges... */
@Entity
@Table(name = "inventory_items", indexes = @Index(name = "idx_inventory_code", columnList = "item_code"))
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class InventoryItem extends Auditable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "item_code", nullable = false, unique = true, length = 50)
    private String itemCode;

    @Column(nullable = false, length = 150)
    private String name;

    @Column(length = 50)
    private String category;

    /** Nos, Kg, Mtr, Box, Ltr... */
    @Builder.Default
    @Column(nullable = false, length = 20)
    private String unit = "Nos";

    @Builder.Default
    @Column(name = "quantity_on_hand", nullable = false, precision = 14, scale = 2)
    private BigDecimal quantityOnHand = BigDecimal.ZERO;

    /** The stock is "low" when it falls to this level or below. */
    @Column(name = "reorder_level", precision = 14, scale = 2)
    private BigDecimal reorderLevel;

    @Column(name = "location_id")
    private Long locationId;

    @Builder.Default
    @Column(nullable = false)
    private boolean active = true;

    @Column(length = 500)
    private String notes;
}
