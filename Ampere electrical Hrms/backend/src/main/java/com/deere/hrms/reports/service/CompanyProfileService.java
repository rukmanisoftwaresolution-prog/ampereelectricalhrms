package com.deere.hrms.reports.service;

import com.deere.hrms.reports.entity.CompanyProfile;
import com.deere.hrms.reports.repository.CompanyProfileRepository;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/** Reads and updates the company details used on invoices; falls back to starter values until first saved. */
@Service
@RequiredArgsConstructor
public class CompanyProfileService {

    public record CompanyProfileDto(
            @NotBlank @Size(max = 150) String companyName,
            @Size(max = 250) String tagline,
            @Size(max = 200) String addressLine1,
            @Size(max = 200) String addressLine2,
            @Size(max = 30) String phone,
            @Size(max = 100) String website,
            @Size(max = 150) String email,
            @Pattern(regexp = "^$|^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z][1-9A-Z]Z[0-9A-Z]$", message = "GSTIN must be 15 characters, e.g. 21AOTPC9958A1ZW") String gstin,
            @Pattern(regexp = "^$|^[A-Z]{5}[0-9]{4}[A-Z]$", message = "PAN must be 10 characters, e.g. AOTPC9958A") String pan,
            @Size(max = 150) String bankAccountName,
            @Pattern(regexp = "^$|^[0-9]{6,30}$", message = "Account number must be digits only") String bankAccountNo,
            @Size(max = 100) String bankName,
            @Size(max = 100) String bankBranch,
            @Pattern(regexp = "^$|^[A-Z]{4}0[A-Z0-9]{6}$", message = "IFSC must be 11 characters, e.g. CNRB0006109") String ifscCode,
            @Pattern(regexp = "^$|^[0-9]{9}$", message = "MICR must be 9 digits") String micr,
            @Size(max = 200) String signatureLine) {
    }

    private final CompanyProfileRepository repository;

    @Value("${app.company.name:AMPERE ELECTRICALS}")
    private String defaultName;

    @Transactional(readOnly = true)
    public CompanyProfileDto get() {
        return repository.findById(CompanyProfile.SINGLE_ID).map(this::toDto).orElseGet(this::defaults);
    }

    @Transactional
    public CompanyProfileDto update(CompanyProfileDto in) {
        CompanyProfile p = repository.findById(CompanyProfile.SINGLE_ID)
                .orElseGet(() -> CompanyProfile.builder().id(CompanyProfile.SINGLE_ID).build());
        p.setCompanyName(in.companyName().trim());
        p.setTagline(clean(in.tagline()));
        p.setAddressLine1(clean(in.addressLine1()));
        p.setAddressLine2(clean(in.addressLine2()));
        p.setPhone(clean(in.phone()));
        p.setWebsite(clean(in.website()));
        p.setEmail(clean(in.email()));
        p.setGstin(clean(in.gstin()));
        p.setPan(clean(in.pan()));
        p.setBankAccountName(clean(in.bankAccountName()));
        p.setBankAccountNo(clean(in.bankAccountNo()));
        p.setBankName(clean(in.bankName()));
        p.setBankBranch(clean(in.bankBranch()));
        p.setIfscCode(clean(in.ifscCode()));
        p.setMicr(clean(in.micr()));
        p.setSignatureLine(clean(in.signatureLine()));
        return toDto(repository.save(p));
    }

    private String clean(String v) {
        return v == null || v.isBlank() ? null : v.trim();
    }

    private CompanyProfileDto toDto(CompanyProfile p) {
        return new CompanyProfileDto(p.getCompanyName(), p.getTagline(), p.getAddressLine1(), p.getAddressLine2(),
                p.getPhone(), p.getWebsite(), p.getEmail(), p.getGstin(), p.getPan(), p.getBankAccountName(),
                p.getBankAccountNo(), p.getBankName(), p.getBankBranch(), p.getIfscCode(), p.getMicr(),
                p.getSignatureLine());
    }

    private CompanyProfileDto defaults() {
        return new CompanyProfileDto(defaultName, "In the business of electrical materials supply & services",
                "Regd. Office: Baidyanath Nagar, 1st Lane,", "Berhampur, Ganjam. Pin-760010",
                "+91 8688386229", "ampereelectricals.in", "info@ampereelectricals.in",
                "21AOTPC9958A1ZW", "AOTPC9958A", "AMPERE ELECTRICALS", "120014927572", "Canara Bank",
                "Berhampur Bijipur", "CNRB0002839", "760015003", "Berhampur, Ganjam, Odisha");
    }
}
