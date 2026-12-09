package com.deere.hrms.claims.service;

import com.deere.hrms.claims.dto.ClaimDtos.*;
import com.deere.hrms.claims.entity.ExpenseClaim;
import com.deere.hrms.claims.entity.TravelRequest;
import com.deere.hrms.claims.repository.ExpenseClaimRepository;
import com.deere.hrms.claims.repository.TravelRequestRepository;
import com.deere.hrms.common.exception.BusinessException;
import com.deere.hrms.common.exception.ResourceNotFoundException;
import com.deere.hrms.common.security.EmployeeContext;
import com.deere.hrms.corehr.entity.Employee;
import com.deere.hrms.corehr.repository.EmployeeRepository;
import com.deere.hrms.security.entity.User;
import com.deere.hrms.security.entity.UserRole;
import com.deere.hrms.security.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;

@Service
@RequiredArgsConstructor
public class ClaimsService {

    private final TravelRequestRepository travelRepository;
    private final ExpenseClaimRepository claimRepository;
    private final EmployeeContext employeeContext;
    private final EmployeeRepository employeeRepository;
    private final UserRepository userRepository;

    // ---- Travel requests ----
    @Transactional
    public TravelRequest createTravel(String email, TravelRequestBody req) {
        Long employeeId = employeeContext.resolveEmployeeId(email, req.employeeId());
        return travelRepository.save(TravelRequest.builder()
                .employeeId(employeeId).fromLocation(req.fromLocation()).toLocation(req.toLocation())
                .purpose(req.purpose()).fromDate(req.fromDate()).toDate(req.toDate())
                .mode(req.mode()).estimatedCost(req.estimatedCost()).status("PENDING").build());
    }

    @Transactional
    public TravelRequest decideTravel(String approverEmail, Long id, String status) {
        TravelRequest tr = travelRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("TravelRequest", id));
        tr.setStatus(status);
        tr.setApproverUserId(userId(approverEmail));
        return travelRepository.save(tr);
    }

    @Transactional(readOnly = true)
    public List<TravelRequest> myTravel(String email, Long employeeId) {
        Long id = employeeContext.resolveEmployeeId(email, employeeId);
        return travelRepository.findByEmployeeIdOrderByFromDateDesc(id);
    }

    // ---- Expense claims ----
    @Transactional
    public ExpenseClaim submitClaim(String email, ClaimRequest req) {
        // A claim is always filed for the logged-in user's own employee, whatever the request says.
        Employee employee = employeeContext.findCurrentEmployee(email)
                .orElseThrow(() -> new BusinessException(
                        "No employee profile is linked to your login", HttpStatus.BAD_REQUEST));
        LocalDate today = LocalDate.now();
        if (req.claimDate().isAfter(today)) {
            throw new BusinessException("Claim date cannot be in the future", HttpStatus.BAD_REQUEST);
        }
        if (req.claimDate().isBefore(today.minusMonths(1))) {
            throw new BusinessException("Claims can only be raised for expenses from the last month",
                    HttpStatus.BAD_REQUEST);
        }
        BigDecimal amount = req.amount();
        // KM-based / fuel claims are computed from distance * rate.
        if (req.kmDistance() != null && req.ratePerKm() != null) {
            amount = req.ratePerKm().multiply(BigDecimal.valueOf(req.kmDistance()));
        }
        if (amount == null) {
            throw new BusinessException("Amount or km/rate is required", HttpStatus.BAD_REQUEST);
        }
        if (amount.signum() <= 0) {
            throw new BusinessException("Amount must be greater than zero", HttpStatus.BAD_REQUEST);
        }
        // Employee: Admin (HR) then Super Admin. Admin: Super Admin only. Super Admin: nobody above, so approved.
        UserRole role = userRepository.findByEmail(email).map(User::getRole).orElse(UserRole.EMPLOYEE);
        String status = switch (role) {
            case EMPLOYEE -> "SUBMITTED";
            case ADMIN -> "MANAGER_APPROVED";
            case SUPER_ADMIN -> "FINANCE_APPROVED";
        };
        return claimRepository.save(ExpenseClaim.builder()
                .employeeId(employee.getId()).travelRequestId(req.travelRequestId())
                .category(req.category()).description(req.description()).claimDate(req.claimDate())
                .kmDistance(req.kmDistance()).ratePerKm(req.ratePerKm())
                .amount(amount).receiptUrl(req.receiptUrl()).status(status).build());
    }

    /** Step 1: an Admin (HR) approves or rejects an employee's claim. */
    @Transactional
    public ExpenseClaim managerDecision(String approverEmail, Long id, ClaimDecision decision) {
        ExpenseClaim claim = getClaim(id);
        if (!"SUBMITTED".equals(claim.getStatus())) {
            throw new BusinessException("Claim is not waiting for Admin (HR) approval", HttpStatus.CONFLICT);
        }
        User approver = requireApprover(approverEmail, claim, UserRole.ADMIN, "an Admin (HR)");
        claim.setManagerUserId(approver.getId());
        claim.setDecisionRemarks(decision.remarks());
        claim.setStatus("APPROVE".equalsIgnoreCase(decision.decision()) ? "MANAGER_APPROVED" : "REJECTED");
        return claimRepository.save(claim);
    }

    /** Step 2 (the only step for an Admin's own claim): a Super Admin gives the final approval or rejects. */
    @Transactional
    public ExpenseClaim financeDecision(String approverEmail, Long id, ClaimDecision decision) {
        ExpenseClaim claim = getClaim(id);
        if (!"MANAGER_APPROVED".equals(claim.getStatus())) {
            throw new BusinessException("Claim is not waiting for Super Admin approval", HttpStatus.CONFLICT);
        }
        User approver = requireApprover(approverEmail, claim, UserRole.SUPER_ADMIN, "a Super Admin");
        claim.setFinanceUserId(approver.getId());
        claim.setDecisionRemarks(decision.remarks());
        claim.setStatus("APPROVE".equalsIgnoreCase(decision.decision()) ? "FINANCE_APPROVED" : "REJECTED");
        return claimRepository.save(claim);
    }

    /** Claims the logged-in Admin (step 1) or Super Admin (step 2) can decide right now. */
    @Transactional(readOnly = true)
    public List<PendingClaim> pendingFor(String approverEmail) {
        User approver = userRepository.findByEmail(approverEmail)
                .orElseThrow(() -> new BusinessException("Approver account not found", HttpStatus.UNAUTHORIZED));
        String status = switch (approver.getRole()) {
            case ADMIN -> "SUBMITTED";
            case SUPER_ADMIN -> "MANAGER_APPROVED";
            case EMPLOYEE -> null;
        };
        if (status == null) {
            return List.of();
        }
        Long ownEmployeeId = employeeContext.findCurrentEmployee(approverEmail).map(Employee::getId).orElse(null);
        return claimRepository.findByStatusOrderByCreatedAtAsc(status).stream()
                .filter(c -> !c.getEmployeeId().equals(ownEmployeeId))
                .map(c -> {
                    Employee e = employeeRepository.findById(c.getEmployeeId()).orElse(null);
                    return new PendingClaim(c.getId(), c.getEmployeeId(),
                            e == null ? null : e.getEmployeeCode(), e == null ? null : e.getFullName(),
                            c.getCategory(), c.getDescription(), c.getClaimDate(), c.getAmount(), c.getStatus());
                })
                .toList();
    }

    private User requireApprover(String approverEmail, ExpenseClaim claim, UserRole needed, String label) {
        User approver = userRepository.findByEmail(approverEmail)
                .orElseThrow(() -> new BusinessException("Approver account not found", HttpStatus.UNAUTHORIZED));
        if (approver.getRole() != needed) {
            throw new BusinessException("This step must be decided by " + label, HttpStatus.FORBIDDEN);
        }
        Long ownEmployeeId = employeeContext.findCurrentEmployee(approverEmail).map(Employee::getId).orElse(null);
        if (claim.getEmployeeId().equals(ownEmployeeId)) {
            throw new BusinessException("You cannot decide your own claim", HttpStatus.FORBIDDEN);
        }
        return approver;
    }

    /** Settle an approved claim through payroll. */
    @Transactional
    public ExpenseClaim settle(Long id) {
        ExpenseClaim claim = getClaim(id);
        if (!"FINANCE_APPROVED".equals(claim.getStatus())) {
            throw new BusinessException("Only finance-approved claims can be settled", HttpStatus.CONFLICT);
        }
        claim.setStatus("PAID");
        return claimRepository.save(claim);
    }

    @Transactional(readOnly = true)
    public List<ExpenseClaim> myClaims(String email) {
        Long id = employeeContext.findCurrentEmployee(email).map(Employee::getId).orElse(null);
        return id == null ? List.of() : claimRepository.findByEmployeeIdOrderByCreatedAtDesc(id);
    }

    private ExpenseClaim getClaim(Long id) {
        return claimRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("ExpenseClaim", id));
    }

    private Long userId(String email) {
        return userRepository.findByEmail(email).map(u -> u.getId()).orElse(null);
    }
}
