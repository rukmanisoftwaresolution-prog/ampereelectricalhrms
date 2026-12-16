package com.deere.hrms.attendance.repository;

import com.deere.hrms.attendance.entity.DeviceBinding;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface DeviceBindingRepository extends JpaRepository<DeviceBinding, Long> {
    List<DeviceBinding> findByEmployeeId(Long employeeId);
    Optional<DeviceBinding> findByEmployeeIdAndDeviceIdAndActiveTrue(Long employeeId, String deviceId);
}
