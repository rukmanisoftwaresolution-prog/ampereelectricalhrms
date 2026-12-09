package com.deere.hrms.reports.service;

import com.deere.hrms.attendance.entity.Attendance;
import com.deere.hrms.attendance.repository.AttendanceRepository;
import com.deere.hrms.corehr.entity.Employee;
import com.deere.hrms.corehr.entity.EmployeeStatus;
import com.deere.hrms.corehr.repository.EmployeeRepository;
import com.deere.hrms.helpdesk.repository.TicketRepository;
import com.deere.hrms.payroll.repository.PayrollRunRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@Service
@RequiredArgsConstructor
public class ReportsService {

    private final EmployeeRepository employeeRepository;
    private final AttendanceRepository attendanceRepository;
    private final TicketRepository ticketRepository;
    private final PayrollRunRepository payrollRunRepository;

    @Transactional(readOnly = true)
    public Map<String, Object> hrDashboard() {
        Map<String, Object> dash = new LinkedHashMap<>();
        long total = employeeRepository.count();
        dash.put("totalEmployees", total);
        Map<String, Long> byStatus = new LinkedHashMap<>();
        for (EmployeeStatus s : EmployeeStatus.values()) {
            byStatus.put(s.name(), employeeRepository.countByStatus(s));
        }
        dash.put("employeesByStatus", byStatus);
        dash.put("openTickets", ticketRepository.countByStatus("OPEN"));
        dash.put("inProgressTickets", ticketRepository.countByStatus("IN_PROGRESS"));
        return dash;
    }

    @Transactional(readOnly = true)
    public Map<String, Object> attendanceReport(LocalDate date) {
        Map<String, Object> report = new LinkedHashMap<>();
        report.put("date", date);
        report.put("present", attendanceRepository.countByAttendanceDateAndStatus(date, "PRESENT"));
        report.put("halfDay", attendanceRepository.countByAttendanceDateAndStatus(date, "HALF_DAY"));
        report.put("absent", attendanceRepository.countByAttendanceDateAndStatus(date, "ABSENT"));
        report.put("onLeave", attendanceRepository.countByAttendanceDateAndStatus(date, "ON_LEAVE"));
        return report;
    }

    @Transactional(readOnly = true)
    public Map<String, Object> payrollDashboard() {
        Map<String, Object> dash = new LinkedHashMap<>();
        var runs = payrollRunRepository.findAll();
        dash.put("totalRuns", runs.size());
        dash.put("runs", runs);
        return dash;
    }

    // ---- CSV exports ----
    @Transactional(readOnly = true)
    public String employeesCsv() {
        StringBuilder sb = new StringBuilder("EmployeeCode,FirstName,LastName,Email,Status,DateOfJoining\n");
        for (Employee e : employeeRepository.findAll()) {
            sb.append(csv(e.getEmployeeCode())).append(',')
              .append(csv(e.getFirstName())).append(',')
              .append(csv(e.getLastName())).append(',')
              .append(csv(e.getEmail())).append(',')
              .append(csv(e.getStatus() == null ? "" : e.getStatus().name())).append(',')
              .append(csv(String.valueOf(e.getDateOfJoining()))).append('\n');
        }
        return sb.toString();
    }

    @Transactional(readOnly = true)
    public String attendanceCsv(LocalDate date) {
        List<Attendance> records = attendanceRepository.findByAttendanceDate(date);
        StringBuilder sb = new StringBuilder("EmployeeId,Date,Status,PunchIn,PunchOut,WorkedMinutes,OvertimeMinutes\n");
        for (Attendance a : records) {
            sb.append(a.getEmployeeId()).append(',')
              .append(a.getAttendanceDate()).append(',')
              .append(csv(a.getStatus())).append(',')
              .append(a.getPunchInAt() == null ? "" : a.getPunchInAt()).append(',')
              .append(a.getPunchOutAt() == null ? "" : a.getPunchOutAt()).append(',')
              .append(a.getWorkedMinutes() == null ? 0 : a.getWorkedMinutes()).append(',')
              .append(a.getOvertimeMinutes()).append('\n');
        }
        return sb.toString();
    }

    private String csv(String value) {
        if (value == null) return "";
        if (value.contains(",") || value.contains("\"") || value.contains("\n")) {
            return "\"" + value.replace("\"", "\"\"") + "\"";
        }
        return value;
    }
}
