package com.deere.hrms.attendance.service;

import com.deere.hrms.attendance.dto.AttendanceDtos.AttendanceSummary;
import com.deere.hrms.attendance.dto.AttendanceDtos.PunchOutRequest;
import com.deere.hrms.attendance.entity.Attendance;
import com.deere.hrms.attendance.repository.AttendanceRepository;
import com.deere.hrms.common.security.EmployeeContext;
import com.deere.hrms.corehr.entity.Employee;
import com.deere.hrms.corehr.repository.EmployeeRepository;
import com.deere.hrms.corehr.repository.SubLocationRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.time.Instant;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.lenient;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class AttendanceRulesTest {

    @Mock AttendanceRepository attendanceRepository;
    @Mock EmployeeContext employeeContext;
    @Mock EmployeeRepository employeeRepository;
    @Mock SubLocationRepository subLocationRepository;
    @InjectMocks AttendanceService service;

    @BeforeEach
    void currentEmployee() {
        Employee employee = mock(Employee.class);
        lenient().when(employee.getId()).thenReturn(7L);
        lenient().when(employeeContext.findCurrentEmployee("a@b.c")).thenReturn(Optional.of(employee));
        lenient().when(employeeRepository.findById(7L)).thenReturn(Optional.empty());
        lenient().when(attendanceRepository.save(any(Attendance.class))).thenAnswer(i -> i.getArgument(0));
    }

    private Attendance openDay(Instant punchIn) {
        Attendance a = new Attendance();
        a.setEmployeeId(7L);
        a.setAttendanceDate(LocalDate.now());
        a.setPunchInAt(punchIn);
        return a;
    }

    private PunchOutRequest report() {
        return new PunchOutRequest(null, null, null, null, true, false, "Tasks", "Summary", null);
    }

    @Test
    void overtimeIsCappedAtThreeHours() {
        Attendance a = openDay(Instant.now().minus(13, ChronoUnit.HOURS));
        when(attendanceRepository.findByEmployeeIdAndAttendanceDate(eq(7L), any())).thenReturn(Optional.of(a));

        Attendance saved = service.punchOut("a@b.c", report());

        assertEquals(180, saved.getOvertimeMinutes());
        assertEquals("PRESENT", saved.getStatus());
    }

    @Test
    void overtimeBelowTheCapIsKept() {
        Attendance a = openDay(Instant.now().minus(9, ChronoUnit.HOURS).minus(30, ChronoUnit.MINUTES));
        when(attendanceRepository.findByEmployeeIdAndAttendanceDate(eq(7L), any())).thenReturn(Optional.of(a));

        assertEquals(90, service.punchOut("a@b.c", report()).getOvertimeMinutes());
    }

    @Test
    void aDayWithoutPunchOutIsNotCountedAsPresent() {
        LocalDate yesterday = LocalDate.now().minusDays(1);
        Attendance closed = day(yesterday.minusDays(1), "PRESENT", true);
        Attendance forgotten = day(yesterday, "PRESENT", false);
        Attendance openToday = day(LocalDate.now(), "PRESENT", false);
        when(attendanceRepository.findByEmployeeIdAndAttendanceDateBetweenOrderByAttendanceDateAsc(eq(7L), any(), any()))
                .thenReturn(List.of(closed, forgotten, openToday));

        AttendanceSummary summary = service.summary("a@b.c", null, yesterday.minusDays(1), LocalDate.now());

        assertEquals(1, summary.presentDays());
        assertEquals(1, summary.missingPunchOutDays());
    }

    private Attendance day(LocalDate date, String status, boolean punchedOut) {
        Attendance a = openDay(Instant.now().minus(10, ChronoUnit.HOURS));
        a.setAttendanceDate(date);
        a.setStatus(status);
        if (punchedOut) a.setPunchOutAt(Instant.now());
        return a;
    }
}
