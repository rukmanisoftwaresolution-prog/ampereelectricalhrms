package com.deere.hrms.attendance.service;

import com.deere.hrms.attendance.dto.AttendanceDtos.*;
import com.deere.hrms.attendance.entity.*;
import com.deere.hrms.attendance.repository.*;
import com.deere.hrms.common.exception.BusinessException;
import com.deere.hrms.common.exception.ResourceNotFoundException;
import com.deere.hrms.common.security.EmployeeContext;
import com.deere.hrms.corehr.entity.Employee;
import com.deere.hrms.corehr.entity.Location;
import com.deere.hrms.corehr.entity.SubLocation;
import com.deere.hrms.corehr.repository.EmployeeRepository;
import com.deere.hrms.corehr.repository.LocationRepository;
import com.deere.hrms.corehr.repository.SubLocationRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Duration;
import java.time.Instant;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class AttendanceService {

    private static final int DEFAULT_STANDARD_MINUTES = 480;
    /** Overtime is paid for at most 3 hours a day. */
    private static final int MAX_OVERTIME_MINUTES = 180;
    /** How close to the assigned sub location an employee must be to punch. */
    private static final int WORK_SITE_RADIUS_METERS = 50;

    private final AttendanceRepository attendanceRepository;
    private final ShiftRepository shiftRepository;
    private final GeoFenceRepository geoFenceRepository;
    private final DeviceBindingRepository deviceBindingRepository;
    private final TimesheetRepository timesheetRepository;
    private final EmployeeContext employeeContext;
    private final EmployeeRepository employeeRepository;
    private final SubLocationRepository subLocationRepository;
    private final LocationRepository locationRepository;

    @Transactional(readOnly = true)
    public Optional<MyEmployee> currentEmployee(String currentEmail) {
        return employeeContext.findCurrentEmployee(currentEmail)
                .map(e -> new MyEmployee(e.getId(), e.getEmployeeCode(), e.getFullName(),
                        assignedSite(e.getId()).orElse(null)));
    }

    @Transactional
    public Attendance punchIn(String currentEmail, PunchInRequest req) {
        Long employeeId = ownEmployeeId(currentEmail);
        LocalDate today = LocalDate.now();
        attendanceRepository.findByEmployeeIdAndAttendanceDate(employeeId, today).ifPresent(a -> {
            if (a.getPunchInAt() != null) {
                throw new BusinessException("Already punched in today", HttpStatus.CONFLICT);
            }
        });

        Optional<WorkSite> site = assignedSite(employeeId);
        site.ifPresent(s -> requireAtSite(s, req.latitude(), req.longitude()));
        boolean withinFence = site.isPresent() || isWithinGeofence(req.latitude(), req.longitude());
        Attendance attendance = attendanceRepository.findByEmployeeIdAndAttendanceDate(employeeId, today)
                .orElseGet(Attendance::new);
        attendance.setEmployeeId(employeeId);
        attendance.setAttendanceDate(today);
        attendance.setShiftId(req.shiftId());
        attendance.setPunchInAt(Instant.now());
        attendance.setPunchInLat(req.latitude());
        attendance.setPunchInLng(req.longitude());
        attendance.setSelfieInUrl(req.selfieUrl());
        attendance.setDeviceId(req.deviceId());
        attendance.setSource(req.source() == null ? "WEB" : req.source());
        attendance.setFaceVerified(Boolean.TRUE.equals(req.faceVerified()));
        attendance.setBiometricVerified(Boolean.TRUE.equals(req.biometricVerified()));
        attendance.setWithinGeofence(withinFence);
        attendance.setStatus("PRESENT");
        return attendanceRepository.save(attendance);
    }

    @Transactional
    public Attendance punchOut(String currentEmail, PunchOutRequest req) {
        Long employeeId = ownEmployeeId(currentEmail);
        LocalDate today = LocalDate.now();
        Attendance attendance = attendanceRepository.findByEmployeeIdAndAttendanceDate(employeeId, today)
                .orElseThrow(() -> new BusinessException("No punch-in found for today", HttpStatus.BAD_REQUEST));
        if (attendance.getPunchInAt() == null) {
            throw new BusinessException("Cannot punch out before punching in", HttpStatus.BAD_REQUEST);
        }
        if (attendance.getPunchOutAt() != null) {
            throw new BusinessException("Already punched out today", HttpStatus.CONFLICT);
        }
        assignedSite(employeeId).ifPresent(s -> requireAtSite(s, req.latitude(), req.longitude()));
        // Mandatory work report enforced here.
        attendance.setPunchOutAt(Instant.now());
        attendance.setPunchOutLat(req.latitude());
        attendance.setPunchOutLng(req.longitude());
        attendance.setSelfieOutUrl(req.selfieUrl());
        if (Boolean.TRUE.equals(req.faceVerified())) attendance.setFaceVerified(true);
        if (Boolean.TRUE.equals(req.biometricVerified())) attendance.setBiometricVerified(true);
        attendance.setTasksCompleted(req.tasksCompleted());
        attendance.setWorkSummary(req.workSummary());
        attendance.setIssuesFaced(req.issuesFaced());
        attendance.setWorkReportSubmitted(true);

        int worked = (int) Duration.between(attendance.getPunchInAt(), attendance.getPunchOutAt()).toMinutes();
        attendance.setWorkedMinutes(worked);
        int standard = standardMinutesFor(attendance.getShiftId());
        attendance.setOvertimeMinutes(Math.min(MAX_OVERTIME_MINUTES, Math.max(0, worked - standard)));
        if (worked < standard / 2) {
            attendance.setStatus("HALF_DAY");
        }
        return attendanceRepository.save(attendance);
    }

    @Transactional(readOnly = true)
    public List<Attendance> history(String currentEmail, Long employeeId, LocalDate from, LocalDate to) {
        Long id = resolveEmployeeId(currentEmail, employeeId);
        return attendanceRepository
                .findByEmployeeIdAndAttendanceDateBetweenOrderByAttendanceDateAsc(id, from, to);
    }

    @Transactional(readOnly = true)
    public AttendanceSummary summary(String currentEmail, Long employeeId, LocalDate from, LocalDate to) {
        List<Attendance> records = history(currentEmail, employeeId, from, to);
        // A day only counts once the employee has punched out.
        long present = records.stream()
                .filter(a -> "PRESENT".equals(a.getStatus()) && a.getPunchOutAt() != null).count();
        long absent = records.stream().filter(a -> "ABSENT".equals(a.getStatus())).count();
        long leave = records.stream().filter(a -> "ON_LEAVE".equals(a.getStatus())).count();
        long half = records.stream().filter(a -> "HALF_DAY".equals(a.getStatus())).count();
        // Today's open shift is not "missing" yet.
        LocalDate today = LocalDate.now();
        long missingPunchOut = records.stream()
                .filter(a -> a.getPunchInAt() != null && a.getPunchOutAt() == null
                        && a.getAttendanceDate().isBefore(today)).count();
        int worked = records.stream().mapToInt(a -> a.getWorkedMinutes() == null ? 0 : a.getWorkedMinutes()).sum();
        int ot = records.stream().mapToInt(Attendance::getOvertimeMinutes).sum();
        return new AttendanceSummary(present, absent, leave, half, worked, ot, missingPunchOut);
    }

    // ---- Shifts ----
    @Transactional
    public Shift createShift(ShiftRequest req) {
        return shiftRepository.save(Shift.builder()
                .name(req.name())
                .startTime(req.startTime() == null ? LocalTime.of(9, 0) : LocalTime.parse(req.startTime()))
                .endTime(req.endTime() == null ? LocalTime.of(18, 0) : LocalTime.parse(req.endTime()))
                .standardMinutes(req.standardMinutes() == null ? DEFAULT_STANDARD_MINUTES : req.standardMinutes())
                .active(true).build());
    }

    @Transactional(readOnly = true)
    public List<Shift> listShifts() {
        return shiftRepository.findAll();
    }

    // ---- Geo-fences ----
    @Transactional
    public GeoFence createGeoFence(GeoFenceRequest req) {
        return geoFenceRepository.save(GeoFence.builder()
                .name(req.name()).latitude(req.latitude()).longitude(req.longitude())
                .radiusMeters(req.radiusMeters() == null ? 200 : req.radiusMeters()).active(true).build());
    }

    @Transactional(readOnly = true)
    public List<GeoFence> listGeoFences() {
        return geoFenceRepository.findAll();
    }

    // ---- Device binding ----
    @Transactional
    public DeviceBinding bindDevice(String currentEmail, DeviceBindingRequest req) {
        Long employeeId = ownEmployeeId(currentEmail);
        return deviceBindingRepository.save(DeviceBinding.builder()
                .employeeId(employeeId).deviceId(req.deviceId()).deviceName(req.deviceName())
                .active(true).build());
    }

    @Transactional(readOnly = true)
    public List<DeviceBinding> devices(Long employeeId) {
        return deviceBindingRepository.findByEmployeeId(employeeId);
    }

    // ---- Timesheets ----
    @Transactional
    public Timesheet generateWeeklyTimesheet(String currentEmail, Long employeeId, LocalDate weekStart) {
        Long id = resolveEmployeeId(currentEmail, employeeId);
        LocalDate weekEnd = weekStart.plusDays(6);
        List<Attendance> records = attendanceRepository
                .findByEmployeeIdAndAttendanceDateBetweenOrderByAttendanceDateAsc(id, weekStart, weekEnd);
        int total = records.stream().mapToInt(a -> a.getWorkedMinutes() == null ? 0 : a.getWorkedMinutes()).sum();
        int ot = records.stream().mapToInt(Attendance::getOvertimeMinutes).sum();
        Timesheet ts = timesheetRepository.findByEmployeeIdOrderByWeekStartDesc(id).stream()
                .filter(t -> t.getWeekStart().equals(weekStart)).findFirst()
                .orElseGet(Timesheet::new);
        ts.setEmployeeId(id);
        ts.setWeekStart(weekStart);
        ts.setTotalMinutes(total);
        ts.setOvertimeMinutes(ot);
        if (ts.getStatus() == null) ts.setStatus("DRAFT");
        return timesheetRepository.save(ts);
    }

    @Transactional
    public Timesheet updateTimesheetStatus(Long id, String status, Long approverUserId) {
        Timesheet ts = timesheetRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Timesheet", id));
        ts.setStatus(status);
        ts.setApproverUserId(approverUserId);
        return timesheetRepository.save(ts);
    }

    @Transactional(readOnly = true)
    public List<Timesheet> timesheets(String currentEmail, Long employeeId) {
        Long id = resolveEmployeeId(currentEmail, employeeId);
        return timesheetRepository.findByEmployeeIdOrderByWeekStartDesc(id);
    }

    // ---- helpers ----
    private int standardMinutesFor(Long shiftId) {
        if (shiftId == null) return DEFAULT_STANDARD_MINUTES;
        return shiftRepository.findById(shiftId).map(Shift::getStandardMinutes).orElse(DEFAULT_STANDARD_MINUTES);
    }

    /** The assigned sub location the employee must be at to punch; empty when none with coordinates is assigned. */
    private Optional<WorkSite> assignedSite(Long employeeId) {
        return employeeRepository.findById(employeeId)
                .map(Employee::getSubLocationId)
                .flatMap(subLocationRepository::findById)
                .filter(s -> s.getLatitude() != null && s.getLongitude() != null)
                .map(s -> new WorkSite(siteName(s), s.getLatitude(), s.getLongitude(), WORK_SITE_RADIUS_METERS));
    }

    private String siteName(SubLocation sub) {
        return locationRepository.findById(sub.getLocationId())
                .map(Location::getName)
                .map(location -> sub.getName() + ", " + location)
                .orElse(sub.getName());
    }

    private void requireAtSite(WorkSite site, Double lat, Double lng) {
        if (lat == null || lng == null) {
            throw new BusinessException("Your location is required to punch at " + site.name()
                    + ". Turn on GPS and try again.", HttpStatus.BAD_REQUEST);
        }
        long distance = Math.round(haversineMeters(lat, lng, site.latitude(), site.longitude()));
        if (distance > site.radiusMeters()) {
            throw new BusinessException("You are about " + distance + " m from " + site.name()
                    + ". You can punch only within " + site.radiusMeters() + " m of it.", HttpStatus.FORBIDDEN);
        }
    }

    private boolean isWithinGeofence(Double lat, Double lng) {
        if (lat == null || lng == null) return true; // web punches without GPS pass
        List<GeoFence> fences = geoFenceRepository.findByActiveTrue();
        if (fences.isEmpty()) return true;
        return fences.stream().anyMatch(f ->
                haversineMeters(lat, lng, f.getLatitude(), f.getLongitude()) <= f.getRadiusMeters());
    }

    private double haversineMeters(double lat1, double lon1, double lat2, double lon2) {
        double r = 6371000;
        double dLat = Math.toRadians(lat2 - lat1);
        double dLon = Math.toRadians(lon2 - lon1);
        double a = Math.sin(dLat / 2) * Math.sin(dLat / 2)
                + Math.cos(Math.toRadians(lat1)) * Math.cos(Math.toRadians(lat2))
                * Math.sin(dLon / 2) * Math.sin(dLon / 2);
        return r * 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
    }

    /** The logged-in user's own employee; punching can never be done on behalf of someone else. */
    private Long ownEmployeeId(String currentEmail) {
        return employeeContext.findCurrentEmployee(currentEmail)
                .map(Employee::getId)
                .orElseThrow(() -> new BusinessException(
                        "No employee profile is linked to your login", HttpStatus.BAD_REQUEST));
    }

    /** Own attendance by default; another employee's only for users who may approve attendance. */
    private Long resolveEmployeeId(String currentEmail, Long requestedEmployeeId) {
        if (requestedEmployeeId == null) return ownEmployeeId(currentEmail);
        if (canApproveAttendance()) return requestedEmployeeId;
        Long own = ownEmployeeId(currentEmail);
        if (!own.equals(requestedEmployeeId)) {
            throw new BusinessException("You can only access your own attendance", HttpStatus.FORBIDDEN);
        }
        return own;
    }

    private boolean canApproveAttendance() {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        return auth != null && auth.getAuthorities().stream()
                .anyMatch(a -> "ATTENDANCE_APPROVE".equals(a.getAuthority()));
    }
}
