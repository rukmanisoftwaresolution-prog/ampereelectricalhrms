package com.deere.hrms.attendance.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

/** Binds an employee to a trusted device for attendance (device binding). */
@Entity
@Table(name = "device_bindings", indexes = {
        @Index(name = "idx_device_emp", columnList = "employee_id")
})
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class DeviceBinding extends Auditable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "employee_id", nullable = false)
    private Long employeeId;

    @Column(name = "device_id", nullable = false, length = 100)
    private String deviceId;

    @Column(name = "device_name", length = 150)
    private String deviceName;

    @Builder.Default
    @Column(nullable = false)
    private boolean active = true;
}
