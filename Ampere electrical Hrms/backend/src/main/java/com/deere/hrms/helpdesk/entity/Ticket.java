package com.deere.hrms.helpdesk.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "tickets", indexes = {
        @Index(name = "idx_ticket_status", columnList = "status"),
        @Index(name = "idx_ticket_assignee", columnList = "assigned_user_id")
})
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Ticket extends Auditable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "ticket_no", nullable = false, unique = true, length = 30)
    private String ticketNo;

    @Column(name = "raised_by_user_id", nullable = false)
    private Long raisedByUserId;

    /** HR or IT */
    @Column(nullable = false, length = 10)
    private String category;

    @Column(nullable = false, length = 200)
    private String subject;

    @Column(length = 2000)
    private String description;

    /** LOW, MEDIUM, HIGH, URGENT */
    @Builder.Default
    @Column(nullable = false, length = 10)
    private String priority = "MEDIUM";

    /** OPEN, IN_PROGRESS, RESOLVED, CLOSED */
    @Builder.Default
    @Column(nullable = false, length = 20)
    private String status = "OPEN";

    @Column(name = "assigned_user_id")
    private Long assignedUserId;
}
