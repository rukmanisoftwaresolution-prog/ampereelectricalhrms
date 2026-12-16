package com.deere.hrms.corehr.service;

import com.deere.hrms.common.exception.DuplicateResourceException;
import com.deere.hrms.common.exception.BusinessException;
import com.deere.hrms.common.exception.ResourceNotFoundException;
import com.deere.hrms.common.response.PageResponse;
import com.deere.hrms.corehr.dto.EmployeeRequest;
import com.deere.hrms.corehr.dto.EmployeeResponse;
import com.deere.hrms.corehr.dto.EmployeeStatusHistoryResponse;
import com.deere.hrms.corehr.entity.Department;
import com.deere.hrms.corehr.entity.Designation;
import com.deere.hrms.corehr.entity.Employee;
import com.deere.hrms.corehr.entity.EmployeeStatus;
import com.deere.hrms.corehr.entity.EmployeeStatusHistory;
import com.deere.hrms.corehr.repository.DepartmentRepository;
import com.deere.hrms.corehr.repository.DesignationRepository;
import com.deere.hrms.corehr.repository.EmployeeRepository;
import com.deere.hrms.corehr.repository.EmployeeStatusHistoryRepository;
import com.deere.hrms.security.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class EmployeeService {

    private final EmployeeRepository employeeRepository;
    private final DepartmentRepository departmentRepository;
    private final DesignationRepository designationRepository;
    private final EmployeeCodeGenerator employeeCodeGenerator;
    private final EmployeeStatusHistoryRepository statusHistoryRepository;
    private final LocationService locationService;
    private final EmployeeLoginService employeeLoginService;
    private final UserRepository userRepository;

    @Transactional
    public EmployeeResponse create(EmployeeRequest request) {
        if (employeeRepository.existsByEmail(request.email())) {
            throw new DuplicateResourceException("Email already exists: " + request.email());
        }
        LocationService.Selection location = locationService.resolve(
                request.orgId(), request.locationId(), request.subLocationId(), null);
        Employee employee = Employee.builder()
                .employeeCode(employeeCodeGenerator.nextCode())
                .orgId(request.orgId())
                .firstName(request.firstName())
                .lastName(request.lastName())
                .email(request.email())
                .phoneNumber(request.phoneNumber())
                .dateOfBirth(request.dateOfBirth())
                .gender(request.gender())
                .departmentId(request.departmentId())
                .designationId(request.designationId())
                .reportingManagerId(request.reportingManagerId())
                .dateOfJoining(request.dateOfJoining())
                .employmentType(request.employmentType())
                .status(EmployeeStatus.ACTIVE)
                .workLocation(location.locationName())
                .locationId(location.locationId())
                .subLocationId(location.subLocationId())
                .esic(request.esic())
                .uan(request.uan())
                .category(request.category())
                .aadhaar(request.aadhaar())
                .annualSalary(request.annualSalary())
                .fatherName(blankToNull(request.fatherName()))
                .bankAccountNo(blankToNull(request.bankAccountNo()))
                .ifscCode(upperOrNull(request.ifscCode()))
                .bankName(blankToNull(request.bankName()))
                .dailyWage(request.dailyWage())
                .fixedTakeHome(request.fixedTakeHome())
                .build();
        Employee saved = employeeRepository.save(employee);
        // Every employee gets a login; the temporary password is handed over once, in this response.
        String temporaryPassword = employeeLoginService.provision(saved).temporaryPassword();
        return toResponse(saved, temporaryPassword);
    }

    @Transactional
    public EmployeeResponse update(Long id, EmployeeRequest request) {
        Employee employee = getEntity(id);
        LocationService.Selection location = locationService.resolve(
                employee.getOrgId(), request.locationId(), request.subLocationId(), employee);
        employee.setFirstName(request.firstName());
        employee.setLastName(request.lastName());
        employee.setEmail(request.email());
        employee.setPhoneNumber(request.phoneNumber());
        employee.setDateOfBirth(request.dateOfBirth());
        employee.setGender(request.gender());
        employee.setDepartmentId(request.departmentId());
        employee.setDesignationId(request.designationId());
        employee.setReportingManagerId(request.reportingManagerId());
        employee.setEmploymentType(request.employmentType());
        // Keep the legacy free-text location of employees that were never linked to a managed location.
        if (location.locationId() != null || employee.getLocationId() != null) {
            employee.setWorkLocation(location.locationName());
        }
        employee.setLocationId(location.locationId());
        employee.setSubLocationId(location.subLocationId());
        employee.setEsic(request.esic());
        employee.setUan(request.uan());
        employee.setCategory(request.category());
        employee.setAadhaar(request.aadhaar());
        employee.setAnnualSalary(request.annualSalary());
        employee.setFatherName(blankToNull(request.fatherName()));
        employee.setBankAccountNo(blankToNull(request.bankAccountNo()));
        employee.setIfscCode(upperOrNull(request.ifscCode()));
        employee.setBankName(blankToNull(request.bankName()));
        employee.setDailyWage(request.dailyWage());
        employee.setFixedTakeHome(request.fixedTakeHome());
        return toResponse(employeeRepository.save(employee));
    }

    @Transactional(readOnly = true)
    public EmployeeResponse get(Long id) {
        return toResponse(getEntity(id));
    }

    @Transactional(readOnly = true)
    public PageResponse<EmployeeResponse> search(String search, Long departmentId, Long designationId,
                                                 EmployeeStatus status, Pageable pageable) {
        Page<Employee> page = employeeRepository.search(
            (search == null || search.isBlank()) ? "" : search,
                departmentId, designationId, status, pageable);
        return PageResponse.from(page, this::toResponse);
    }

    @Transactional
    public EmployeeResponse updateStatus(Long id, EmployeeStatus status, String note) {
        if (note == null || note.isBlank() || note.length() > 1000) {
            throw new BusinessException("A status change note of up to 1000 characters is required", HttpStatus.BAD_REQUEST);
        }
        Employee employee = employeeRepository.findByIdForStatusUpdate(id)
                .orElseThrow(() -> new ResourceNotFoundException("Employee", id));
        if (status == null || status == employee.getStatus()) {
            throw new BusinessException("Select a different employee status", HttpStatus.BAD_REQUEST);
        }
        statusHistoryRepository.save(EmployeeStatusHistory.builder()
                .employee(employee).previousStatus(employee.getStatus())
                .newStatus(status).note(note.trim()).build());
        employee.setStatus(status);
        Employee saved = employeeRepository.save(employee);
        employeeLoginService.syncAccess(saved);
        return toResponse(saved);
    }

    @Transactional(readOnly = true)
    public List<EmployeeStatusHistoryResponse> getStatusHistory(Long id) {
        getEntity(id);
        return statusHistoryRepository.findByEmployeeIdOrderByIdDesc(id).stream()
                .map(h -> new EmployeeStatusHistoryResponse(h.getId(), h.getPreviousStatus(), h.getNewStatus(),
                        h.getNote(), h.getCreatedAt(), h.getCreatedBy()))
                .toList();
    }

    private Employee getEntity(Long id) {
        return employeeRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Employee", id));
    }

    private EmployeeResponse toResponse(Employee e) {
        return toResponse(e, null);
    }

    private EmployeeResponse toResponse(Employee e, String temporaryPassword) {
        String departmentName = e.getDepartmentId() == null ? null :
                departmentRepository.findById(e.getDepartmentId()).map(Department::getName).orElse(null);
        String designationName = e.getDesignationId() == null ? null :
                designationRepository.findById(e.getDesignationId()).map(Designation::getName).orElse(null);
        String managerName = e.getReportingManagerId() == null ? null :
                employeeRepository.findById(e.getReportingManagerId()).map(Employee::getFullName).orElse(null);

        return new EmployeeResponse(
                e.getId(), e.getEmployeeCode(), e.getOrgId(), e.getFirstName(), e.getLastName(),
                e.getFullName(), e.getEmail(), e.getPhoneNumber(), e.getDateOfBirth(), e.getGender(),
                e.getDepartmentId(), departmentName, e.getDesignationId(), designationName,
                e.getReportingManagerId(), managerName, e.getDateOfJoining(), e.getEmploymentType(),
                e.getStatus(), e.getPhotoUrl(), e.getWorkLocation(), e.getEsic(), e.getUan(), e.getCategory(),
                e.getLocationId(), locationService.locationName(e.getLocationId()),
                e.getSubLocationId(), locationService.subLocationName(e.getSubLocationId()),
                e.getAadhaar(), e.getAnnualSalary(),
                e.getFatherName(), e.getBankAccountNo(), e.getIfscCode(), e.getBankName(), e.getDailyWage(), e.getFixedTakeHome(),
                e.getUserId() != null, loginRole(e), temporaryPassword);
    }

    private static String blankToNull(String value) {
        return value == null || value.isBlank() ? null : value.trim();
    }

    private static String upperOrNull(String value) {
        String v = blankToNull(value);
        return v == null ? null : v.toUpperCase();
    }

    private String loginRole(Employee e) {
        return e.getUserId() == null ? null
                : userRepository.findById(e.getUserId()).map(u -> u.getRole().name()).orElse(null);
    }
}
