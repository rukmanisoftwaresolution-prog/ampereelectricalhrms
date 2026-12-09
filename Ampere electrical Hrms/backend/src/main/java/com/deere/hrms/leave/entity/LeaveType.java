package com.deere.hrms.leave.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "leave_types")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class LeaveType extends Auditable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, unique = true, length = 20)
    private String code;

    @Column(nullable = false, length = 100)
    private String name;

    @Column(name = "max_per_year", nullable = false)
    private Integer maxPerYear;

    @Builder.Default
    @Column(nullable = false)
    private boolean paid = true;

    @Builder.Default
    @Column(nullable = false)
    private boolean active = true;
}
