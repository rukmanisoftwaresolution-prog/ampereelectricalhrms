package com.deere.hrms.security.controller;

import com.deere.hrms.common.response.ApiResponse;
import com.deere.hrms.security.dto.AuthResponse;
import com.deere.hrms.security.dto.ChangePasswordRequest;
import com.deere.hrms.security.dto.LoginRequest;
import com.deere.hrms.security.dto.RefreshTokenRequest;
import com.deere.hrms.security.service.AuthService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

@Tag(name = "Authentication", description = "Login, token refresh, and password management")
@RestController
@RequestMapping("/v1/auth")
@RequiredArgsConstructor
public class AuthController {

    private final AuthService authService;

    @Operation(summary = "Login with Employee ID, email, or mobile number")
    @PostMapping("/login")
    public ResponseEntity<ApiResponse<AuthResponse>> login(@Valid @RequestBody LoginRequest request,
                                                           HttpServletRequest httpRequest) {
        AuthResponse response = authService.login(request, httpRequest);
        return ResponseEntity.ok(ApiResponse.ok(response, "Login successful"));
    }

    @Operation(summary = "Exchange a refresh token for a new access token")
    @PostMapping("/refresh-token")
    public ResponseEntity<ApiResponse<AuthResponse>> refresh(@Valid @RequestBody RefreshTokenRequest request) {
        AuthResponse response = authService.refresh(request.refreshToken());
        return ResponseEntity.ok(ApiResponse.ok(response, "Token refreshed"));
    }

    @Operation(summary = "Revoke a refresh token (logout)")
    @PostMapping("/logout")
    public ResponseEntity<ApiResponse<Void>> logout(@Valid @RequestBody RefreshTokenRequest request) {
        authService.logout(request.refreshToken());
        return ResponseEntity.ok(ApiResponse.ok(null, "Logged out"));
    }

    @Operation(summary = "Change the current user's password")
    @PostMapping("/change-password")
    public ResponseEntity<ApiResponse<Void>> changePassword(@AuthenticationPrincipal String email,
                                                            @Valid @RequestBody ChangePasswordRequest request) {
        authService.changePassword(email, request);
        return ResponseEntity.ok(ApiResponse.ok(null, "Password changed"));
    }

    @Operation(summary = "Get the currently authenticated user profile")
    @GetMapping("/me")
    public ResponseEntity<ApiResponse<AuthResponse.UserSummary>> me(@AuthenticationPrincipal String email) {
        return ResponseEntity.ok(ApiResponse.ok(authService.currentUser(email), "Current user"));
    }
}
