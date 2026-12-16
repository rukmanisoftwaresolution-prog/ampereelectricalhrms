package com.deere.hrms.corehr.controller;

import com.deere.hrms.common.response.ApiResponse;
import com.deere.hrms.common.response.PageResponse;
import com.deere.hrms.common.exception.BusinessException;
import com.deere.hrms.common.security.EmployeeContext;
import com.deere.hrms.corehr.dto.CurrentEmployeeResponse;
import com.deere.hrms.corehr.dto.EmployeeRequest;
import com.deere.hrms.corehr.dto.EmployeeResponse;
import com.deere.hrms.corehr.dto.EmployeeStatusHistoryResponse;
import com.deere.hrms.corehr.dto.EmployeeStatusNoteRequest;
import com.deere.hrms.corehr.dto.RoleChangeRequest;
import com.deere.hrms.corehr.entity.EmployeeStatus;
import com.deere.hrms.corehr.service.EmployeeLoginService;
import com.deere.hrms.corehr.service.EmployeeService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Pageable;
import org.springframework.data.web.PageableDefault;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Tag(name = "Core HR - Employees", description = "Employee master data management")
@RestController
@RequestMapping("/v1/employees")
@RequiredArgsConstructor
public class EmployeeController {

    private final EmployeeService employeeService;
    private final EmployeeLoginService employeeLoginService;
    private final EmployeeContext employeeContext;

    @Operation(summary = "Create an employee")
    @PreAuthorize("hasAuthority('EMPLOYEE_WRITE')")
    @PostMapping
    public ResponseEntity<ApiResponse<EmployeeResponse>> create(@Valid @RequestBody EmployeeRequest request) {
        EmployeeResponse response = employeeService.create(request);
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.created(response, "Employee created"));
    }

    @Operation(summary = "Update an employee")
    @PreAuthorize("hasAuthority('EMPLOYEE_WRITE')")
    @PutMapping("/{id}")
    public ResponseEntity<ApiResponse<EmployeeResponse>> update(@PathVariable Long id,
                                                               @Valid @RequestBody EmployeeRequest request) {
        return ResponseEntity.ok(ApiResponse.ok(employeeService.update(id, request), "Employee updated"));
    }

    @Operation(summary = "The logged-in user's own employee record (null when none is linked)")
    @GetMapping("/me")
    public ResponseEntity<ApiResponse<CurrentEmployeeResponse>> me(@AuthenticationPrincipal String email) {
        CurrentEmployeeResponse current = employeeContext.findCurrentEmployee(email)
                .map(e -> new CurrentEmployeeResponse(e.getId(), e.getEmployeeCode(), e.getFullName()))
                .orElse(null);
        return ResponseEntity.ok(ApiResponse.ok(current, "Current employee"));
    }

    @Operation(summary = "Get an employee by id")
    @PreAuthorize("hasAuthority('EMPLOYEE_READ')")
    @GetMapping("/{id}")
    public ResponseEntity<ApiResponse<EmployeeResponse>> get(@PathVariable Long id) {
        return ResponseEntity.ok(ApiResponse.ok(employeeService.get(id), "Employee details"));
    }

    @Operation(summary = "Search employees with pagination and filters")
    @PreAuthorize("hasAuthority('EMPLOYEE_READ')")
    @GetMapping
    public ResponseEntity<ApiResponse<PageResponse<EmployeeResponse>>> search(
            @RequestParam(required = false) String search,
            @RequestParam(required = false) Long departmentId,
            @RequestParam(required = false) Long designationId,
            @RequestParam(required = false) EmployeeStatus status,
            @PageableDefault(size = 20, sort = "id") Pageable pageable) {
        PageResponse<EmployeeResponse> page =
                employeeService.search(search, departmentId, designationId, status, pageable);
        return ResponseEntity.ok(ApiResponse.ok(page, "Employees"));
    }

    @Operation(summary = "Update employee status (activate, resign, terminate, etc.)")
    @PreAuthorize("hasAuthority('EMPLOYEE_WRITE')")
    @PatchMapping("/{id}/status")
    public ResponseEntity<ApiResponse<EmployeeResponse>> updateStatus(@PathVariable Long id,
            @RequestParam EmployeeStatus status, @Valid @RequestBody(required = false) EmployeeStatusNoteRequest request) {
        if (request == null) {
            throw new BusinessException("A status change note is required", HttpStatus.BAD_REQUEST);
        }
        return ResponseEntity.ok(ApiResponse.ok(employeeService.updateStatus(id, status, request.note()), "Status updated"));
    }

    @Operation(summary = "Create a login for an employee who has none; the temporary password is shown once")
    @PreAuthorize("hasAuthority('EMPLOYEE_WRITE')")
    @PostMapping("/{id}/login")
    public ResponseEntity<ApiResponse<EmployeeLoginService.Credentials>> createLogin(@PathVariable Long id) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.created(employeeLoginService.provision(id), "Login created"));
    }

    @Operation(summary = "Reset an employee's password to a new temporary one, shown once")
    @PreAuthorize("hasAuthority('EMPLOYEE_WRITE')")
    @PostMapping("/{id}/login/reset-password")
    public ResponseEntity<ApiResponse<EmployeeLoginService.Credentials>> resetPassword(@PathVariable Long id) {
        return ResponseEntity.ok(ApiResponse.ok(employeeLoginService.resetPassword(id), "Password reset"));
    }

    @Operation(summary = "Change the role of an employee's login (Super Admin only)")
    @PreAuthorize("hasAuthority('ROLE_MANAGE')")
    @PutMapping("/{id}/login/role")
    public ResponseEntity<ApiResponse<Void>> changeRole(@PathVariable Long id,
            @Valid @RequestBody RoleChangeRequest request, @AuthenticationPrincipal String email) {
        employeeLoginService.changeRole(id, request.role(), email);
        return ResponseEntity.ok(ApiResponse.ok(null, "Role updated"));
    }

    @Operation(summary = "Get employee status change history")
    @PreAuthorize("hasAuthority('EMPLOYEE_WRITE')")
    @GetMapping("/{id}/status-history")
    public ResponseEntity<ApiResponse<List<EmployeeStatusHistoryResponse>>> statusHistory(@PathVariable Long id) {
        return ResponseEntity.ok(ApiResponse.ok(employeeService.getStatusHistory(id), "Status history"));
    }
}
