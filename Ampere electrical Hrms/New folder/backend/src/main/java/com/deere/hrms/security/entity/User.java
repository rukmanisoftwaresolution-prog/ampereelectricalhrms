package com.deere.hrms.security.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

import java.time.Instant;

/**
 * Application user / login account. Linked 1:1 to an Employee record (optional for admin-only accounts).
 */
@Entity
@Table(name = "users", indexes = {
        @Index(name = "idx_users_email", columnList = "email"),
        @Index(name = "idx_users_employee_code", columnList = "employee_code"),
        @Index(name = "idx_users_phone", columnList = "phone_number")
})
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class User extends Auditable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    /** Business identifier used for Employee-ID login. */
    @Column(name = "employee_code", unique = true, length = 50)
    private String employeeCode;

    @Column(unique = true, nullable = false, length = 150)
    private String email;

    @Column(name = "phone_number", unique = true, length = 20)
    private String phoneNumber;

    @Column(name = "password_hash", nullable = false)
    private String passwordHash;

    @Column(name = "full_name", length = 150)
    private String fullName;

    @Builder.Default
    @Column(nullable = false)
    private boolean enabled = true;

    @Builder.Default
    @Column(name = "account_locked", nullable = false)
    private boolean accountLocked = false;

    @Builder.Default
    @Column(name = "mfa_enabled", nullable = false)
    private boolean mfaEnabled = false;

    @Column(name = "mfa_secret", length = 100)
    private String mfaSecret;

    @Builder.Default
    @Column(name = "failed_login_attempts", nullable = false)
    private int failedLoginAttempts = 0;

    @Column(name = "lock_expires_at")
    private Instant lockExpiresAt;

    @Column(name = "password_updated_at")
    private Instant passwordUpdatedAt;

    /** Set for system-issued temporary passwords; the user must choose their own before using the app. */
    @Builder.Default
    @Column(name = "must_change_password", nullable = false, columnDefinition = "boolean default false")
    private boolean mustChangePassword = false;

    @Column(name = "last_login_at")
    private Instant lastLoginAt;

    /** EMPLOYEE, ADMIN or SUPER_ADMIN; this single column decides what the login may do. */
    @Builder.Default
    @Enumerated(EnumType.STRING)
    @Column(name = "role", nullable = false, length = 20, columnDefinition = "varchar(20) default 'EMPLOYEE'")
    private UserRole role = UserRole.EMPLOYEE;
}
