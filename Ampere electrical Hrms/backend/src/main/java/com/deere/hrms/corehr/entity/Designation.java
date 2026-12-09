package com.deere.hrms.corehr.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "designations", uniqueConstraints = @UniqueConstraint(columnNames = {"org_id", "code"}))
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Designation extends Auditable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "org_id", nullable = false)
    private Long orgId;

    @Column(nullable = false, length = 20)
    private String code;

    @Column(nullable = false, length = 150)
    private String name;

    /** Grade/band level, lower = junior. */
    @Column(name = "grade_level")
    private Integer gradeLevel;

    @Builder.Default
    @Column(nullable = false)
    private boolean active = true;
}
