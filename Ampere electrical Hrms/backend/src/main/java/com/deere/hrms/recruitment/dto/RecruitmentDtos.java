package com.deere.hrms.recruitment.dto;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

import java.math.BigDecimal;
import java.time.LocalDate;

public class RecruitmentDtos {

    public record CandidateRequest(
            @NotBlank String fullName,
            @NotBlank @Email String email,
            String phoneNumber,
            String appliedPosition,
            Double experienceYears,
            String source,
            String resumeUrl
    ) {}

    public record OfferRequest(
            @NotNull Long candidateId,
            Long designationId,
            Long departmentId,
            BigDecimal offeredCtc,
            LocalDate joiningDate,
            String offerLetterUrl
    ) {}

    public record VerificationRequest(
            @NotNull Long candidateId,
            @NotBlank String verificationKind,
            @NotBlank String verificationType,
            String documentUrl
    ) {}
}
