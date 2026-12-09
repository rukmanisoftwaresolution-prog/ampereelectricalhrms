package com.deere.hrms.assets.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

import java.math.BigDecimal;
import java.time.LocalDate;

/**
 * A company asset that is tracked one by one: a tool, laptop, phone, vehicle, safety equipment...
 * Every change in its life is recorded as an {@link AssetEvent}.
 */
@Entity
@Table(name = "assets", indexes = {
        @Index(name = "idx_asset_tag", columnList = "asset_tag"),
        @Index(name = "idx_asset_assignee", columnList = "assigned_employee_id")
})
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Asset extends Auditable {

    public static final String AVAILABLE = "AVAILABLE";
    public static final String ASSIGNED = "ASSIGNED";
    public static final String IN_REPAIR = "IN_REPAIR";
    public static final String LOST = "LOST";
    public static final String RETIRED = "RETIRED";

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "asset_tag", nullable = false, unique = true, length = 50)
    private String assetTag;

    /** Tool, Laptop, Mobile, Vehicle, Safety Equipment, Furniture, Other... */
    @Column(name = "asset_type", nullable = false, length = 30)
    private String category;

    @Column(nullable = false, length = 150)
    private String name;

    @Column(length = 100)
    private String brand;

    @Column(length = 100)
    private String model;

    @Column(name = "serial_number", length = 100)
    private String serialNumber;

    @Column(name = "purchase_date")
    private LocalDate purchaseDate;

    @Column(name = "purchase_cost", precision = 14, scale = 2)
    private BigDecimal purchaseCost;

    @Column(name = "warranty_until")
    private LocalDate warrantyUntil;

    /** Where the asset is kept when it is not with someone. */
    @Column(name = "location_id")
    private Long locationId;

    /** NEW, GOOD, FAIR or DAMAGED */
    @Builder.Default
    @Column(name = "item_condition", length = 20)
    private String condition = "GOOD";

    /** AVAILABLE, ASSIGNED, IN_REPAIR, LOST or RETIRED */
    @Builder.Default
    @Column(nullable = false, length = 20)
    private String status = AVAILABLE;

    @Column(name = "assigned_employee_id")
    private Long assignedEmployeeId;

    @Column(name = "assigned_on")
    private LocalDate assignedOn;

    @Column(name = "expected_return_on")
    private LocalDate expectedReturnOn;

    @Column(length = 500)
    private String notes;
}
