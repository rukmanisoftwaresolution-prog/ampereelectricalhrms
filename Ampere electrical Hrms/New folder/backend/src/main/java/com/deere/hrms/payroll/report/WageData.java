package com.deere.hrms.payroll.report;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.List;

/** Plain data the wage Excel reports are built from. */
public final class WageData {

    private WageData() {}

    /** The first and last day (both included) a report covers. */
    public record Period(LocalDate from, LocalDate to) {
        public int days() {
            return (int) ChronoUnit.DAYS.between(from, to) + 1;
        }
    }

    /**
     * One day of one employee. The code is what the muster roll shows: P present, HD half day, W/O weekly
     * off, H holiday, L paid leave, LWP unpaid leave, A absent, "-" before joining, empty for days that have
     * not happened yet. overtimeUnits is a day worked on a weekly off or holiday.
     */
    public record Day(LocalDate date, String code, double overtimeUnits) {}

    public record WageRow(
            String employeeCode,
            String name,
            String fatherName,
            String sex,
            String designation,
            String category,
            String location,
            LocalDate dateOfBirth,
            LocalDate dateOfJoining,
            String esic,
            String uan,
            String bankAccountNo,
            String ifscCode,
            String bankName,
            BigDecimal dailyWage,
            /** Agreed monthly take-home, or null when not set. Used by the Cluster Statement only. */
            BigDecimal fixedTakeHome,
            List<Day> days,
            /** Days paid at the normal rate: present days, half days as 0.5, and paid leave. */
            double presentUnits,
            int weeklyOffs,
            int holidays,
            double overtimeUnits
    ) {}
}
