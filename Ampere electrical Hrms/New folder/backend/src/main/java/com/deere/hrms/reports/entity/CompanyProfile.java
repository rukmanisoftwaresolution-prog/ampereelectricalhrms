package com.deere.hrms.reports.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

/** Our own letterhead, tax and bank details printed on invoices. A single row (id 1). */
@Entity
@Table(name = "company_profile")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class CompanyProfile extends Auditable {

    public static final long SINGLE_ID = 1L;

    @Id
    private Long id;

    @Column(name = "company_name", nullable = false, length = 150)
    private String companyName;

    @Column(length = 250)
    private String tagline;

    @Column(name = "address_line1", length = 200)
    private String addressLine1;

    @Column(name = "address_line2", length = 200)
    private String addressLine2;

    @Column(length = 30)
    private String phone;

    @Column(length = 100)
    private String website;

    @Column(length = 150)
    private String email;

    @Column(length = 15)
    private String gstin;

    @Column(length = 10)
    private String pan;

    @Column(name = "bank_account_name", length = 150)
    private String bankAccountName;

    @Column(name = "bank_account_no", length = 30)
    private String bankAccountNo;

    @Column(name = "bank_name", length = 100)
    private String bankName;

    @Column(name = "bank_branch", length = 100)
    private String bankBranch;

    @Column(name = "ifsc_code", length = 11)
    private String ifscCode;

    @Column(length = 9)
    private String micr;

    @Column(name = "signature_line", length = 200)
    private String signatureLine;
}
