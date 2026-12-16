package com.deere.hrms.payroll.report;

import com.deere.hrms.attendance.entity.Attendance;
import com.deere.hrms.attendance.repository.AttendanceRepository;
import com.deere.hrms.common.exception.BusinessException;
import com.deere.hrms.corehr.entity.Designation;
import com.deere.hrms.corehr.entity.Employee;
import com.deere.hrms.corehr.entity.EmployeeStatus;
import com.deere.hrms.corehr.repository.DesignationRepository;
import com.deere.hrms.corehr.repository.EmployeeRepository;
import com.deere.hrms.corehr.service.LocationService;
import com.deere.hrms.leave.entity.Holiday;
import com.deere.hrms.leave.entity.LeaveRequest;
import com.deere.hrms.leave.entity.LeaveType;
import com.deere.hrms.leave.repository.HolidayRepository;
import com.deere.hrms.leave.repository.LeaveRequestRepository;
import com.deere.hrms.leave.repository.LeaveTypeRepository;
import com.deere.hrms.payroll.report.WageData.Day;
import com.deere.hrms.payroll.report.WageData.Period;
import com.deere.hrms.payroll.report.WageData.WageRow;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.DayOfWeek;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.function.Function;
import java.util.stream.Collectors;

/**
 * Works out, for every employee, what each day of a wage period was (present, weekly off, absent...)
 * from the attendance punches, the holiday list and approved leave.
 */
@Service
@RequiredArgsConstructor
public class WageDataService {

    private final EmployeeRepository employeeRepository;
    private final AttendanceRepository attendanceRepository;
    private final HolidayRepository holidayRepository;
    private final LeaveRequestRepository leaveRequestRepository;
    private final LeaveTypeRepository leaveTypeRepository;
    private final DesignationRepository designationRepository;
    private final LocationService locationService;

    @Value("${app.wages.daily.unskilled:478}")
    private BigDecimal unskilledWage;
    @Value("${app.wages.daily.semi-skilled:528}")
    private BigDecimal semiSkilledWage;
    @Value("${app.wages.daily.skilled:578}")
    private BigDecimal skilledWage;
    @Value("${app.wages.daily.highly-skilled:628}")
    private BigDecimal highlySkilledWage;

    /** The calendar month, e.g. 1 October to 31 October. */
    public static Period calendarMonth(int month, int year) {
        validate(month, year);
        LocalDate first = LocalDate.of(year, month, 1);
        return new Period(first, first.withDayOfMonth(first.lengthOfMonth()));
    }

    /** The wage cycle ending in the month: 26th of the month before to the 25th, e.g. 26 Sep to 25 Oct. */
    public static Period cycle26To25(int month, int year) {
        validate(month, year);
        LocalDate end = LocalDate.of(year, month, 25);
        return new Period(end.minusMonths(1).withDayOfMonth(26), end);
    }

    private static void validate(int month, int year) {
        if (month < 1 || month > 12 || year < 2000 || year > 2100) {
            throw new BusinessException("Select a valid month and year", HttpStatus.BAD_REQUEST);
        }
    }

    @Transactional(readOnly = true)
    public List<WageRow> collect(Period period, Long locationId) {
        return collect(period, locationId, null);
    }

    /** One employee's row for the period, or empty when they were not employed in it. */
    @Transactional(readOnly = true)
    public java.util.Optional<WageRow> collectOne(Long employeeId, Period period) {
        return collect(period, null, employeeId).stream().findFirst();
    }

    private List<WageRow> collect(Period period, Long locationId, Long employeeId) {
        LocalDate today = LocalDate.now();
        Set<LocalDate> holidays = holidayRepository
                .findByHolidayDateBetweenOrderByHolidayDateAsc(period.from(), period.to()).stream()
                .filter(h -> !h.isOptional()).map(Holiday::getHolidayDate).collect(Collectors.toSet());
        Map<Long, LeaveType> leaveTypes = leaveTypeRepository.findAll().stream()
                .collect(Collectors.toMap(LeaveType::getId, Function.identity()));
        Map<Long, String> designations = designationRepository.findAll().stream()
                .collect(Collectors.toMap(Designation::getId, Designation::getName));

        List<WageRow> rows = new ArrayList<>();
        for (Employee e : employeeRepository.findAll().stream()
                .sorted(Comparator.comparing(Employee::getEmployeeCode)).toList()) {
            if (e.getDateOfJoining().isAfter(period.to())) continue;
            if (employeeId != null && !employeeId.equals(e.getId())) continue;
            if (locationId != null && !locationId.equals(e.getLocationId())) continue;

            Map<LocalDate, Attendance> attendance = attendanceRepository
                    .findByEmployeeIdAndAttendanceDateBetweenOrderByAttendanceDateAsc(
                            e.getId(), period.from(), period.to())
                    .stream().collect(Collectors.toMap(Attendance::getAttendanceDate, Function.identity(), (a, b) -> a));
            boolean working = e.getStatus() == EmployeeStatus.ACTIVE || e.getStatus() == EmployeeStatus.ON_LEAVE;
            if (!working && attendance.isEmpty()) continue;

            Set<LocalDate> paidLeave = new HashSet<>();
            Set<LocalDate> unpaidLeave = new HashSet<>();
            for (LeaveRequest r : leaveRequestRepository.findByEmployeeIdOrderByStartDateDesc(e.getId())) {
                if (!"APPROVED".equals(r.getStatus())) continue;
                LeaveType type = leaveTypes.get(r.getLeaveTypeId());
                Set<LocalDate> target = type == null || type.isPaid() ? paidLeave : unpaidLeave;
                for (LocalDate d = r.getStartDate(); !d.isAfter(r.getEndDate()); d = d.plusDays(1)) target.add(d);
            }

            rows.add(buildRow(e, period, today, holidays, attendance, paidLeave, unpaidLeave,
                    e.getDesignationId() == null ? "" : designations.getOrDefault(e.getDesignationId(), "")));
        }
        return rows;
    }

    private WageRow buildRow(Employee e, Period period, LocalDate today, Set<LocalDate> holidays,
                             Map<LocalDate, Attendance> attendance, Set<LocalDate> paidLeave,
                             Set<LocalDate> unpaidLeave, String designation) {
        List<Day> days = new ArrayList<>();
        double present = 0;
        double overtime = 0;
        int weeklyOffs = 0;
        int holidayCount = 0;
        for (LocalDate d = period.from(); !d.isAfter(period.to()); d = d.plusDays(1)) {
            if (d.isBefore(e.getDateOfJoining())) {
                days.add(new Day(d, "-", 0));
                continue;
            }
            if (d.isAfter(today)) {
                days.add(new Day(d, "", 0));
                continue;
            }
            Attendance a = attendance.get(d);
            // A day without a punch-out is not counted as worked.
            double worked = a == null || a.getPunchOutAt() == null ? 0
                    : "PRESENT".equals(a.getStatus()) ? 1 : "HALF_DAY".equals(a.getStatus()) ? 0.5 : 0;
            boolean sunday = d.getDayOfWeek() == DayOfWeek.SUNDAY;
            boolean holiday = holidays.contains(d);
            if (sunday || holiday) {
                if (worked > 0) {
                    days.add(new Day(d, "P", worked));
                    overtime += worked;
                } else {
                    days.add(new Day(d, sunday ? "W/O" : "H", 0));
                    if (sunday) weeklyOffs++; else holidayCount++;
                }
            } else if (worked > 0) {
                days.add(new Day(d, worked == 1 ? "P" : "HD", 0));
                present += worked;
            } else if (paidLeave.contains(d)) {
                days.add(new Day(d, "L", 0));
                present += 1;
            } else {
                days.add(new Day(d, unpaidLeave.contains(d) ? "LWP" : "A", 0));
            }
        }
        String location = e.getWorkLocation() != null ? e.getWorkLocation()
                : locationService.locationName(e.getLocationId());
        return new WageRow(e.getEmployeeCode(), e.getFullName(), e.getFatherName(), sex(e.getGender()),
                designation, e.getCategory(), location, e.getDateOfBirth(), e.getDateOfJoining(),
                e.getEsic(), e.getUan(), e.getBankAccountNo(), e.getIfscCode(), e.getBankName(),
                dailyWage(e), e.getFixedTakeHome(), days, present, weeklyOffs, holidayCount, overtime);
    }

    /** The employee's own daily wage, or the standard rate for their category. */
    private BigDecimal dailyWage(Employee e) {
        if (e.getDailyWage() != null) return e.getDailyWage();
        String category = e.getCategory() == null ? "" : e.getCategory().trim().toLowerCase();
        return switch (category) {
            case "unskilled" -> unskilledWage;
            case "semi-skilled" -> semiSkilledWage;
            case "skilled" -> skilledWage;
            case "highly skilled" -> highlySkilledWage;
            default -> BigDecimal.ZERO;
        };
    }

    private static String sex(String gender) {
        if (gender == null || gender.isBlank()) return "";
        return gender.trim().substring(0, 1).toUpperCase();
    }
}
