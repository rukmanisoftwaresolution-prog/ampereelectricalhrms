package com.deere.hrms.recruitment.service;

import com.deere.hrms.common.exception.BusinessException;
import com.deere.hrms.common.exception.DuplicateResourceException;
import com.deere.hrms.common.exception.ResourceNotFoundException;
import com.deere.hrms.common.response.PageResponse;
import com.deere.hrms.corehr.entity.Employee;
import com.deere.hrms.corehr.entity.EmploymentType;
import com.deere.hrms.corehr.repository.EmployeeRepository;
import com.deere.hrms.corehr.service.EmployeeCodeGenerator;
import com.deere.hrms.recruitment.dto.RecruitmentDtos.*;
import com.deere.hrms.recruitment.entity.*;
import com.deere.hrms.recruitment.repository.*;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Pageable;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.List;

@Service
@RequiredArgsConstructor
public class RecruitmentService {

    private final CandidateRepository candidateRepository;
    private final OfferRepository offerRepository;
    private final CandidateVerificationRepository verificationRepository;
    private final EmployeeRepository employeeRepository;
    private final EmployeeCodeGenerator employeeCodeGenerator;

    // ---- Candidates (ATS) ----
    @Transactional
    public Candidate createCandidate(CandidateRequest req) {
        Candidate candidate = Candidate.builder()
                .fullName(req.fullName()).email(req.email()).phoneNumber(req.phoneNumber())
                .appliedPosition(req.appliedPosition()).experienceYears(req.experienceYears())
                .source(req.source()).resumeUrl(req.resumeUrl()).status(CandidateStatus.APPLIED)
                .build();
        return candidateRepository.save(candidate);
    }

    @Transactional(readOnly = true)
    public PageResponse<Candidate> searchCandidates(String search, CandidateStatus status, Pageable pageable) {
        return PageResponse.from(
            candidateRepository.search((search == null || search.isBlank()) ? "" : search, status, pageable),
                c -> c);
    }

    @Transactional(readOnly = true)
    public Candidate getCandidate(Long id) {
        return candidateRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Candidate", id));
    }

    @Transactional
    public Candidate updateCandidateStatus(Long id, CandidateStatus status, Integer rating) {
        Candidate candidate = getCandidate(id);
        candidate.setStatus(status);
        if (rating != null) candidate.setRating(rating);
        return candidateRepository.save(candidate);
    }

    /** Convert a hired candidate into an employee record. */
    @Transactional
    public Employee convertToEmployee(Long candidateId, Long orgId, LocalDate joiningDate) {
        Candidate candidate = getCandidate(candidateId);
        if (candidate.getConvertedEmployeeId() != null) {
            throw new BusinessException("Candidate already converted", HttpStatus.CONFLICT);
        }
        String[] parts = candidate.getFullName().split(" ", 2);
        Employee employee = Employee.builder()
                .employeeCode(employeeCodeGenerator.nextCode()).orgId(orgId)
                .firstName(parts[0]).lastName(parts.length > 1 ? parts[1] : parts[0])
                .email(candidate.getEmail()).phoneNumber(candidate.getPhoneNumber())
                .dateOfJoining(joiningDate).employmentType(EmploymentType.PERMANENT)
                .build();
        employee = employeeRepository.save(employee);
        candidate.setStatus(CandidateStatus.HIRED);
        candidate.setConvertedEmployeeId(employee.getId());
        candidateRepository.save(candidate);
        return employee;
    }

    // ---- Offers ----
    @Transactional
    public Offer createOffer(OfferRequest req) {
        getCandidate(req.candidateId());
        Offer offer = Offer.builder()
                .candidateId(req.candidateId()).designationId(req.designationId())
                .departmentId(req.departmentId()).offeredCtc(req.offeredCtc())
                .joiningDate(req.joiningDate()).offerLetterUrl(req.offerLetterUrl())
                .status("DRAFT").build();
        return offerRepository.save(offer);
    }

    @Transactional
    public Offer updateOfferStatus(Long id, String status) {
        Offer offer = offerRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Offer", id));
        offer.setStatus(status);
        if ("ACCEPTED".equals(status)) {
            updateCandidateStatus(offer.getCandidateId(), CandidateStatus.OFFERED, null);
        }
        return offerRepository.save(offer);
    }

    @Transactional(readOnly = true)
    public List<Offer> offersForCandidate(Long candidateId) {
        return offerRepository.findByCandidateId(candidateId);
    }

    // ---- Verifications ----
    @Transactional
    public CandidateVerification addVerification(VerificationRequest req) {
        getCandidate(req.candidateId());
        return verificationRepository.save(CandidateVerification.builder()
                .candidateId(req.candidateId()).verificationKind(req.verificationKind())
                .verificationType(req.verificationType()).documentUrl(req.documentUrl())
                .status("PENDING").build());
    }

    @Transactional
    public CandidateVerification updateVerificationStatus(Long id, String status, String remarks) {
        CandidateVerification v = verificationRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Verification", id));
        v.setStatus(status);
        v.setRemarks(remarks);
        return verificationRepository.save(v);
    }

    @Transactional(readOnly = true)
    public List<CandidateVerification> verificationsForCandidate(Long candidateId) {
        return verificationRepository.findByCandidateId(candidateId);
    }
}
