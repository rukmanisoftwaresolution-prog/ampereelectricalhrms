package com.deere.hrms.partners.controller;

import com.deere.hrms.common.response.ApiResponse;
import com.deere.hrms.partners.dto.PartnerDtos.PartnerRequest;
import com.deere.hrms.partners.dto.PartnerDtos.PartnerResponse;
import com.deere.hrms.partners.entity.PartnerKind;
import com.deere.hrms.partners.service.PartnerService;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/** Clients and vendors share one set of endpoints: /v1/partners/clients and /v1/partners/vendors. */
@Tag(name = "Clients & Vendors", description = "Business partner details")
@RestController
@RequestMapping("/v1/partners/{kind}")
@RequiredArgsConstructor
public class PartnerController {

    private final PartnerService service;

    @PreAuthorize("hasAuthority('PARTNER_READ')")
    @GetMapping
    public ResponseEntity<ApiResponse<List<PartnerResponse>>> list(@PathVariable String kind,
            @RequestParam(defaultValue = "") String search,
            @RequestParam(defaultValue = "false") boolean includeInactive) {
        return ResponseEntity.ok(ApiResponse.ok(
                service.list(PartnerKind.fromPath(kind), search, includeInactive), "Partners"));
    }

    @PreAuthorize("hasAuthority('PARTNER_WRITE')")
    @PostMapping
    public ResponseEntity<ApiResponse<PartnerResponse>> create(@PathVariable String kind,
            @Valid @RequestBody PartnerRequest req) {
        return ResponseEntity.status(HttpStatus.CREATED).body(ApiResponse.created(
                service.create(PartnerKind.fromPath(kind), req), "Added"));
    }

    @PreAuthorize("hasAuthority('PARTNER_WRITE')")
    @PutMapping("/{id}")
    public ResponseEntity<ApiResponse<PartnerResponse>> update(@PathVariable String kind, @PathVariable Long id,
            @Valid @RequestBody PartnerRequest req) {
        return ResponseEntity.ok(ApiResponse.ok(service.update(PartnerKind.fromPath(kind), id, req), "Updated"));
    }

    @PreAuthorize("hasAuthority('PARTNER_WRITE')")
    @PostMapping("/{id}/deactivate")
    public ResponseEntity<ApiResponse<PartnerResponse>> deactivate(@PathVariable String kind, @PathVariable Long id) {
        return ResponseEntity.ok(ApiResponse.ok(service.setActive(PartnerKind.fromPath(kind), id, false), "Deactivated"));
    }

    @PreAuthorize("hasAuthority('PARTNER_WRITE')")
    @PostMapping("/{id}/reactivate")
    public ResponseEntity<ApiResponse<PartnerResponse>> reactivate(@PathVariable String kind, @PathVariable Long id) {
        return ResponseEntity.ok(ApiResponse.ok(service.setActive(PartnerKind.fromPath(kind), id, true), "Reactivated"));
    }
}
