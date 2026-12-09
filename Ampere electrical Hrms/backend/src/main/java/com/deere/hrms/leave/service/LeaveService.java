package com.deere.hrms.leave.service;

import com.deere.hrms.common.exception.BusinessException;
import com.deere.hrms.common.exception.DuplicateResourceException;
import com.deere.hrms.common.exception.ResourceNotFoundException;
import com.deere.hrms.common.security.EmployeeContext;
import com.deere.hrms.corehr.entity.Employee;
import com.deere.hrms.corehr.repository.EmployeeRepository;
import com.deere.hrms.leave.dto.LeaveDtos.*;
import com.deere.hrms.leave.entity.*;
import com.deere.hrms.leave.repository.*;
import com.deere.hrms.security.entity.User;
import com.deere.hrms.security.entity.UserRole;
import com.deere.hrms.security.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.Year;
import java.time.temporal.ChronoUnit;
import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class LeaveService {

    private final LeaveTypeRepository leaveTypeRepository;
    private final LeaveRequestRepository leaveRequestRepository;
    private final LeaveBalanceRepository leaveBalanceRepository;
    private final HolidayRepository holidayRepository;
    private final EmployeeContext employeeContext;
    private final UserRepository userRepository;
    private final EmployeeRepository employeeRepository;

    // ---- Leave types ----
    @Transactional
    public LeaveType createType(LeaveTypeRequest req) {
        if (leaveTypeRepository.existsByCode(req.code())) {
            throw new DuplicateResourceException("Leave type code exists: " + req.code());
        }
        return leaveTypeRepository.save(LeaveType.builder()
                .code(req.code()).name(req.name()).maxPerYear(req.maxPerYear())
                .paid(req.paid() == null || req.paid()).active(true).build());
    }

    @Transactional(readOnly = true)
    public List<LeaveType> listTypes() {
        return leaveTypeRepository.findAll();
    }

    // ---- Requests ----
    @Transactional
    public LeaveRequest requestLeave(String email, LeaveRequestBody req) {
        // A leave request is always filed for the logged-in user's own employee, whatever the request says.
        Long employeeId = employeeContext.findCurrentEmployee(email)
                .map(Employee::getId)
                .orElseThrow(() -> new BusinessException(
                        "No employee profile is linked to your login", HttpStatus.BAD_REQUEST));
        if (req.endDate().isBefore(req.startDate())) {
            throw new BusinessException("End date cannot be before start date", HttpStatus.BAD_REQUEST);
        }
        LocalDate today = LocalDate.now();
        if (req.startDate().isBefore(today)) {
            throw new BusinessException("Leave cannot start on a past date", HttpStatus.BAD_REQUEST);
        }
        if (req.endDate().isAfter(today.plusYears(1))) {
            throw new BusinessException("Leave cannot be requested more than one year ahead", HttpStatus.BAD_REQUEST);
        }
        LeaveType type = leaveTypeRepository.findById(req.leaveTypeId())
                .orElseThrow(() -> new ResourceNotFoundException("LeaveType", req.leaveTypeId()));
        int days = (int) (ChronoUnit.DAYS.between(req.startDate(), req.endDate()) + 1);

        // Same year as approval uses, so a request for next year is checked against next year's balance.
        LeaveBalance balance = getOrCreateBalance(employeeId, type, req.startDate().getYear());
        if (balance.getRemaining() < days) {
            throw new BusinessException(
                    "Insufficient leave balance (remaining " + balance.getRemaining() + ")", HttpStatus.BAD_REQUEST);
        }

        LeaveRequest saved = leaveRequestRepository.save(LeaveRequest.builder()
                .employeeId(employeeId).leaveTypeId(type.getId())
                .startDate(req.startDate()).endDate(req.endDate()).totalDays(days)
                .reason(req.reason()).status("PENDING").build());

        // A Super Admin has no one above them, so their own leave is approved straight away.
        User applicant = userRepository.findByEmail(email).orElse(null);
        if (applicant != null && applicant.getRole() == UserRole.SUPER_ADMIN) {
            approve(saved, applicant.getId(), "Auto-approved (Super Admin)");
            return leaveRequestRepository.save(saved);
        }
        return saved;
    }

    /**
     * One-step approval. An Admin (HR) approves employees' leave; an Admin's own leave needs a Super Admin;
     * a Super Admin's own leave is approved automatically when filed. Nobody decides their own request.
     */
    @Transactional
    public LeaveRequest decide(String approverEmail, Long requestId, LeaveDecision decision) {
        LeaveRequest request = leaveRequestRepository.findById(requestId)
                .orElseThrow(() -> new ResourceNotFoundException("LeaveRequest", requestId));
        if (!"PENDING".equals(request.getStatus())) {
            throw new BusinessException("Leave request is not pending", HttpStatus.CONFLICT);
        }
        User approver = userRepository.findByEmail(approverEmail)
                .orElseThrow(() -> new BusinessException("Approver account not found", HttpStatus.UNAUTHORIZED));
        deniedReason(approver, request).ifPresent(reason -> {
            throw new BusinessException(reason, HttpStatus.FORBIDDEN);
        });

        if ("APPROVED".equalsIgnoreCase(decision.decision())) {
            approve(request, approver.getId(), decision.remarks());
        } else {
            request.setStatus("REJECTED");
            request.setApproverUserId(approver.getId());
            request.setDecisionRemarks(decision.remarks());
        }
        return leaveRequestRepository.save(request);
    }

    /** Pending requests the logged-in approver is allowed to decide. */
    @Transactional(readOnly = true)
    public List<PendingLeave> pendingFor(String approverEmail) {
        User approver = userRepository.findByEmail(approverEmail)
                .orElseThrow(() -> new BusinessException("Approver account not found", HttpStatus.UNAUTHORIZED));
        return leaveRequestRepository.findByStatusOrderByStartDateAsc("PENDING").stream()
                .filter(r -> deniedReason(approver, r).isEmpty())
                .map(this::toPending)
                .toList();
    }

    private Optional<String> deniedReason(User approver, LeaveRequest request) {
        if (approver.getRole() == UserRole.EMPLOYEE) {
            return Optional.of("Only an Admin or Super Admin can decide leave requests");
        }
        Long approverEmployeeId = employeeContext.findCurrentEmployee(approver.getEmail())
                .map(Employee::getId).orElse(null);
        if (request.getEmployeeId().equals(approverEmployeeId)) {
            return Optional.of("You cannot decide your own leave request");
        }
        if (roleOfEmployee(request.getEmployeeId()) == UserRole.ADMIN && approver.getRole() != UserRole.SUPER_ADMIN) {
            return Optional.of("Leave requested by an Admin must be approved by a Super Admin");
        }
        return Optional.empty();
    }

    /** The role of the login behind an employee; employees without a login count as ordinary employees. */
    private UserRole roleOfEmployee(Long employeeId) {
        return employeeRepository.findById(employeeId)
                .map(Employee::getUserId)
                .flatMap(userRepository::findById)
                .map(User::getRole)
                .orElse(UserRole.EMPLOYEE);
    }

    /** Approves a request and deducts its days, refusing when the balance can no longer cover them. */
    private void approve(LeaveRequest request, Long approverUserId, String remarks) {
        LeaveType type = leaveTypeRepository.findById(request.getLeaveTypeId()).orElseThrow();
        LeaveBalance balance = getOrCreateBalance(request.getEmployeeId(), type, request.getStartDate().getYear());
        if (balance.getRemaining() < request.getTotalDays()) {
            throw new BusinessException("Cannot approve: only " + balance.getRemaining()
                    + " day(s) are left in this balance", HttpStatus.CONFLICT);
        }
        balance.setUsed(balance.getUsed() + request.getTotalDays());
        leaveBalanceRepository.save(balance);
        request.setStatus("APPROVED");
        request.setApproverUserId(approverUserId);
        request.setDecisionRemarks(remarks);
    }

    private PendingLeave toPending(LeaveRequest r) {
        Employee employee = employeeRepository.findById(r.getEmployeeId()).orElse(null);
        String typeName = leaveTypeRepository.findById(r.getLeaveTypeId()).map(LeaveType::getName).orElse("Leave");
        return new PendingLeave(r.getId(), r.getEmployeeId(),
                employee == null ? null : employee.getEmployeeCode(),
                employee == null ? null : employee.getFullName(),
                r.getLeaveTypeId(), typeName, r.getStartDate(), r.getEndDate(), r.getTotalDays(), r.getReason());
    }

    @Transactional
    public LeaveRequest cancel(String email, Long requestId) {
        LeaveRequest request = leaveRequestRepository.findById(requestId)
                .orElseThrow(() -> new ResourceNotFoundException("LeaveRequest", requestId));
        if ("APPROVED".equals(request.getStatus())) {
            LeaveType type = leaveTypeRepository.findById(request.getLeaveTypeId()).orElseThrow();
            LeaveBalance balance = getOrCreateBalance(request.getEmployeeId(), type, request.getStartDate().getYear());
            balance.setUsed(Math.max(0, balance.getUsed() - request.getTotalDays()));
            leaveBalanceRepository.save(balance);
        }
        request.setStatus("CANCELLED");
        return leaveRequestRepository.save(request);
    }

    @Transactional(readOnly = true)
    public List<LeaveRequest> myRequests(String email, Long employeeId) {
        Long id = employeeContext.resolveEmployeeId(email, employeeId);
        return leaveRequestRepository.findByEmployeeIdOrderByStartDateDesc(id);
    }

    @Transactional(readOnly = true)
    public List<LeaveBalance> balances(String email, Long employeeId) {
        Long id = employeeContext.resolveEmployeeId(email, employeeId);
        return leaveBalanceRepository.findByEmployeeIdAndLeaveYear(id, Year.now().getValue());
    }

    // ---- Holidays ----
    @Transactional
    public Holiday addHoliday(HolidayRequest req) {
        if (holidayRepository.existsByHolidayDate(req.holidayDate())) {
            throw new DuplicateResourceException("A holiday is already set for " + req.holidayDate());
        }
        return holidayRepository.save(Holiday.builder()
                .name(req.name().trim()).holidayDate(req.holidayDate())
                .optional(req.optional() != null && req.optional()).build());
    }

    @Transactional
    public void deleteHoliday(Long id) {
        if (!holidayRepository.existsById(id)) {
            throw new ResourceNotFoundException("Holiday", id);
        }
        holidayRepository.deleteById(id);
    }

    @Transactional(readOnly = true)
    public List<Holiday> holidays(int year) {
        return holidayRepository.findByHolidayDateBetweenOrderByHolidayDateAsc(
                LocalDate.of(year, 1, 1), LocalDate.of(year, 12, 31));
    }

    private LeaveBalance getOrCreateBalance(Long employeeId, LeaveType type, int year) {
        return leaveBalanceRepository
                .findByEmployeeIdAndLeaveTypeIdAndLeaveYear(employeeId, type.getId(), year)
                .orElseGet(() -> leaveBalanceRepository.save(LeaveBalance.builder()
                        .employeeId(employeeId).leaveTypeId(type.getId()).leaveYear(year)
                        .entitled(type.getMaxPerYear()).used(0).build()));
    }
}
