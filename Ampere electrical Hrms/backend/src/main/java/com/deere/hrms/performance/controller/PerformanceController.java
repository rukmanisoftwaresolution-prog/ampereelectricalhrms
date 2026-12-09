package com.deere.hrms.performance.controller;

import com.deere.hrms.common.response.ApiResponse;
import com.deere.hrms.performance.dto.PerformanceDtos.*;
import com.deere.hrms.performance.entity.Goal;
import com.deere.hrms.performance.entity.PerformanceReview;
import com.deere.hrms.performance.service.PerformanceService;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Tag(name = "Performance", description = "Goals (OKR/KPI), reviews, ratings, history")
@RestController
@RequestMapping("/v1/performance")
@RequiredArgsConstructor
public class PerformanceController {

    private final PerformanceService service;

    @PreAuthorize("hasAuthority('PERFORMANCE_WRITE')")
    @PostMapping("/goals")
    public ResponseEntity<ApiResponse<Goal>> createGoal(@AuthenticationPrincipal String email,
            @Valid @RequestBody GoalRequest req) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.created(service.createGoal(email, req), "Goal created"));
    }

    @PreAuthorize("hasAuthority('PERFORMANCE_WRITE')")
    @PatchMapping("/goals/{id}/progress")
    public ResponseEntity<ApiResponse<Goal>> progress(@PathVariable Long id,
            @Valid @RequestBody GoalProgress req) {
        return ResponseEntity.ok(ApiResponse.ok(service.updateProgress(id, req), "Progress updated"));
    }

    @PreAuthorize("hasAuthority('PERFORMANCE_READ')")
    @GetMapping("/goals")
    public ResponseEntity<ApiResponse<List<Goal>>> myGoals(@AuthenticationPrincipal String email,
            @RequestParam(required = false) Long employeeId) {
        return ResponseEntity.ok(ApiResponse.ok(service.myGoals(email, employeeId), "Goals"));
    }

    @PreAuthorize("hasAuthority('PERFORMANCE_WRITE')")
    @PostMapping("/reviews")
    public ResponseEntity<ApiResponse<PerformanceReview>> createReview(@AuthenticationPrincipal String email,
            @Valid @RequestBody ReviewRequest req) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.created(service.createReview(email, req), "Review created"));
    }

    @PreAuthorize("hasAuthority('PERFORMANCE_WRITE')")
    @PatchMapping("/reviews/{id}/finalize")
    public ResponseEntity<ApiResponse<PerformanceReview>> finalizeReview(@PathVariable Long id) {
        return ResponseEntity.ok(ApiResponse.ok(service.finalizeReview(id), "Review finalized"));
    }

    @PreAuthorize("hasAuthority('PERFORMANCE_READ')")
    @GetMapping("/reviews")
    public ResponseEntity<ApiResponse<List<PerformanceReview>>> history(@AuthenticationPrincipal String email,
            @RequestParam(required = false) Long employeeId) {
        return ResponseEntity.ok(ApiResponse.ok(service.history(email, employeeId), "Performance history"));
    }
}
