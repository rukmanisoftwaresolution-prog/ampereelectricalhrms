package com.deere.hrms.corehr.controller;

import com.deere.hrms.common.response.ApiResponse;
import com.deere.hrms.corehr.dto.LocationRequest;
import com.deere.hrms.corehr.dto.LocationResponse;
import com.deere.hrms.corehr.dto.SubLocationRequest;
import com.deere.hrms.corehr.dto.SubLocationResponse;
import com.deere.hrms.corehr.service.LocationService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/** Role-based permissions are intentionally not enforced here yet; any authenticated user has access. */
@Tag(name = "Core HR - Locations", description = "Locations and their sub locations")
@RestController
@RequestMapping("/v1/locations")
@RequiredArgsConstructor
public class LocationController {

    private final LocationService locationService;

    @Operation(summary = "List locations with their sub locations")
    @GetMapping
    public ResponseEntity<ApiResponse<List<LocationResponse>>> list(@RequestParam Long orgId) {
        return ResponseEntity.ok(ApiResponse.ok(locationService.listByOrg(orgId), "Locations"));
    }

    @Operation(summary = "Create a location")
    @PostMapping
    public ResponseEntity<ApiResponse<LocationResponse>> create(@Valid @RequestBody LocationRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.created(locationService.create(request), "Location created"));
    }

    @Operation(summary = "Deactivate a location and its sub locations")
    @DeleteMapping("/{id}")
    public ResponseEntity<ApiResponse<Void>> deactivate(@PathVariable Long id) {
        locationService.deactivate(id);
        return ResponseEntity.ok(ApiResponse.ok(null, "Location deactivated"));
    }

    @Operation(summary = "Reactivate a location and its sub locations")
    @PostMapping("/{id}/reactivate")
    public ResponseEntity<ApiResponse<Void>> reactivate(@PathVariable Long id) {
        locationService.reactivate(id);
        return ResponseEntity.ok(ApiResponse.ok(null, "Location reactivated"));
    }

    @Operation(summary = "Add a sub location under a location")
    @PostMapping("/{id}/sub-locations")
    public ResponseEntity<ApiResponse<SubLocationResponse>> addSubLocation(
            @PathVariable Long id, @Valid @RequestBody SubLocationRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.created(locationService.addSubLocation(id, request), "Sub location created"));
    }

    @Operation(summary = "Update a sub location's name and coordinates")
    @PutMapping("/sub-locations/{subLocationId}")
    public ResponseEntity<ApiResponse<SubLocationResponse>> updateSubLocation(
            @PathVariable Long subLocationId, @Valid @RequestBody SubLocationRequest request) {
        return ResponseEntity.ok(ApiResponse.ok(
                locationService.updateSubLocation(subLocationId, request), "Sub location updated"));
    }

    @Operation(summary = "Deactivate a sub location")
    @DeleteMapping("/sub-locations/{subLocationId}")
    public ResponseEntity<ApiResponse<Void>> deactivateSubLocation(@PathVariable Long subLocationId) {
        locationService.deactivateSubLocation(subLocationId);
        return ResponseEntity.ok(ApiResponse.ok(null, "Sub location deactivated"));
    }
}
