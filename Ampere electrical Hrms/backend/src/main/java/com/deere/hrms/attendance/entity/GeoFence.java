package com.deere.hrms.attendance.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

/** A geo-fence boundary used to validate GPS attendance punches. */
@Entity
@Table(name = "geo_fences")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class GeoFence extends Auditable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 100)
    private String name;

    @Column(nullable = false)
    private Double latitude;

    @Column(nullable = false)
    private Double longitude;

    @Column(name = "radius_meters", nullable = false)
    private Integer radiusMeters;

    @Builder.Default
    @Column(nullable = false)
    private boolean active = true;
}
