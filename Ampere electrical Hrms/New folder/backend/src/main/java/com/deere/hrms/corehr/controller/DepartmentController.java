package com.deere.hrms.corehr.controller;

import com.deere.hrms.common.response.ApiResponse;
import com.deere.hrms.corehr.dto.DepartmentRequest;
import com.deere.hrms.corehr.dto.DepartmentResponse;
import com.deere.hrms.corehr.service.DepartmentService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Tag(name = "Core HR - Departments", description = "Department management")
@RestController
@RequestMapping("/v1/departments")
@RequiredArgsConstructor
public class DepartmentController {

    private final DepartmentService departmentService;

    @Operation(summary = "Create a department")
    @PreAuthorize("hasAuthority('DEPARTMENT_WRITE')")
    @PostMapping
    public ResponseEntity<ApiResponse<DepartmentResponse>> create(@Valid @RequestBody DepartmentRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.created(departmentService.create(request), "Department created"));
    }

    @Operation(summary = "Update a department")
    @PreAuthorize("hasAuthority('DEPARTMENT_WRITE')")
    @PutMapping("/{id}")
    public ResponseEntity<ApiResponse<DepartmentResponse>> update(@PathVariable Long id,
                                                                 @Valid @RequestBody DepartmentRequest request) {
        return ResponseEntity.ok(ApiResponse.ok(departmentService.update(id, request), "Department updated"));
    }

    @Operation(summary = "List departments by organization")
    @PreAuthorize("hasAuthority('DEPARTMENT_READ')")
    @GetMapping
    public ResponseEntity<ApiResponse<List<DepartmentResponse>>> list(@RequestParam Long orgId) {
        return ResponseEntity.ok(ApiResponse.ok(departmentService.listByOrg(orgId), "Departments"));
    }

    @Operation(summary = "Get a department by id")
    @PreAuthorize("hasAuthority('DEPARTMENT_READ')")
    @GetMapping("/{id}")
    public ResponseEntity<ApiResponse<DepartmentResponse>> get(@PathVariable Long id) {
        return ResponseEntity.ok(ApiResponse.ok(departmentService.get(id), "Department"));
    }

    @Operation(summary = "Deactivate a department")
    @PreAuthorize("hasAuthority('DEPARTMENT_WRITE')")
    @DeleteMapping("/{id}")
    public ResponseEntity<ApiResponse<Void>> deactivate(@PathVariable Long id) {
        departmentService.deactivate(id);
        return ResponseEntity.ok(ApiResponse.ok(null, "Department deactivated"));
    }
}
