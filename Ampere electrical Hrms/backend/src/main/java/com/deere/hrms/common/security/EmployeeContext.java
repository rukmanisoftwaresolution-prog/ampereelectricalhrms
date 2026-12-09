package com.deere.hrms.common.security;

import com.deere.hrms.common.exception.BusinessException;
import com.deere.hrms.corehr.entity.Employee;
import com.deere.hrms.corehr.repository.EmployeeRepository;
import com.deere.hrms.security.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Component;

import java.util.Optional;

/**
 * Resolves the Employee id for the authenticated principal (email), with an
 * optional explicit override used by HR/admin acting on behalf of others.
 */
@Component
@RequiredArgsConstructor
public class EmployeeContext {

    private final UserRepository userRepository;
    private final EmployeeRepository employeeRepository;

    /** The employee a login belongs to: the explicit user link, else a matching employee code, else a matching email. */
    public Optional<Employee> findCurrentEmployee(String currentEmail) {
        return userRepository.findByEmail(currentEmail).flatMap(u ->
                employeeRepository.findByUserId(u.getId())
                        .or(() -> u.getEmployeeCode() == null
                                ? Optional.empty() : employeeRepository.findByEmployeeCode(u.getEmployeeCode()))
                        .or(() -> employeeRepository.findByEmail(u.getEmail())));
    }
    public Long resolveEmployeeId(String currentEmail, Long requestedEmployeeId) {
        if (requestedEmployeeId != null) {
            return requestedEmployeeId;
        }
        return findCurrentEmployee(currentEmail)
                .map(e -> e.getId())
                .orElseThrow(() -> new BusinessException(
                        "No employee linked to current user; pass employeeId explicitly", HttpStatus.BAD_REQUEST));
    }
}
