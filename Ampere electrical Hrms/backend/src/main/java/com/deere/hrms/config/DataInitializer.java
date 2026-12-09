package com.deere.hrms.config;

import com.deere.hrms.corehr.entity.Organization;
import com.deere.hrms.corehr.repository.OrganizationRepository;
import com.deere.hrms.security.entity.User;
import com.deere.hrms.security.entity.UserRole;
import com.deere.hrms.security.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.CommandLineRunner;
import org.springframework.core.annotation.Order;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;

/**
 * Seeds a default organization and a super-admin account on first startup, and makes sure at least one
 * super admin always exists. Idempotent — safe to run on every boot.
 */
@Slf4j
@Component
@Order(1)
@RequiredArgsConstructor
public class DataInitializer implements CommandLineRunner {

    private static final String ADMIN_EMAIL = "admin@hrms.local";

    private final UserRepository userRepository;
    private final OrganizationRepository organizationRepository;
    private final PasswordEncoder passwordEncoder;

    @Override
    @Transactional
    public void run(String... args) {
        Organization org = seedOrganization();
        seedSuperAdmin();
        ensureSuperAdminExists();
        log.info("Data initialization complete. Default org '{}' ready.", org.getCode());
    }

    private Organization seedOrganization() {
        return organizationRepository.findByCode("ORG001")
                .orElseGet(() -> organizationRepository.save(Organization.builder()
                        .code("ORG001").name("Deere HRMS Demo Org").country("USA")
                        .city("Moline").active(true).build()));
    }

    private void seedSuperAdmin() {
        if (userRepository.existsByEmail(ADMIN_EMAIL)) {
            return;
        }
        User admin = User.builder()
                .employeeCode("ADMIN001")
                .email(ADMIN_EMAIL)
                .phoneNumber("+10000000000")
                .fullName("System Administrator")
                .passwordHash(passwordEncoder.encode("Admin@123"))
                .enabled(true)
                .role(UserRole.SUPER_ADMIN)
                .passwordUpdatedAt(Instant.now())
                .build();
        userRepository.save(admin);
        log.info("Seeded default super-admin: {} / Admin@123 (change after first login)", ADMIN_EMAIL);
    }

    /** Recovery guarantee: if no login is a super admin (for example after a migration), the seeded admin becomes one. */
    private void ensureSuperAdminExists() {
        if (userRepository.countByRole(UserRole.SUPER_ADMIN) > 0) {
            return;
        }
        userRepository.findByEmail(ADMIN_EMAIL).ifPresent(admin -> {
            admin.setRole(UserRole.SUPER_ADMIN);
            userRepository.save(admin);
            log.warn("No super admin existed; promoted {}", ADMIN_EMAIL);
        });
    }
}
