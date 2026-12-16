package com.deere.hrms.reports.entity;

import jakarta.persistence.*;
import lombok.*;

/** Last invoice number used for a prefix such as "AE/MEIL/26-27" (one row per client and financial year). */
@Entity
@Table(name = "invoice_sequences")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class InvoiceSequence {

    @Id
    @Column(length = 100)
    private String prefix;

    @Column(name = "last_number", nullable = false)
    private int lastNumber;
}
