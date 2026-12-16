package com.deere.hrms.corehr.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

import java.math.BigDecimal;
import java.time.LocalDate;

@Entity
@Table(name = "employees", indexes = {
        @Index(name = "idx_employee_code", columnList = "employee_code"),
        @Index(name = "idx_employee_dept", columnList = "department_id"),
        @Index(name = "idx_employee_status", columnList = "status")
})
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Employee extends Auditable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    /** Links to the login account (users table). */
    @Column(name = "user_id", unique = true)
    private Long userId;

    @Column(name = "employee_code", nullable = false, unique = true, length = 50)
    private String employeeCode;

    @Column(name = "org_id", nullable = false)
    private Long orgId;

    @Column(name = "first_name", nullable = false, length = 100)
    private String firstName;

    @Column(name = "last_name", nullable = false, length = 100)
    private String lastName;

    @Column(nullable = false, length = 150)
    private String email;

    @Column(name = "phone_number", length = 20)
    private String phoneNumber;

    @Column(name = "date_of_birth")
    private LocalDate dateOfBirth;

    @Column(length = 20)
    private String gender;

    @Column(name = "department_id")
    private Long departmentId;

    @Column(name = "designation_id")
    private Long designationId;

    @Column(name = "reporting_manager_id")
    private Long reportingManagerId;

    @Column(name = "date_of_joining", nullable = false)
    private LocalDate dateOfJoining;

    @Enumerated(EnumType.STRING)
    @Column(name = "employment_type", length = 20)
    private EmploymentType employmentType;

    @Builder.Default
    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private EmployeeStatus status = EmployeeStatus.ACTIVE;

    @Column(name = "photo_url", length = 400)
    private String photoUrl;

    /** Name of the selected location; free text on records created before locations were managed. */
    @Column(name = "work_location", length = 150)
    private String workLocation;

    @Column(name = "location_id")
    private Long locationId;

    @Column(name = "sub_location_id")
    private Long subLocationId;

    @Column(name = "esic", length = 255)
    private String esic;

    @Column(name = "uan", length = 255)
    private String uan;

    @Column(name = "category", length = 50)
    private String category;

    @Column(name = "aadhaar", length = 12)
    private String aadhaar;

    @Column(name = "annual_salary", precision = 14, scale = 2)
    private BigDecimal annualSalary;

    // Details printed on the wage reports sent to the bank.
    @Column(name = "father_name", length = 150)
    private String fatherName;
    @Column(name = "bank_account_no", length = 30)
    private String bankAccountNo;
    @Column(name = "ifsc_code", length = 15)
    private String ifscCode;
    @Column(name = "bank_name", length = 100)
    private String bankName;
    @Column(name = "daily_wage", precision = 10, scale = 2)
    private BigDecimal dailyWage;
    /** Agreed monthly take-home. The Cluster Statement adjusts Other Allow so In hand matches it. Blank = not used. */
    @Column(name = "fixed_take_home", precision = 12, scale = 2)
    private BigDecimal fixedTakeHome;

    public String getFullName() {
        return firstName + " " + lastName;
    }
}
