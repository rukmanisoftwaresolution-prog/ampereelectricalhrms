package com.deere.hrms.assets.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDate;

/** One entry in an asset's history. Entries are only ever added, never changed. */
@Entity
@Table(name = "asset_events", indexes = {
        @Index(name = "idx_asset_event_asset", columnList = "asset_id"),
        @Index(name = "idx_asset_event_employee", columnList = "employee_id")
})
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class AssetEvent extends Auditable {

    public static final String CREATED = "CREATED";
    public static final String ASSIGNED = "ASSIGNED";
    public static final String RETURNED = "RETURNED";
    public static final String SENT_TO_REPAIR = "SENT_TO_REPAIR";
    public static final String REPAIRED = "REPAIRED";
    public static final String LOST = "LOST";
    public static final String FOUND = "FOUND";
    public static final String RETIRED = "RETIRED";

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "asset_id", nullable = false)
    private Long assetId;

    @Column(nullable = false, length = 20)
    private String type;

    /** The person the asset was given to, returned by, or lost by; empty for events with no person. */
    @Column(name = "employee_id")
    private Long employeeId;

    @Column(name = "event_date", nullable = false)
    private LocalDate eventDate;

    /** Condition recorded at the time (on return, on issue). */
    @Column(name = "item_condition", length = 20)
    private String condition;

    @Column(name = "expected_return_on")
    private LocalDate expectedReturnOn;

    @Column(length = 500)
    private String notes;
}
