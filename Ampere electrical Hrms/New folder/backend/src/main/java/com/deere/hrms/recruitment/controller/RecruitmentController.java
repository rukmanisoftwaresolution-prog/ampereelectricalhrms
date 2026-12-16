package com.deere.hrms.recruitment.controller;

import com.deere.hrms.common.response.ApiResponse;
import com.deere.hrms.common.response.PageResponse;
import com.deere.hrms.corehr.entity.Employee;
import com.deere.hrms.recruitment.dto.RecruitmentDtos.*;
import com.deere.hrms.recruitment.entity.*;
import com.deere.hrms.recruitment.service.RecruitmentService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Pageable;
import org.springframework.data.web.PageableDefault;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.List;

@Tag(name = "Recruitment & Onboarding", description = "ATS, offers and verification")
@RestController
@RequestMapping("/v1/recruitment")
@RequiredArgsConstructor
public class RecruitmentController {

    private final RecruitmentService service;

    // Candidates
    @PreAuthorize("hasAuthority('RECRUITMENT_WRITE')")
    @PostMapping("/candidates")
    public ResponseEntity<ApiResponse<Candidate>> create(@Valid @RequestBody CandidateRequest req) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.created(service.createCandidate(req), "Candidate created"));
    }

    @PreAuthorize("hasAuthority('RECRUITMENT_READ')")
    @GetMapping("/candidates")
    public ResponseEntity<ApiResponse<PageResponse<Candidate>>> search(
            @RequestParam(required = false) String search,
            @RequestParam(required = false) CandidateStatus status,
            @PageableDefault(size = 20) Pageable pageable) {
        return ResponseEntity.ok(ApiResponse.ok(service.searchCandidates(search, status, pageable), "Candidates"));
    }

    @PreAuthorize("hasAuthority('RECRUITMENT_READ')")
    @GetMapping("/candidates/{id}")
    public ResponseEntity<ApiResponse<Candidate>> get(@PathVariable Long id) {
        return ResponseEntity.ok(ApiResponse.ok(service.getCandidate(id), "Candidate"));
    }

    @PreAuthorize("hasAuthority('RECRUITMENT_WRITE')")
    @PatchMapping("/candidates/{id}/status")
    public ResponseEntity<ApiResponse<Candidate>> updateStatus(@PathVariable Long id,
            @RequestParam CandidateStatus status, @RequestParam(required = false) Integer rating) {
        return ResponseEntity.ok(ApiResponse.ok(service.updateCandidateStatus(id, status, rating), "Status updated"));
    }

    @PreAuthorize("hasAuthority('EMPLOYEE_WRITE')")
    @PostMapping("/candidates/{id}/convert")
    public ResponseEntity<ApiResponse<Employee>> convert(@PathVariable Long id,
            @RequestParam Long orgId, @RequestParam LocalDate joiningDate) {
        return ResponseEntity.status(HttpStatus.CREATED).body(
                ApiResponse.created(service.convertToEmployee(id, orgId, joiningDate), "Employee created"));
    }

    // Offers
    @PreAuthorize("hasAuthority('RECRUITMENT_WRITE')")
    @PostMapping("/offers")
    public ResponseEntity<ApiResponse<Offer>> createOffer(@Valid @RequestBody OfferRequest req) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.created(service.createOffer(req), "Offer created"));
    }

    @PreAuthorize("hasAuthority('RECRUITMENT_WRITE')")
    @PatchMapping("/offers/{id}/status")
    public ResponseEntity<ApiResponse<Offer>> offerStatus(@PathVariable Long id, @RequestParam String status) {
        return ResponseEntity.ok(ApiResponse.ok(service.updateOfferStatus(id, status), "Offer updated"));
    }

    @PreAuthorize("hasAuthority('RECRUITMENT_READ')")
    @GetMapping("/candidates/{candidateId}/offers")
    public ResponseEntity<ApiResponse<List<Offer>>> offers(@PathVariable Long candidateId) {
        return ResponseEntity.ok(ApiResponse.ok(service.offersForCandidate(candidateId), "Offers"));
    }

    // Verifications
    @PreAuthorize("hasAuthority('RECRUITMENT_WRITE')")
    @PostMapping("/verifications")
    public ResponseEntity<ApiResponse<CandidateVerification>> addVerification(
            @Valid @RequestBody VerificationRequest req) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.created(service.addVerification(req), "Verification added"));
    }

    @PreAuthorize("hasAuthority('RECRUITMENT_WRITE')")
    @PatchMapping("/verifications/{id}/status")
    public ResponseEntity<ApiResponse<CandidateVerification>> verifStatus(@PathVariable Long id,
            @RequestParam String status, @RequestParam(required = false) String remarks) {
        return ResponseEntity.ok(ApiResponse.ok(service.updateVerificationStatus(id, status, remarks), "Updated"));
    }

    @PreAuthorize("hasAuthority('RECRUITMENT_READ')")
    @GetMapping("/candidates/{candidateId}/verifications")
    public ResponseEntity<ApiResponse<List<CandidateVerification>>> verifs(@PathVariable Long candidateId) {
        return ResponseEntity.ok(ApiResponse.ok(service.verificationsForCandidate(candidateId), "Verifications"));
    }
}
