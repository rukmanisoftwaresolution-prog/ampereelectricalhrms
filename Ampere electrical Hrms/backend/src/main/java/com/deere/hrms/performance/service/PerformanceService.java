package com.deere.hrms.performance.service;

import com.deere.hrms.common.exception.ResourceNotFoundException;
import com.deere.hrms.common.security.EmployeeContext;
import com.deere.hrms.performance.dto.PerformanceDtos.*;
import com.deere.hrms.performance.entity.Goal;
import com.deere.hrms.performance.entity.PerformanceReview;
import com.deere.hrms.performance.repository.GoalRepository;
import com.deere.hrms.performance.repository.PerformanceReviewRepository;
import com.deere.hrms.security.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class PerformanceService {

    private final GoalRepository goalRepository;
    private final PerformanceReviewRepository reviewRepository;
    private final EmployeeContext employeeContext;
    private final UserRepository userRepository;

    @Transactional
    public Goal createGoal(String email, GoalRequest req) {
        Long employeeId = employeeContext.resolveEmployeeId(email, req.employeeId());
        return goalRepository.save(Goal.builder()
                .employeeId(employeeId).title(req.title()).description(req.description())
                .goalType(req.goalType()).period(req.period()).target(req.target())
                .progressPct(0).status("ACTIVE").build());
    }

    @Transactional
    public Goal updateProgress(Long id, GoalProgress req) {
        Goal goal = goalRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Goal", id));
        goal.setProgressPct(req.progressPct());
        if (req.status() != null) goal.setStatus(req.status());
        if (req.rating() != null) goal.setRating(req.rating());
        if (req.progressPct() >= 100 && goal.getStatus().equals("ACTIVE")) {
            goal.setStatus("COMPLETED");
        }
        return goalRepository.save(goal);
    }

    @Transactional(readOnly = true)
    public List<Goal> myGoals(String email, Long employeeId) {
        Long id = employeeContext.resolveEmployeeId(email, employeeId);
        return goalRepository.findByEmployeeIdOrderByCreatedAtDesc(id);
    }

    @Transactional
    public PerformanceReview createReview(String reviewerEmail, ReviewRequest req) {
        Long reviewerId = userRepository.findByEmail(reviewerEmail).map(u -> u.getId()).orElse(null);
        return reviewRepository.save(PerformanceReview.builder()
                .employeeId(req.employeeId()).period(req.period()).reviewerUserId(reviewerId)
                .rating(req.rating()).strengths(req.strengths()).improvements(req.improvements())
                .status("SUBMITTED").build());
    }

    @Transactional
    public PerformanceReview finalizeReview(Long id) {
        PerformanceReview review = reviewRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("PerformanceReview", id));
        review.setStatus("FINALIZED");
        return reviewRepository.save(review);
    }

    @Transactional(readOnly = true)
    public List<PerformanceReview> history(String email, Long employeeId) {
        Long id = employeeContext.resolveEmployeeId(email, employeeId);
        return reviewRepository.findByEmployeeIdOrderByPeriodDesc(id);
    }
}
