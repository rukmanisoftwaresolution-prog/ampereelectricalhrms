package com.deere.hrms.assets.controller;

import com.deere.hrms.assets.dto.AssetDtos.*;
import com.deere.hrms.assets.service.AssetService;
import com.deere.hrms.common.response.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Tag(name = "Assets", description = "Tools and equipment: who has what, and the full history")
@RestController
@RequestMapping("/v1/assets")
@RequiredArgsConstructor
public class AssetController {

    private final AssetService service;

    @PreAuthorize("hasAuthority('ASSET_WRITE')")
    @PostMapping
    public ResponseEntity<ApiResponse<AssetResponse>> create(@Valid @RequestBody AssetRequest req) {
        return ResponseEntity.status(HttpStatus.CREATED).body(ApiResponse.created(service.create(req), "Asset added"));
    }

    @PreAuthorize("hasAuthority('ASSET_WRITE')")
    @PutMapping("/{id}")
    public ResponseEntity<ApiResponse<AssetResponse>> update(@PathVariable Long id,
            @Valid @RequestBody AssetRequest req) {
        return ResponseEntity.ok(ApiResponse.ok(service.update(id, req), "Asset updated"));
    }

    @PreAuthorize("hasAuthority('ASSET_READ')")
    @GetMapping
    public ResponseEntity<ApiResponse<List<AssetResponse>>> list(@RequestParam(defaultValue = "") String search,
            @RequestParam(defaultValue = "") String status, @RequestParam(defaultValue = "") String category) {
        return ResponseEntity.ok(ApiResponse.ok(service.list(search, status, category), "Assets"));
    }

    @PreAuthorize("hasAuthority('ASSET_READ')")
    @GetMapping("/summary")
    public ResponseEntity<ApiResponse<AssetSummary>> summary() {
        return ResponseEntity.ok(ApiResponse.ok(service.summary(), "Asset summary"));
    }

    /** The assets the logged-in user has; open to every user. */
    @PreAuthorize("isAuthenticated()")
    @GetMapping("/mine")
    public ResponseEntity<ApiResponse<List<AssetResponse>>> mine(@AuthenticationPrincipal String email) {
        return ResponseEntity.ok(ApiResponse.ok(service.mine(email), "My assets"));
    }

    @PreAuthorize("hasAuthority('ASSET_READ')")
    @GetMapping("/{id}")
    public ResponseEntity<ApiResponse<AssetResponse>> get(@PathVariable Long id) {
        return ResponseEntity.ok(ApiResponse.ok(service.find(id), "Asset"));
    }

    @PreAuthorize("hasAuthority('ASSET_READ')")
    @GetMapping("/{id}/history")
    public ResponseEntity<ApiResponse<List<EventResponse>>> history(@PathVariable Long id) {
        return ResponseEntity.ok(ApiResponse.ok(service.history(id), "Asset history"));
    }

    @PreAuthorize("hasAuthority('ASSET_WRITE')")
    @PostMapping("/{id}/assign")
    public ResponseEntity<ApiResponse<AssetResponse>> assign(@PathVariable Long id,
            @Valid @RequestBody AssignRequest req) {
        return ResponseEntity.ok(ApiResponse.ok(service.assign(id, req), "Asset assigned"));
    }

    @PreAuthorize("hasAuthority('ASSET_WRITE')")
    @PostMapping("/{id}/return")
    public ResponseEntity<ApiResponse<AssetResponse>> returnAsset(@PathVariable Long id,
            @Valid @RequestBody ReturnRequest req) {
        return ResponseEntity.ok(ApiResponse.ok(service.returnAsset(id, req), "Asset returned"));
    }

    @PreAuthorize("hasAuthority('ASSET_WRITE')")
    @PostMapping("/{id}/status")
    public ResponseEntity<ApiResponse<AssetResponse>> status(@PathVariable Long id,
            @Valid @RequestBody StatusRequest req) {
        return ResponseEntity.ok(ApiResponse.ok(service.changeStatus(id, req), "Asset status changed"));
    }

    @PreAuthorize("hasAuthority('ASSET_READ')")
    @GetMapping("/employee/{employeeId}")
    public ResponseEntity<ApiResponse<List<AssetResponse>>> heldBy(@PathVariable Long employeeId) {
        return ResponseEntity.ok(ApiResponse.ok(service.heldBy(employeeId), "Assets held"));
    }

    @PreAuthorize("hasAuthority('ASSET_READ')")
    @GetMapping("/employee/{employeeId}/history")
    public ResponseEntity<ApiResponse<List<EventResponse>>> employeeHistory(@PathVariable Long employeeId) {
        return ResponseEntity.ok(ApiResponse.ok(service.employeeHistory(employeeId), "Employee asset history"));
    }
}
