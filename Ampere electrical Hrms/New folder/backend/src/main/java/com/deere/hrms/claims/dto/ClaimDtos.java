package com.deere.hrms.claims.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

import java.math.BigDecimal;
import java.time.LocalDate;

public class ClaimDtos {

    public record TravelRequestBody(
            Long employeeId,
            @NotBlank String fromLocation,
            @NotBlank String toLocation,
            String purpose,
            @NotNull LocalDate fromDate,
            @NotNull LocalDate toDate,
            String mode,
            BigDecimal estimatedCost
    ) {}

    public record ClaimRequest(
            Long employeeId,
            Long travelRequestId,
            @NotBlank String category,
            String description,
            @NotNull LocalDate claimDate,
            Double kmDistance,
            BigDecimal ratePerKm,
            BigDecimal amount,
            String receiptUrl
    ) {}

    /** A claim waiting for the logged-in approver. */
    public record PendingClaim(
            Long id,
            Long employeeId,
            String employeeCode,
            String employeeName,
            String category,
            String description,
            LocalDate claimDate,
            BigDecimal amount,
            String status
    ) {}

    public record ClaimDecision(
            @NotBlank String decision,   // APPROVE or REJECT
            String remarks
    ) {}

    public record AttachmentResponse(
            Long id,
            Long claimId,
            String fileName,
            String contentType,
            long sizeBytes,
            java.time.Instant uploadedAt
    ) {}
}
