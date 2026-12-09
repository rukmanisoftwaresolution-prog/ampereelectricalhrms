package com.deere.hrms.partners.dto;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;

public final class PartnerDtos {

    private PartnerDtos() {}

    /** The same form is used for clients and vendors; fields that do not apply are simply left empty. */
    public record PartnerRequest(
            @NotBlank(message = "Name is required") @Size(max = 150) String name,
            @Size(max = 100) String contactPerson,
            @Pattern(regexp = "^$|[0-9+() -]{7,20}", message = "Phone number looks wrong") String phone,
            @Email(message = "Email must be valid") @Size(max = 150) String email,
            @Size(max = 250) String addressLine,
            @Size(max = 80) String city,
            @Size(max = 80) String state,
            @Pattern(regexp = "^$|\\d{6}", message = "Pincode must be 6 digits") String pincode,
            @Pattern(regexp = "^$|\\d{2}[A-Za-z]{5}\\d{4}[A-Za-z][A-Za-z0-9]Z[A-Za-z0-9]",
                    message = "GSTIN must be 15 characters, like 21AOTPC9958A1ZW") String gstin,
            @Pattern(regexp = "^$|[A-Za-z]{5}\\d{4}[A-Za-z]", message = "PAN must look like AOTPC9958A") String pan,
            @Size(max = 50) String ourVendorCode,
            @Size(max = 80) String category,
            @Size(max = 100) String bankName,
            @Pattern(regexp = "^$|\\d{6,30}", message = "Bank account number must be 6 to 30 digits") String bankAccountNo,
            @Pattern(regexp = "^$|[A-Za-z]{4}0[A-Za-z0-9]{6}", message = "IFSC must look like SBIN0001234") String ifscCode,
            @Size(max = 500) String notes
    ) {}

    public record PartnerResponse(
            Long id,
            String kind,
            String code,
            String name,
            String contactPerson,
            String phone,
            String email,
            String addressLine,
            String city,
            String state,
            String pincode,
            String gstin,
            String pan,
            String ourVendorCode,
            String category,
            String bankName,
            String bankAccountNo,
            String ifscCode,
            String notes,
            boolean active
    ) {}
}
