package com.deere.hrms.leave.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "leave_balances",
        uniqueConstraints = @UniqueConstraint(name = "uq_leave_balance",
                columnNames = {"employee_id", "leave_type_id", "leave_year"}))
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class LeaveBalance extends Auditable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "employee_id", nullable = false)
    private Long employeeId;

    @Column(name = "leave_type_id", nullable = false)
    private Long leaveTypeId;

    @Column(name = "leave_year", nullable = false)
    private Integer leaveYear;

    @Column(nullable = false)
    private Integer entitled;

    @Builder.Default
    @Column(nullable = false)
    private Integer used = 0;

    public int getRemaining() {
        return entitled - used;
    }
}
