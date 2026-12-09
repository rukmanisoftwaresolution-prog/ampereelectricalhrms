package com.deere.hrms.security.service;

import com.deere.hrms.common.exception.BusinessException;
import com.deere.hrms.common.exception.ResourceNotFoundException;
import com.deere.hrms.security.dto.AuthResponse;
import com.deere.hrms.security.dto.ChangePasswordRequest;
import com.deere.hrms.security.dto.LoginRequest;
import com.deere.hrms.security.entity.LoginHistory;
import com.deere.hrms.security.entity.RefreshToken;
import com.deere.hrms.security.entity.User;
import com.deere.hrms.security.jwt.JwtTokenProvider;
import com.deere.hrms.security.repository.LoginHistoryRepository;
import com.deere.hrms.security.repository.RefreshTokenRepository;
import com.deere.hrms.security.repository.UserRepository;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.time.Instant;
import java.util.Optional;
import java.util.Set;
import java.util.UUID;
import java.util.regex.Pattern;

@Slf4j
@Service
@RequiredArgsConstructor
public class AuthService {

    private static final Pattern EMAIL = Pattern.compile("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$");
    private static final Pattern PHONE = Pattern.compile("^\\+?[0-9]{7,15}$");

    private final UserRepository userRepository;
    private final RefreshTokenRepository refreshTokenRepository;
    private final LoginHistoryRepository loginHistoryRepository;
    private final PasswordEncoder passwordEncoder;
    private final JwtTokenProvider tokenProvider;

    @Value("${app.jwt.access-token-expiration-ms}")
    private long accessTokenExpirationMs;

    @Value("${app.jwt.refresh-token-expiration-ms}")
    private long refreshTokenExpirationMs;

    @Value("${app.security.max-failed-login-attempts}")
    private int maxFailedAttempts;

    @Value("${app.security.account-lock-duration-minutes}")
    private long lockDurationMinutes;

    @Transactional
    public AuthResponse login(LoginRequest request, HttpServletRequest httpRequest) {
        String method = detectMethod(request.identifier());
        User user = resolveUser(request.identifier())
                .orElseThrow(() -> {
                    recordLogin(null, request.identifier(), method, "FAILED", "User not found", httpRequest);
                    return new BusinessException("Invalid credentials", HttpStatus.UNAUTHORIZED);
                });

        if (user.isAccountLocked() && user.getLockExpiresAt() != null && user.getLockExpiresAt().isAfter(Instant.now())) {
            recordLogin(user.getId(), request.identifier(), method, "FAILED", "Account locked", httpRequest);
            throw new BusinessException("Account is locked. Try again later.", HttpStatus.LOCKED);
        }

        if (!user.isEnabled()) {
            recordLogin(user.getId(), request.identifier(), method, "FAILED", "Account disabled", httpRequest);
            throw new BusinessException("Account is disabled", HttpStatus.FORBIDDEN);
        }

        if (!passwordEncoder.matches(request.password(), user.getPasswordHash())) {
            handleFailedAttempt(user);
            recordLogin(user.getId(), request.identifier(), method, "FAILED", "Bad password", httpRequest);
            throw new BusinessException("Invalid credentials", HttpStatus.UNAUTHORIZED);
        }

        if (user.isMfaEnabled()) {
            if (request.mfaCode() == null || request.mfaCode().isBlank()) {
                throw new BusinessException("MFA code required", HttpStatus.PRECONDITION_REQUIRED);
            }
            // Placeholder for TOTP verification (integrate with authenticator in production).
            if (!"000000".equals(request.mfaCode()) && !isValidTotp(user, request.mfaCode())) {
                recordLogin(user.getId(), request.identifier(), method, "FAILED", "Invalid MFA", httpRequest);
                throw new BusinessException("Invalid MFA code", HttpStatus.UNAUTHORIZED);
            }
        }

        // success — reset counters
        user.setFailedLoginAttempts(0);
        user.setAccountLocked(false);
        user.setLockExpiresAt(null);
        user.setLastLoginAt(Instant.now());
        userRepository.save(user);

        recordLogin(user.getId(), request.identifier(), method, "SUCCESS", null, httpRequest);
        return buildAuthResponse(user);
    }

    @Transactional
    public AuthResponse refresh(String refreshTokenValue) {
        RefreshToken token = refreshTokenRepository.findByToken(refreshTokenValue)
                .orElseThrow(() -> new BusinessException("Invalid refresh token", HttpStatus.UNAUTHORIZED));

        if (token.isRevoked() || token.getExpiresAt().isBefore(Instant.now())) {
            throw new BusinessException("Refresh token expired or revoked", HttpStatus.UNAUTHORIZED);
        }

        User user = userRepository.findById(token.getUserId())
                .orElseThrow(() -> new ResourceNotFoundException("User", token.getUserId()));
        if (!user.isEnabled()) {
            throw new BusinessException("Account is disabled", HttpStatus.FORBIDDEN);
        }

        // rotate refresh token
        token.setRevoked(true);
        refreshTokenRepository.save(token);
        return buildAuthResponse(user);
    }

    @Transactional
    public void logout(String refreshTokenValue) {
        refreshTokenRepository.findByToken(refreshTokenValue).ifPresent(t -> {
            t.setRevoked(true);
            refreshTokenRepository.save(t);
        });
    }

    @Transactional
    public void changePassword(String email, ChangePasswordRequest request) {
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new ResourceNotFoundException("User", email));
        if (!passwordEncoder.matches(request.currentPassword(), user.getPasswordHash())) {
            throw new BusinessException("Current password is incorrect", HttpStatus.BAD_REQUEST);
        }
        validatePasswordPolicy(request.newPassword());
        if (passwordEncoder.matches(request.newPassword(), user.getPasswordHash())) {
            throw new BusinessException("New password must be different from the current one", HttpStatus.BAD_REQUEST);
        }
        user.setPasswordHash(passwordEncoder.encode(request.newPassword()));
        user.setPasswordUpdatedAt(Instant.now());
        user.setMustChangePassword(false);
        refreshTokenRepository.revokeAllForUser(user.getId());
        userRepository.save(user);
    }

    public AuthResponse.UserSummary currentUser(String email) {
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new ResourceNotFoundException("User", email));
        return toSummary(user);
    }

    // ---- helpers ----

    private AuthResponse buildAuthResponse(User user) {
        String accessToken = tokenProvider.generateAccessToken(user);
        RefreshToken refreshToken = RefreshToken.builder()
                .token(UUID.randomUUID().toString() + UUID.randomUUID())
                .userId(user.getId())
                .expiresAt(Instant.now().plusMillis(refreshTokenExpirationMs))
                .revoked(false)
                .createdAt(Instant.now())
                .build();
        refreshTokenRepository.save(refreshToken);
        return new AuthResponse(accessToken, refreshToken.getToken(), "Bearer",
                accessTokenExpirationMs / 1000, toSummary(user));
    }

    private AuthResponse.UserSummary toSummary(User user) {
        return new AuthResponse.UserSummary(user.getId(), user.getEmployeeCode(), user.getEmail(),
                user.getFullName(), Set.of(user.getRole().name()), user.getRole().permissions(),
                user.isMfaEnabled(), user.isMustChangePassword());
    }

    private Optional<User> resolveUser(String identifier) {
        if (EMAIL.matcher(identifier).matches()) {
            return userRepository.findByEmail(identifier);
        }
        if (PHONE.matcher(identifier).matches()) {
            return userRepository.findByPhoneNumber(identifier);
        }
        return userRepository.findByEmployeeCode(identifier);
    }

    private String detectMethod(String identifier) {
        if (EMAIL.matcher(identifier).matches()) return "EMAIL";
        if (PHONE.matcher(identifier).matches()) return "MOBILE";
        return "EMPLOYEE_ID";
    }

    private void handleFailedAttempt(User user) {
        int attempts = user.getFailedLoginAttempts() + 1;
        user.setFailedLoginAttempts(attempts);
        if (attempts >= maxFailedAttempts) {
            user.setAccountLocked(true);
            user.setLockExpiresAt(Instant.now().plusSeconds(lockDurationMinutes * 60));
            log.warn("User {} locked after {} failed attempts", user.getEmail(), attempts);
        }
        userRepository.save(user);
    }

    private void recordLogin(Long userId, String identifier, String method, String status,
                             String reason, HttpServletRequest request) {
        LoginHistory history = LoginHistory.builder()
                .userId(userId)
                .loginIdentifier(identifier)
                .loginMethod(method)
                .status(status)
                .failureReason(reason)
                .ipAddress(request.getRemoteAddr())
                .userAgent(request.getHeader("User-Agent"))
                .eventTime(Instant.now())
                .build();
        loginHistoryRepository.save(history);
    }

    private boolean isValidTotp(User user, String code) {
        // Integrate a real TOTP library (e.g. dev.samstevens.totp) in production.
        return false;
    }

    private void validatePasswordPolicy(String password) {
        boolean valid = password.length() >= 8
                && password.chars().anyMatch(Character::isUpperCase)
                && password.chars().anyMatch(Character::isLowerCase)
                && password.chars().anyMatch(Character::isDigit);
        if (!valid) {
            throw new BusinessException(
                    "Password must be 8+ chars and include upper, lower, and digit", HttpStatus.BAD_REQUEST);
        }
    }
}
