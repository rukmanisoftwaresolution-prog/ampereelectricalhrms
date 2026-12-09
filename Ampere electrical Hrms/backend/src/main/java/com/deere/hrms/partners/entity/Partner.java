package com.deere.hrms.partners.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

/** A client (we work for them) or a vendor (we buy from them), kept in one table. */
@Entity
@Table(name = "business_partners", indexes = @Index(name = "idx_partner_kind", columnList = "kind"))
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Partner extends Auditable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 10)
    private PartnerKind kind;

    /** Generated: CL-0001 for clients, VN-0001 for vendors. */
    @Column(nullable = false, unique = true, length = 20)
    private String code;

    @Column(nullable = false, length = 150)
    private String name;

    @Column(name = "contact_person", length = 100)
    private String contactPerson;

    @Column(length = 20)
    private String phone;

    @Column(length = 150)
    private String email;

    @Column(name = "address_line", length = 250)
    private String addressLine;

    @Column(length = 80)
    private String city;

    @Column(length = 80)
    private String state;

    @Column(length = 10)
    private String pincode;

    @Column(length = 15)
    private String gstin;

    @Column(length = 10)
    private String pan;

    /** Clients: the vendor code the client has given us in their own system. */
    @Column(name = "our_vendor_code", length = 50)
    private String ourVendorCode;

    /** Vendors: what they supply, for example Cables or Transport. */
    @Column(length = 80)
    private String category;

    @Column(name = "bank_name", length = 100)
    private String bankName;

    @Column(name = "bank_account_no", length = 30)
    private String bankAccountNo;

    @Column(name = "ifsc_code", length = 15)
    private String ifscCode;

    @Column(length = 500)
    private String notes;

    @Builder.Default
    @Column(nullable = false)
    private boolean active = true;
}
