package com.deere.hrms.security.repository;

import com.deere.hrms.security.entity.User;
import com.deere.hrms.security.entity.UserRole;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface UserRepository extends JpaRepository<User, Long> {

    Optional<User> findByEmail(String email);

    Optional<User> findByEmployeeCode(String employeeCode);

    Optional<User> findByPhoneNumber(String phoneNumber);

    boolean existsByEmail(String email);

    boolean existsByEmployeeCode(String employeeCode);

    long countByRole(UserRole role);
}
