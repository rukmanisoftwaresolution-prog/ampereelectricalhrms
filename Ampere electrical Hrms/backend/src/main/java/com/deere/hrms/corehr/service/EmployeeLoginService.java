package com.deere.hrms.corehr.service;

import com.deere.hrms.common.exception.BusinessException;
import com.deere.hrms.common.exception.DuplicateResourceException;
import com.deere.hrms.common.exception.ResourceNotFoundException;
import com.deere.hrms.corehr.entity.Employee;
import com.deere.hrms.corehr.entity.EmployeeStatus;
import com.deere.hrms.corehr.repository.EmployeeRepository;
import com.deere.hrms.security.entity.User;
import com.deere.hrms.security.entity.UserRole;
import com.deere.hrms.security.repository.RefreshTokenRepository;
import com.deere.hrms.security.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.security.SecureRandom;
import java.time.Instant;
import java.util.ArrayList;
import java.util.Collections;
import java.util.EnumSet;
import java.util.List;
import java.util.Set;

/** Gives every employee a linked login account and keeps its access in step with the employee record. */
@Service
@RequiredArgsConstructor
public class EmployeeLoginService {

    /** Characters that are easy to misread (0/O, 1/l/I) are left out of temporary passwords. */
    private static final String UPPER = "ABCDEFGHJKLMNPQRSTUVWXYZ";
    private static final String LOWER = "abcdefghijkmnpqrstuvwxyz";
    private static final String DIGITS = "23456789";
    private static final int PASSWORD_LENGTH = 12;
    private static final SecureRandom RANDOM = new SecureRandom();
    /** Statuses in which an employee may sign in. */
    private static final Set<EmployeeStatus> LOGIN_ALLOWED = EnumSet.of(EmployeeStatus.ACTIVE, EmployeeStatus.ON_LEAVE);

    private final UserRepository userRepository;
    private final EmployeeRepository employeeRepository;
    private final RefreshTokenRepository refreshTokenRepository;
    private final PasswordEncoder passwordEncoder;

    /** What HR hands to the employee; the temporary password is never stored or shown again. */
    public record Credentials(String loginId, String email, String temporaryPassword) {}

    @Transactional
    public Credentials provision(Long employeeId) {
        return provision(getEmployee(employeeId));
    }

    @Transactional
    public Credentials provision(Employee employee) {
        if (employee.getUserId() != null) {
            throw new BusinessException("This employee already has a login", HttpStatus.CONFLICT);
        }
        String email = employee.getEmail().trim();
        if (userRepository.existsByEmail(email)) {
            throw new DuplicateResourceException("A login with this email already exists: " + email);
        }
        if (userRepository.existsByEmployeeCode(employee.getEmployeeCode())) {
            throw new DuplicateResourceException("A login with this employee code already exists: "
                    + employee.getEmployeeCode());
        }

        String temporaryPassword = generatePassword();
        User user = userRepository.save(User.builder()
                .employeeCode(employee.getEmployeeCode())
                .email(email)
                .phoneNumber(unusedPhone(employee.getPhoneNumber()))
                .fullName(employee.getFullName())
                .passwordHash(passwordEncoder.encode(temporaryPassword))
                .enabled(LOGIN_ALLOWED.contains(employee.getStatus()))
                .mustChangePassword(true)
                .role(UserRole.EMPLOYEE)
                .build());
        employee.setUserId(user.getId());
        employeeRepository.save(employee);
        return new Credentials(employee.getEmployeeCode(), email, temporaryPassword);
    }

    /** Issues a new temporary password, for an employee who has forgotten theirs. */
    @Transactional
    public Credentials resetPassword(Long employeeId) {
        Employee employee = getEmployee(employeeId);
        User user = employee.getUserId() == null ? null : userRepository.findById(employee.getUserId()).orElse(null);
        if (user == null) {
            throw new BusinessException("This employee has no login yet", HttpStatus.BAD_REQUEST);
        }
        String temporaryPassword = generatePassword();
        user.setPasswordHash(passwordEncoder.encode(temporaryPassword));
        user.setPasswordUpdatedAt(Instant.now());
        user.setMustChangePassword(true);
        user.setFailedLoginAttempts(0);
        user.setAccountLocked(false);
        user.setLockExpiresAt(null);
        userRepository.save(user);
        refreshTokenRepository.revokeAllForUser(user.getId());
        return new Credentials(employee.getEmployeeCode(), user.getEmail(), temporaryPassword);
    }

    /**
     * Changes the role stored on an employee's login. Nobody can change their own role, and the last
     * super admin cannot be demoted. The user is signed out everywhere so the new role applies at once.
     */
    @Transactional
    public void changeRole(Long employeeId, UserRole newRole, String callerEmail) {
        Employee employee = getEmployee(employeeId);
        User user = employee.getUserId() == null ? null : userRepository.findById(employee.getUserId()).orElse(null);
        if (user == null) {
            throw new BusinessException("This employee has no login yet", HttpStatus.BAD_REQUEST);
        }
        if (user.getEmail().equalsIgnoreCase(callerEmail)) {
            throw new BusinessException("You cannot change your own role", HttpStatus.FORBIDDEN);
        }
        if (user.getRole() == newRole) {
            return;
        }
        if (user.getRole() == UserRole.SUPER_ADMIN && userRepository.countByRole(UserRole.SUPER_ADMIN) <= 1) {
            throw new BusinessException("There must always be at least one Super Admin", HttpStatus.CONFLICT);
        }
        user.setRole(newRole);
        userRepository.save(user);
        refreshTokenRepository.revokeAllForUser(user.getId());
    }

    /** Enables or disables the login to match the employee's status. */
    @Transactional
    public void syncAccess(Employee employee) {
        if (employee.getUserId() == null) {
            return;
        }
        userRepository.findById(employee.getUserId()).ifPresent(user -> {
            boolean allowed = LOGIN_ALLOWED.contains(employee.getStatus());
            // An HR status change must never lock a system administrator out.
            if (!allowed && user.getRole() == UserRole.SUPER_ADMIN) {
                return;
            }
            if (user.isEnabled() != allowed) {
                user.setEnabled(allowed);
                userRepository.save(user);
            }
            if (!allowed) {
                refreshTokenRepository.revokeAllForUser(user.getId());
            }
        });
    }

    static String generatePassword() {
        List<Character> chars = new ArrayList<>();
        chars.add(pick(UPPER));
        chars.add(pick(LOWER));
        chars.add(pick(DIGITS));
        String all = UPPER + LOWER + DIGITS;
        while (chars.size() < PASSWORD_LENGTH) {
            chars.add(pick(all));
        }
        Collections.shuffle(chars, RANDOM);
        StringBuilder password = new StringBuilder();
        chars.forEach(password::append);
        return password.toString();
    }

    private static char pick(String alphabet) {
        return alphabet.charAt(RANDOM.nextInt(alphabet.length()));
    }

    /** Phone numbers are unique across logins; skip the number rather than fail when it is already taken. */
    private String unusedPhone(String phone) {
        if (phone == null || phone.isBlank()) {
            return null;
        }
        String trimmed = phone.trim();
        return userRepository.findByPhoneNumber(trimmed).isPresent() ? null : trimmed;
    }

    private Employee getEmployee(Long id) {
        return employeeRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("Employee", id));
    }
}
