package com.deere.hrms.attendance.entity;

import com.deere.hrms.common.entity.Auditable;
import jakarta.persistence.*;
import lombok.*;

import java.time.Instant;
import java.time.LocalDate;

/**
 * Daily attendance with GPS/selfie/device/face capture and a mandatory work report on punch-out.
 */
@Entity
@Table(name = "attendance",
        uniqueConstraints = @UniqueConstraint(name = "uq_attendance_emp_date", columnNames = {"employee_id", "attendance_date"}),
        indexes = {
                @Index(name = "idx_attendance_emp", columnList = "employee_id"),
                @Index(name = "idx_attendance_date", columnList = "attendance_date")
        })
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Attendance extends Auditable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "employee_id", nullable = false)
    private Long employeeId;

    @Column(name = "attendance_date", nullable = false)
    private LocalDate attendanceDate;

    @Column(name = "shift_id")
    private Long shiftId;

    @Column(name = "punch_in_at")
    private Instant punchInAt;

    @Column(name = "punch_out_at")
    private Instant punchOutAt;

    // Geo-tagging
    @Column(name = "punch_in_lat")
    private Double punchInLat;
    @Column(name = "punch_in_lng")
    private Double punchInLng;
    @Column(name = "punch_out_lat")
    private Double punchOutLat;
    @Column(name = "punch_out_lng")
    private Double punchOutLng;

    // Selfie / face verification
    @Column(name = "selfie_in_url", length = 500)
    private String selfieInUrl;
    @Column(name = "selfie_out_url", length = 500)
    private String selfieOutUrl;
    @Builder.Default
    @Column(name = "face_verified", nullable = false)
    private boolean faceVerified = false;

    @Builder.Default
    @Column(name = "biometric_verified", nullable = false)
    private boolean biometricVerified = false;

    // Geo-fence + device binding
    @Builder.Default
    @Column(name = "within_geofence", nullable = false)
    private boolean withinGeofence = true;
    @Column(name = "device_id", length = 100)
    private String deviceId;

    /** WEB, MOBILE, BIOMETRIC */
    @Builder.Default
    @Column(nullable = false, length = 20)
    private String source = "WEB";

    @Column(name = "worked_minutes")
    private Integer workedMinutes;
    @Builder.Default
    @Column(name = "overtime_minutes", nullable = false)
    private Integer overtimeMinutes = 0;

    /** PRESENT, ABSENT, HALF_DAY, ON_LEAVE, HOLIDAY, WEEKEND */
    @Builder.Default
    @Column(nullable = false, length = 20)
    private String status = "PRESENT";

    // Mandatory work report captured at punch-out
    @Builder.Default
    @Column(name = "work_report_submitted", nullable = false)
    private boolean workReportSubmitted = false;
    @Column(name = "tasks_completed", length = 2000)
    private String tasksCompleted;
    @Column(name = "work_summary", length = 2000)
    private String workSummary;
    @Column(name = "issues_faced", length = 2000)
    private String issuesFaced;
}
