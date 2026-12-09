package com.deere.hrms.claims.controller;

import com.deere.hrms.claims.dto.ClaimDtos.*;
import com.deere.hrms.claims.entity.ExpenseClaim;
import com.deere.hrms.claims.entity.TravelRequest;
import com.deere.hrms.claims.service.ClaimAttachmentService;
import com.deere.hrms.claims.service.ClaimsService;
import com.deere.hrms.common.response.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ContentDisposition;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.nio.charset.StandardCharsets;
import java.util.List;

@Tag(name = "Travel & Claims", description = "Travel requests, expense/KM claims, approvals, settlement")
@RestController
@RequestMapping("/v1/claims")
@RequiredArgsConstructor
public class ClaimsController {

    private final ClaimsService service;
    private final ClaimAttachmentService attachments;

    // Travel
    @PreAuthorize("hasAuthority('CLAIM_WRITE')")
    @PostMapping("/travel")
    public ResponseEntity<ApiResponse<TravelRequest>> createTravel(@AuthenticationPrincipal String email,
            @Valid @RequestBody TravelRequestBody req) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.created(service.createTravel(email, req), "Travel requested"));
    }

    @PreAuthorize("hasAuthority('CLAIM_APPROVE')")
    @PatchMapping("/travel/{id}/status")
    public ResponseEntity<ApiResponse<TravelRequest>> decideTravel(@AuthenticationPrincipal String email,
            @PathVariable Long id, @RequestParam String status) {
        return ResponseEntity.ok(ApiResponse.ok(service.decideTravel(email, id, status), "Travel updated"));
    }

    @PreAuthorize("hasAuthority('CLAIM_READ')")
    @GetMapping("/travel")
    public ResponseEntity<ApiResponse<List<TravelRequest>>> myTravel(@AuthenticationPrincipal String email,
            @RequestParam(required = false) Long employeeId) {
        return ResponseEntity.ok(ApiResponse.ok(service.myTravel(email, employeeId), "Travel requests"));
    }

    // Expense claims
    @PreAuthorize("hasAuthority('CLAIM_WRITE')")
    @PostMapping
    public ResponseEntity<ApiResponse<ExpenseClaim>> submit(@AuthenticationPrincipal String email,
            @Valid @RequestBody ClaimRequest req) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.created(service.submitClaim(email, req), "Claim submitted"));
    }

    @PreAuthorize("hasAuthority('CLAIM_APPROVE')")
    @PatchMapping("/{id}/manager-decision")
    public ResponseEntity<ApiResponse<ExpenseClaim>> managerDecision(@AuthenticationPrincipal String email,
            @PathVariable Long id, @Valid @RequestBody ClaimDecision decision) {
        return ResponseEntity.ok(ApiResponse.ok(service.managerDecision(email, id, decision), "Manager decision"));
    }

    @PreAuthorize("hasAuthority('CLAIM_APPROVE')")
    @PatchMapping("/{id}/finance-decision")
    public ResponseEntity<ApiResponse<ExpenseClaim>> financeDecision(@AuthenticationPrincipal String email,
            @PathVariable Long id, @Valid @RequestBody ClaimDecision decision) {
        return ResponseEntity.ok(ApiResponse.ok(service.financeDecision(email, id, decision), "Finance decision"));
    }

    @PreAuthorize("hasAuthority('PAYROLL_PROCESS')")
    @PatchMapping("/{id}/settle")
    public ResponseEntity<ApiResponse<ExpenseClaim>> settle(@PathVariable Long id) {
        return ResponseEntity.ok(ApiResponse.ok(service.settle(id), "Claim settled"));
    }

    @PreAuthorize("hasAuthority('CLAIM_APPROVE')")
    @GetMapping("/pending")
    public ResponseEntity<ApiResponse<List<PendingClaim>>> pending(@AuthenticationPrincipal String email) {
        return ResponseEntity.ok(ApiResponse.ok(service.pendingFor(email), "Claims waiting for you"));
    }

    @PreAuthorize("hasAuthority('CLAIM_READ')")
    @GetMapping
    public ResponseEntity<ApiResponse<List<ExpenseClaim>>> myClaims(@AuthenticationPrincipal String email) {
        return ResponseEntity.ok(ApiResponse.ok(service.myClaims(email), "Claims"));
    }

    // Bills and attachments
    @PreAuthorize("hasAuthority('CLAIM_WRITE')")
    @PostMapping(value = "/{id}/attachments", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    public ResponseEntity<ApiResponse<AttachmentResponse>> upload(@AuthenticationPrincipal String email,
            @PathVariable Long id, @RequestPart("file") MultipartFile file) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.created(attachments.upload(email, id, file), "Bill attached"));
    }

    @PreAuthorize("hasAuthority('CLAIM_READ')")
    @GetMapping("/{id}/attachments")
    public ResponseEntity<ApiResponse<List<AttachmentResponse>>> attachmentsOf(
            @AuthenticationPrincipal String email, @PathVariable Long id) {
        return ResponseEntity.ok(ApiResponse.ok(attachments.list(email, id), "Bills"));
    }

    @PreAuthorize("hasAuthority('CLAIM_READ')")
    @GetMapping("/attachments/{attachmentId}/file")
    public ResponseEntity<byte[]> openAttachment(@AuthenticationPrincipal String email,
            @PathVariable Long attachmentId) {
        ClaimAttachmentService.FileContent file = attachments.open(email, attachmentId);
        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_DISPOSITION,
                        ContentDisposition.inline().filename(file.fileName(), StandardCharsets.UTF_8).build().toString())
                .header("Content-Security-Policy", "sandbox")
                .contentType(MediaType.parseMediaType(file.contentType()))
                .body(file.bytes());
    }

    @PreAuthorize("hasAuthority('CLAIM_WRITE')")
    @DeleteMapping("/attachments/{attachmentId}")
    public ResponseEntity<ApiResponse<Void>> deleteAttachment(@AuthenticationPrincipal String email,
            @PathVariable Long attachmentId) {
        attachments.delete(email, attachmentId);
        return ResponseEntity.ok(ApiResponse.ok(null, "Bill removed"));
    }
}
