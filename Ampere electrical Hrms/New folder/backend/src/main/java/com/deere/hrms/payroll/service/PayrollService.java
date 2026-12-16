package com.deere.hrms.payroll.service;

import com.deere.hrms.common.exception.BusinessException;
import com.deere.hrms.common.exception.ResourceNotFoundException;
import com.deere.hrms.common.security.EmployeeContext;
import com.deere.hrms.payroll.dto.PayrollDtos.*;
import com.deere.hrms.payroll.entity.*;
import com.deere.hrms.payroll.repository.*;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.util.List;

@Service
@RequiredArgsConstructor
public class PayrollService {

    private static final BigDecimal PF_RATE = new BigDecimal("0.12");   // 12% of basic
    private static final BigDecimal TAX_RATE = new BigDecimal("0.10");  // 10% of taxable

    private final SalaryStructureRepository salaryStructureRepository;
    private final PayrollRunRepository payrollRunRepository;
    private final PayslipRepository payslipRepository;
    private final FullFinalSettlementRepository fnfRepository;
    private final EmployeeContext employeeContext;

    // ---- Salary structures ----
    @Transactional
    public SalaryStructure upsertStructure(SalaryStructureRequest req) {
        salaryStructureRepository.findFirstByEmployeeIdAndActiveTrueOrderByEffectiveFromDesc(req.employeeId())
                .ifPresent(existing -> { existing.setActive(false); salaryStructureRepository.save(existing); });
        return salaryStructureRepository.save(SalaryStructure.builder()
                .employeeId(req.employeeId())
                .basic(req.basic())
                .hra(req.hra() == null ? BigDecimal.ZERO : req.hra())
                .otherAllowances(req.otherAllowances() == null ? BigDecimal.ZERO : req.otherAllowances())
                .effectiveFrom(req.effectiveFrom() == null ? LocalDate.now() : req.effectiveFrom())
                .active(true).build());
    }

    @Transactional(readOnly = true)
    public SalaryStructure structureFor(Long employeeId) {
        return salaryStructureRepository
                .findFirstByEmployeeIdAndActiveTrueOrderByEffectiveFromDesc(employeeId)
                .orElseThrow(() -> new ResourceNotFoundException("SalaryStructure for employee", employeeId));
    }

    // ---- Payroll processing ----
    @Transactional
    public PayrollRun process(PayrollRunRequest req) {
        payrollRunRepository.findByMonthAndYear(req.month(), req.year()).ifPresent(r -> {
            throw new BusinessException("Payroll already exists for this period", HttpStatus.CONFLICT);
        });
        PayrollRun run = payrollRunRepository.save(PayrollRun.builder()
                .month(req.month()).year(req.year()).status("DRAFT").build());

        List<SalaryStructure> structures = salaryStructureRepository.findByActiveTrue();
        BigDecimal totalNet = BigDecimal.ZERO;
        for (SalaryStructure s : structures) {
            Payslip slip = computePayslip(s, run);
            payslipRepository.save(slip);
            totalNet = totalNet.add(slip.getNetPay());
        }
        run.setStatus("PROCESSED");
        run.setTotalNet(totalNet);
        run.setPayslipCount(structures.size());
        return payrollRunRepository.save(run);
    }

    private Payslip computePayslip(SalaryStructure s, PayrollRun run) {
        BigDecimal basic = s.getBasic();
        BigDecimal gross = basic.add(s.getHra()).add(s.getOtherAllowances());
        BigDecimal pf = basic.multiply(PF_RATE).setScale(2, RoundingMode.HALF_UP);
        BigDecimal taxable = gross.subtract(pf);
        BigDecimal tax = taxable.multiply(TAX_RATE).setScale(2, RoundingMode.HALF_UP);
        BigDecimal totalDeductions = pf.add(tax);
        BigDecimal net = gross.subtract(totalDeductions);
        return Payslip.builder()
                .employeeId(s.getEmployeeId()).runId(run.getId())
                .month(run.getMonth()).year(run.getYear())
                .basic(basic).hra(s.getHra()).allowances(s.getOtherAllowances())
                .overtimePay(BigDecimal.ZERO).bonus(BigDecimal.ZERO).grossEarnings(gross)
                .pf(pf).tax(tax).otherDeductions(BigDecimal.ZERO).totalDeductions(totalDeductions)
                .netPay(net).status("GENERATED").build();
    }

    @Transactional
    public PayrollRun markPaid(Long runId) {
        PayrollRun run = payrollRunRepository.findById(runId)
                .orElseThrow(() -> new ResourceNotFoundException("PayrollRun", runId));
        run.setStatus("PAID");
        payslipRepository.findByRunId(runId).forEach(p -> { p.setStatus("PAID"); payslipRepository.save(p); });
        return payrollRunRepository.save(run);
    }

    @Transactional(readOnly = true)
    public List<Payslip> payslipsForRun(Long runId) {
        return payslipRepository.findByRunId(runId);
    }

    @Transactional(readOnly = true)
    public List<Payslip> myPayslips(String email, Long employeeId) {
        Long id = employeeContext.resolveEmployeeId(email, employeeId);
        return payslipRepository.findByEmployeeIdOrderByYearDescMonthDesc(id);
    }

    @Transactional(readOnly = true)
    public List<PayrollRun> runs() {
        return payrollRunRepository.findAll();
    }

    // ---- Full & Final ----
    @Transactional
    public FullFinalSettlement createFnf(FnfRequest req) {
        BigDecimal enc = req.leaveEncashment() == null ? BigDecimal.ZERO : req.leaveEncashment();
        BigDecimal grat = req.gratuity() == null ? BigDecimal.ZERO : req.gratuity();
        BigDecimal ded = req.deductions() == null ? BigDecimal.ZERO : req.deductions();
        BigDecimal net = enc.add(grat).subtract(ded);
        return fnfRepository.save(FullFinalSettlement.builder()
                .employeeId(req.employeeId()).lastWorkingDay(req.lastWorkingDay())
                .leaveEncashment(enc).gratuity(grat).deductions(ded)
                .netPayable(net).status("DRAFT").build());
    }

    @Transactional
    public FullFinalSettlement updateFnfStatus(Long id, String status) {
        FullFinalSettlement fnf = fnfRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Settlement", id));
        fnf.setStatus(status);
        return fnfRepository.save(fnf);
    }
}
