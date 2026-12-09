package com.deere.hrms.claims.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

/** A bill or supporting document attached to an expense claim. The file itself lives on disk. */
@Entity
@Table(name = "claim_attachments", indexes = @Index(name = "idx_claim_attachment_claim", columnList = "claim_id"))
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ClaimAttachment extends Auditable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "claim_id", nullable = false)
    private Long claimId;

    /** The name the user's file had, only ever used for display and the download name. */
    @Column(name = "file_name", nullable = false, length = 200)
    private String fileName;

    /** application/pdf, image/jpeg or image/png, decided from the file's content. */
    @Column(name = "content_type", nullable = false, length = 50)
    private String contentType;

    @Column(name = "size_bytes", nullable = false)
    private long sizeBytes;

    /** Generated name on disk; nothing the user typed is part of the path. */
    @Column(name = "stored_name", nullable = false, unique = true, length = 80)
    private String storedName;
}
