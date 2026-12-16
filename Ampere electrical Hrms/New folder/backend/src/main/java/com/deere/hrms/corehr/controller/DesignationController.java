package com.deere.hrms.corehr.controller;

import com.deere.hrms.common.response.ApiResponse;
import com.deere.hrms.corehr.dto.DesignationRequest;
import com.deere.hrms.corehr.dto.DesignationResponse;
import com.deere.hrms.corehr.service.DesignationService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Tag(name = "Core HR - Designations", description = "Designation management")
@RestController
@RequestMapping("/v1/designations")
@RequiredArgsConstructor
public class DesignationController {

    private final DesignationService designationService;

    @Operation(summary = "Create a designation")
    @PreAuthorize("hasAuthority('DESIGNATION_WRITE')")
    @PostMapping
    public ResponseEntity<ApiResponse<DesignationResponse>> create(@Valid @RequestBody DesignationRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.created(designationService.create(request), "Designation created"));
    }

    @Operation(summary = "Update a designation")
    @PreAuthorize("hasAuthority('DESIGNATION_WRITE')")
    @PutMapping("/{id}")
    public ResponseEntity<ApiResponse<DesignationResponse>> update(@PathVariable Long id,
                                                                  @Valid @RequestBody DesignationRequest request) {
        return ResponseEntity.ok(ApiResponse.ok(designationService.update(id, request), "Designation updated"));
    }

    @Operation(summary = "List designations by organization")
    @PreAuthorize("hasAuthority('DESIGNATION_READ')")
    @GetMapping
    public ResponseEntity<ApiResponse<List<DesignationResponse>>> list(@RequestParam Long orgId) {
        return ResponseEntity.ok(ApiResponse.ok(designationService.listByOrg(orgId), "Designations"));
    }

    @Operation(summary = "Deactivate a designation")
    @PreAuthorize("hasAuthority('DESIGNATION_WRITE')")
    @DeleteMapping("/{id}")
    public ResponseEntity<ApiResponse<Void>> deactivate(@PathVariable Long id) {
        designationService.deactivate(id);
        return ResponseEntity.ok(ApiResponse.ok(null, "Designation deactivated"));
    }
}
