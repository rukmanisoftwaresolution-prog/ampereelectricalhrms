package com.deere.hrms.corehr.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDate;

@Entity
@Table(name = "employee_documents", indexes = {
        @Index(name = "idx_emp_doc_employee", columnList = "employee_id")
})
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class EmployeeDocument extends Auditable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "employee_id", nullable = false)
    private Long employeeId;

    /** AADHAAR, PAN, PASSPORT, DEGREE, OFFER_LETTER, etc. */
    @Column(name = "document_type", nullable = false, length = 50)
    private String documentType;

    @Column(name = "document_name", nullable = false, length = 200)
    private String documentName;

    /** S3 object key / URL. */
    @Column(name = "storage_url", nullable = false, length = 500)
    private String storageUrl;

    @Column(name = "expiry_date")
    private LocalDate expiryDate;

    @Builder.Default
    @Column(nullable = false)
    private boolean verified = false;
}
