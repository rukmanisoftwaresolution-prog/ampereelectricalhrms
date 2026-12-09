package com.deere.hrms.corehr.service;

import com.deere.hrms.attendance.dto.AttendanceDtos.PunchInRequest;
import com.deere.hrms.attendance.dto.AttendanceDtos.PunchOutRequest;
import com.deere.hrms.attendance.entity.Attendance;
import com.deere.hrms.attendance.repository.AttendanceRepository;
import com.deere.hrms.attendance.service.AttendanceService;
import com.deere.hrms.assets.dto.AssetDtos.AdjustRequest;
import com.deere.hrms.assets.dto.AssetDtos.AssetRequest;
import com.deere.hrms.assets.dto.AssetDtos.AssignRequest;
import com.deere.hrms.assets.dto.AssetDtos.InventoryItemRequest;
import com.deere.hrms.assets.dto.AssetDtos.IssueRequest;
import com.deere.hrms.assets.dto.AssetDtos.ReturnRequest;
import com.deere.hrms.assets.dto.AssetDtos.StatusRequest;
import com.deere.hrms.assets.dto.AssetDtos.StockInRequest;
import com.deere.hrms.assets.service.AssetService;
import com.deere.hrms.assets.service.InventoryService;
import com.deere.hrms.claims.dto.ClaimDtos.ClaimDecision;
import com.deere.hrms.claims.dto.ClaimDtos.ClaimRequest;
import com.deere.hrms.claims.dto.ClaimDtos.PendingClaim;
import com.deere.hrms.claims.service.ClaimsService;
import com.deere.hrms.corehr.dto.DepartmentRequest;
import com.deere.hrms.corehr.dto.DesignationRequest;
import com.deere.hrms.corehr.dto.EmployeeRequest;
import com.deere.hrms.corehr.dto.LocationRequest;
import com.deere.hrms.corehr.dto.SubLocationRequest;
import com.deere.hrms.corehr.entity.Employee;
import com.deere.hrms.corehr.entity.EmployeeStatus;
import com.deere.hrms.common.exception.BusinessException;
import com.deere.hrms.common.exception.DuplicateResourceException;
import com.deere.hrms.corehr.repository.EmployeeRepository;
import com.deere.hrms.leave.dto.LeaveDtos.LeaveDecision;
import com.deere.hrms.leave.dto.LeaveDtos.LeaveRequestBody;
import com.deere.hrms.leave.dto.LeaveDtos.LeaveTypeRequest;
import com.deere.hrms.leave.dto.LeaveDtos.PendingLeave;
import com.deere.hrms.leave.service.LeaveService;
import com.deere.hrms.payroll.report.FormIxWriter;
import com.deere.hrms.payroll.report.SalaryStatementWriter;
import com.deere.hrms.payroll.report.WageData.Period;
import com.deere.hrms.payroll.report.WageDataService;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import com.deere.hrms.security.entity.User;
import com.deere.hrms.security.entity.UserRole;
import com.deere.hrms.security.repository.UserRepository;
import com.deere.hrms.recruitment.dto.RecruitmentDtos.CandidateRequest;
import com.deere.hrms.recruitment.service.RecruitmentService;
import jakarta.validation.Validator;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.MediaType;
import org.springframework.security.test.context.support.WithMockUser;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.web.servlet.MockMvc;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.Year;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.assertj.core.api.Assertions.within;
import static org.hamcrest.Matchers.hasItem;
import static org.hamcrest.Matchers.not;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.patch;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest
@AutoConfigureMockMvc
@ActiveProfiles("local")
@org.springframework.test.context.TestPropertySource(properties = "app.uploads.dir=target/test-uploads")
class EmployeeCodeIntegrationTest {

    @Autowired private EmployeeService employeeService;
    @Autowired private LocationService locationService;
    @Autowired private AttendanceService attendanceService;
    @Autowired private UserRepository userRepository;
    @Autowired private EmployeeLoginService employeeLoginService;
    @Autowired private LeaveService leaveService;
    @Autowired private ClaimsService claimsService;
    @Autowired private com.deere.hrms.claims.service.ClaimAttachmentService attachmentService;
    @Autowired private WageDataService wageDataService;
    @Autowired private AssetService assetService;
    @Autowired private InventoryService inventoryService;
    @Autowired private com.deere.hrms.partners.service.PartnerService partnerService;
    @Autowired private AttendanceRepository attendanceRepository;
    @Autowired private PasswordEncoder passwordEncoder;
    @Autowired private DepartmentService departmentService;
    @Autowired private DesignationService designationService;
    @Autowired private EmployeeRepository employeeRepository;
    @Autowired private RecruitmentService recruitmentService;
    @Autowired private Validator validator;
    @Autowired private MockMvc mockMvc;

    @Test
    void generatesCodesForEmployeesAndConversionsWithoutChangingExistingCodes() {
        LocalDate joiningDate = LocalDate.of(2026, 1, 1);
        EmployeeRequest first = request("first@example.test", joiningDate);
        var created = employeeService.create(first);
        assertThat(created.employeeCode()).isEqualTo("AE000001");
        assertThat(employeeService.get(created.id()).esic()).isEqualTo("001234");
        assertThat(employeeService.get(created.id()).uan()).isEqualTo("005678");
        assertThat(employeeService.get(created.id()).category()).isEqualTo("Skilled");
        assertThat(employeeService.get(created.id()).aadhaar()).isEqualTo("123412341234");
        assertThat(employeeService.get(created.id()).annualSalary()).isEqualByComparingTo("600000.50");

        // Creating an employee also creates a linked login with a one-time temporary password.
        assertThat(created.hasLogin()).isTrue();
        assertThat(created.temporaryPassword()).isNotBlank();
        assertThat(employeeService.get(created.id()).temporaryPassword()).isNull();
        var login = userRepository.findByEmployeeCode("AE000001").orElseThrow();
        assertThat(login.isEnabled()).isTrue();
        assertThat(login.isMustChangePassword()).isTrue();
        assertThat(passwordEncoder.matches(created.temporaryPassword(), login.getPasswordHash())).isTrue();

        employeeRepository.save(Employee.builder()
                .employeeCode("AE000002").orgId(1L).firstName("Existing").lastName("Employee")
                .email("existing@example.test").dateOfJoining(joiningDate).build());

        var next = employeeService.create(request("next@example.test", joiningDate));
        assertThat(next.employeeCode()).isEqualTo("AE000003");
        var updated = employeeService.update(created.id(),
                request("first@example.test", joiningDate, "009876", "005432", "Semi-skilled"));
        assertThat(updated.employeeCode()).isEqualTo("AE000001");
        var reloaded = employeeService.get(created.id());
        assertThat(reloaded.esic()).isEqualTo("009876");
        assertThat(reloaded.uan()).isEqualTo("005432");
        assertThat(reloaded.category()).isEqualTo("Semi-skilled");
        employeeService.updateStatus(created.id(), EmployeeStatus.INACTIVE, "  Resigned  ");
        assertThat(employeeService.get(created.id()).status()).isEqualTo(EmployeeStatus.INACTIVE);
        assertThat(userRepository.findByEmployeeCode("AE000001").orElseThrow().isEnabled()).isFalse();
        employeeService.updateStatus(created.id(), EmployeeStatus.ACTIVE, "Rehired");
        assertThat(userRepository.findByEmployeeCode("AE000001").orElseThrow().isEnabled()).isTrue();
        var history = employeeService.getStatusHistory(created.id());
        assertThat(history).hasSize(2);
        assertThat(history.get(0).previousStatus()).isEqualTo(EmployeeStatus.INACTIVE);
        assertThat(history.get(0).newStatus()).isEqualTo(EmployeeStatus.ACTIVE);
        assertThat(history.get(0).note()).isEqualTo("Rehired");
        assertThat(history.get(1).previousStatus()).isEqualTo(EmployeeStatus.ACTIVE);
        assertThat(history.get(1).newStatus()).isEqualTo(EmployeeStatus.INACTIVE);
        assertThat(history.get(1).note()).isEqualTo("Resigned");
        assertThat(history.get(0).createdAt()).isNotNull();
        assertThat(employeeService.getStatusHistory(next.id())).isEmpty();
        assertThatThrownBy(() -> employeeService.updateStatus(created.id(), EmployeeStatus.INACTIVE, "  "))
                .isInstanceOf(BusinessException.class);
        assertThatThrownBy(() -> employeeService.updateStatus(created.id(), EmployeeStatus.INACTIVE, "x".repeat(1001)))
                .isInstanceOf(BusinessException.class);
        assertThatThrownBy(() -> employeeService.updateStatus(created.id(), EmployeeStatus.ACTIVE, "No change"))
                .isInstanceOf(BusinessException.class);
        assertThat(employeeService.getStatusHistory(created.id())).hasSize(2);
        assertThat(employeeService.get(created.id()).status()).isEqualTo(EmployeeStatus.ACTIVE);

        var candidate = recruitmentService.createCandidate(new CandidateRequest(
                "Candidate Name", "candidate@example.test", null, "Developer", null, "PORTAL", null));
        Employee converted = recruitmentService.convertToEmployee(candidate.getId(), 1L, joiningDate);
        assertThat(converted.getEmployeeCode()).isEqualTo("AE000004");
        assertThat(recruitmentService.getCandidate(candidate.getId()).getConvertedEmployeeId())
                .isEqualTo(converted.getId());
    }

    private EmployeeRequest request(String email, LocalDate joiningDate) {
        return request(email, joiningDate, "001234", "005678", "Skilled");
    }

    @Test
    void locationsOnlyAcceptTheirOwnSubLocations() {
        var kolkata = locationService.create(new LocationRequest(1L, "Kolkata"));
        var howrah = locationService.addSubLocation(kolkata.id(), new SubLocationRequest("Howrah", 22.5958, 88.2636));
        var bhubaneswar = locationService.create(new LocationRequest(1L, "Bhubaneswar"));
        var khandagiri = locationService.addSubLocation(bhubaneswar.id(),
                new SubLocationRequest("Khandagiri", null, null));
        assertThat(howrah.latitude()).isEqualTo(22.5958);
        assertThat(howrah.longitude()).isEqualTo(88.2636);
        assertThatThrownBy(() -> locationService.addSubLocation(bhubaneswar.id(),
                new SubLocationRequest("Patia", 20.35, null))).isInstanceOf(BusinessException.class);
        assertThat(validator.validate(new SubLocationRequest("Bad", 91.0, 181.0)))
                .extracting(violation -> violation.getPropertyPath().toString())
                .containsExactlyInAnyOrder("latitude", "longitude");
        var updated = locationService.updateSubLocation(khandagiri.id(),
                new SubLocationRequest("Khandagiri", 20.2547, 85.7792));
        assertThat(updated.latitude()).isEqualTo(20.2547);

        var selection = locationService.resolve(1L, kolkata.id(), howrah.id(), null);
        assertThat(selection.locationName()).isEqualTo("Kolkata");
        assertThat(selection.subLocationId()).isEqualTo(howrah.id());
        assertThatThrownBy(() -> locationService.resolve(1L, bhubaneswar.id(), howrah.id(), null))
                .isInstanceOf(BusinessException.class);
        assertThatThrownBy(() -> locationService.resolve(1L, null, khandagiri.id(), null))
                .isInstanceOf(BusinessException.class);
        assertThatThrownBy(() -> locationService.create(new LocationRequest(1L, " kolkata ")))
                .isInstanceOf(DuplicateResourceException.class);

        var listed = locationService.listByOrg(1L);
        assertThat(listed).filteredOn(l -> l.id().equals(kolkata.id())).singleElement()
                .satisfies(l -> assertThat(l.subLocations()).extracting("name").containsExactly("Howrah"));

        locationService.deactivate(kolkata.id());
        assertThatThrownBy(() -> locationService.resolve(1L, kolkata.id(), null, null))
                .isInstanceOf(BusinessException.class);
        assertThatThrownBy(() -> locationService.create(new LocationRequest(1L, "Kolkata")))
                .isInstanceOf(DuplicateResourceException.class).hasMessageContaining("inactive");

        locationService.reactivate(kolkata.id());
        assertThat(locationService.resolve(1L, kolkata.id(), howrah.id(), null).locationName()).isEqualTo("Kolkata");

        locationService.deactivateSubLocation(howrah.id());
        var readded = locationService.addSubLocation(kolkata.id(), new SubLocationRequest("howrah", 22.6, 88.3));
        assertThat(readded.id()).isEqualTo(howrah.id());
        assertThat(readded.active()).isTrue();
        assertThat(readded.latitude()).isEqualTo(22.6);
    }

    @Test
    void departmentAndDesignationEditsCanChangeCodeButNotCollide() {
        var first = departmentService.create(new DepartmentRequest(1L, "ED1", "First", null, null));
        departmentService.create(new DepartmentRequest(1L, "ED2", "Second", null, null));
        var renamed = departmentService.update(first.id(), new DepartmentRequest(1L, "ED1", "Renamed", null, null));
        assertThat(renamed.name()).isEqualTo("Renamed");
        var recoded = departmentService.update(first.id(), new DepartmentRequest(1L, " ED3 ", "Renamed", null, null));
        assertThat(recoded.code()).isEqualTo("ED3");
        assertThatThrownBy(() -> departmentService.update(first.id(),
                new DepartmentRequest(1L, "ED2", "Renamed", null, null))).isInstanceOf(DuplicateResourceException.class);

        var lead = designationService.create(new DesignationRequest(1L, "EG1", "Lead", 4));
        designationService.create(new DesignationRequest(1L, "EG2", "Head", 5));
        var edited = designationService.update(lead.id(), new DesignationRequest(1L, "EG3", "Team Lead", 3));
        assertThat(edited.code()).isEqualTo("EG3");
        assertThat(edited.name()).isEqualTo("Team Lead");
        assertThat(edited.gradeLevel()).isEqualTo(3);
        assertThatThrownBy(() -> designationService.update(lead.id(), new DesignationRequest(1L, "EG2", "Team Lead", 3)))
                .isInstanceOf(DuplicateResourceException.class);
    }

    @Test
    void aadhaarAndSalaryAreOptionalButValidated() {
        LocalDate date = LocalDate.of(2026, 1, 1);
        var blank = new EmployeeRequest(1L, "Test", "Employee", "opt@example.test", null, null, null,
                null, null, null, date, null, null, null, "001234", "005678", "Skilled", null, null,
                null, null, null, null, null, null);
        assertThat(validator.validate(blank)).isEmpty();

        var invalid = new EmployeeRequest(1L, "Test", "Employee", "bad@example.test", null, null, null,
                null, null, null, date, null, null, null, "001234", "005678", "Skilled",
                "1234", new BigDecimal("-1"), null, null, null, null, null, null);
        assertThat(validator.validate(invalid))
                .extracting(violation -> violation.getPropertyPath().toString())
                .containsExactlyInAnyOrder("aadhaar", "annualSalary");
    }

    @Test
    void punchesAlwaysUseTheLoggedInUsersOwnEmployee() {
        LocalDate joined = LocalDate.of(2026, 1, 1);
        var linkedUser = userRepository.save(User.builder().employeeCode("PUNCH-U1").email("punch-user1@example.test")
                .passwordHash("x").fullName("Linked User").build());
        var mine = employeeRepository.save(Employee.builder().employeeCode("PUNCH-E1").orgId(1L)
                .firstName("Mine").lastName("Employee").email("mine@example.test")
                .userId(linkedUser.getId()).dateOfJoining(joined).build());
        var other = employeeRepository.save(Employee.builder().employeeCode("PUNCH-E2").orgId(1L)
                .firstName("Other").lastName("Employee").email("punch-user2@example.test")
                .dateOfJoining(joined).build());
        userRepository.save(User.builder().employeeCode("PUNCH-U2").email("punch-user2@example.test")
                .passwordHash("x").fullName("Email Matched").build());
        userRepository.save(User.builder().employeeCode("PUNCH-U3").email("punch-user3@example.test")
                .passwordHash("x").fullName("No Employee").build());

        assertThat(attendanceService.currentEmployee("punch-user1@example.test"))
                .hasValueSatisfying(e -> assertThat(e.employeeCode()).isEqualTo("PUNCH-E1"));
        assertThat(attendanceService.currentEmployee("punch-user2@example.test"))
                .hasValueSatisfying(e -> assertThat(e.id()).isEqualTo(other.getId()));
        assertThat(attendanceService.currentEmployee("punch-user3@example.test")).isEmpty();

        // Asking to punch as someone else is ignored: the record is created for the caller's own employee.
        var punched = attendanceService.punchIn("punch-user1@example.test",
                new PunchInRequest(other.getId(), null, null, null, null, "dev", "WEB", true, false));
        assertThat(punched.getEmployeeId()).isEqualTo(mine.getId());
        assertThat(punched.isBiometricVerified()).isFalse();

        LocalDate today = LocalDate.now();
        assertThat(attendanceService.history("punch-user1@example.test", null, today, today)).hasSize(1);
        assertThatThrownBy(() -> attendanceService.history("punch-user1@example.test", other.getId(), today, today))
                .isInstanceOf(BusinessException.class).hasMessageContaining("your own");
        assertThatThrownBy(() -> attendanceService.punchIn("punch-user3@example.test",
                new PunchInRequest(mine.getId(), null, null, null, null, "dev", "WEB", true, false)))
                .isInstanceOf(BusinessException.class).hasMessageContaining("No employee profile");
    }

    @Test
    void punchesAreLimitedToFiftyMetersOfTheAssignedSubLocation() {
        var location = locationService.create(new LocationRequest(1L, "Punch Test Site"));
        var gate = locationService.addSubLocation(location.id(), new SubLocationRequest("Gate", 20.2547, 85.7792));
        userRepository.save(User.builder().employeeCode("SITE-U1").email("site-user@example.test")
                .passwordHash("x").fullName("Site User").build());
        employeeRepository.save(Employee.builder().employeeCode("SITE-E1").orgId(1L)
                .firstName("Site").lastName("Employee").email("site-user@example.test")
                .locationId(location.id()).subLocationId(gate.id())
                .dateOfJoining(LocalDate.of(2026, 1, 1)).build());
        String email = "site-user@example.test";

        assertThat(attendanceService.currentEmployee(email)).hasValueSatisfying(e ->
                assertThat(e.workSite().name()).isEqualTo("Gate, Punch Test Site"));

        // 0.0009 degrees of latitude is about 100 m; 0.0003 is about 33 m.
        assertThatThrownBy(() -> attendanceService.punchIn(email,
                new PunchInRequest(null, null, null, null, null, "dev", "WEB", true, false)))
                .isInstanceOf(BusinessException.class).hasMessageContaining("location is required");
        assertThatThrownBy(() -> attendanceService.punchIn(email,
                new PunchInRequest(null, null, 20.2556, 85.7792, null, "dev", "WEB", true, false)))
                .isInstanceOf(BusinessException.class).hasMessageContaining("within 50 m");

        var punched = attendanceService.punchIn(email,
                new PunchInRequest(null, null, 20.2550, 85.7792, null, "dev", "WEB", true, false));
        assertThat(punched.isWithinGeofence()).isTrue();

        assertThatThrownBy(() -> attendanceService.punchOut(email,
                new PunchOutRequest(null, 20.2556, 85.7792, null, true, false, "tasks", "summary", null)))
                .isInstanceOf(BusinessException.class).hasMessageContaining("within 50 m");
        var out = attendanceService.punchOut(email,
                new PunchOutRequest(null, 20.2550, 85.7792, null, true, false, "tasks", "summary", null));
        assertThat(out.getPunchOutAt()).isNotNull();
    }

    @Test
    void loginsAreIssuedResetAndFollowEmployeeStatus() {
        var employee = employeeRepository.save(Employee.builder().employeeCode("LOGIN-E1").orgId(1L)
                .firstName("Login").lastName("Employee").email("login-e1@example.test").phoneNumber("9000000001")
                .dateOfJoining(LocalDate.of(2026, 1, 1)).build());

        var credentials = employeeLoginService.provision(employee.getId());
        assertThat(credentials.loginId()).isEqualTo("LOGIN-E1");
        // Temporary passwords satisfy the password policy: 12 characters with upper, lower and a digit.
        assertThat(credentials.temporaryPassword()).matches("(?=.*[A-Z])(?=.*[a-z])(?=.*\\d).{12}");
        assertThatThrownBy(() -> employeeLoginService.provision(employee.getId()))
                .isInstanceOf(BusinessException.class).hasMessageContaining("already has a login");

        var reset = employeeLoginService.resetPassword(employee.getId());
        assertThat(reset.temporaryPassword()).isNotEqualTo(credentials.temporaryPassword());
        var user = userRepository.findByEmployeeCode("LOGIN-E1").orElseThrow();
        assertThat(passwordEncoder.matches(reset.temporaryPassword(), user.getPasswordHash())).isTrue();
        assertThat(user.isMustChangePassword()).isTrue();

        employeeService.updateStatus(employee.getId(), EmployeeStatus.RESIGNED, "Resigned");
        assertThat(userRepository.findByEmployeeCode("LOGIN-E1").orElseThrow().isEnabled()).isFalse();
        employeeService.updateStatus(employee.getId(), EmployeeStatus.ON_LEAVE, "Back on leave");
        assertThat(userRepository.findByEmployeeCode("LOGIN-E1").orElseThrow().isEnabled()).isTrue();

        // An employee whose email already belongs to another login cannot be given a second one.
        var clash = employeeRepository.save(Employee.builder().employeeCode("LOGIN-E2").orgId(1L)
                .firstName("Clash").lastName("Employee").email("admin@hrms.local")
                .dateOfJoining(LocalDate.of(2026, 1, 1)).build());
        assertThatThrownBy(() -> employeeLoginService.provision(clash.getId()))
                .isInstanceOf(DuplicateResourceException.class);
    }

    @Test
    @WithMockUser(authorities = "EMPLOYEE_WRITE")
    void hrStatusChangeNeverLocksOutTheSuperAdminAccount() {
        var adminEmployee = adminEmployee();

        employeeService.updateStatus(adminEmployee.getId(), EmployeeStatus.TERMINATED, "Test");
        assertThat(userRepository.findByEmail("admin@hrms.local").orElseThrow().isEnabled()).isTrue();
    }

    @Test
    void eachRoleHasItsOwnPermissions() {
        assertThat(UserRole.EMPLOYEE.permissions()).contains("LEAVE_WRITE", "ATTENDANCE_WRITE")
                .doesNotContain("EMPLOYEE_WRITE", "DEPARTMENT_READ", "ROLE_MANAGE");
        assertThat(UserRole.ADMIN.permissions()).contains("EMPLOYEE_WRITE", "LEAVE_APPROVE")
                .doesNotContain("ROLE_MANAGE", "PAYROLL_PROCESS");
        assertThat(UserRole.SUPER_ADMIN.permissions())
                .contains("ROLE_MANAGE", "PAYROLL_PROCESS", "EMPLOYEE_WRITE", "LEAVE_APPROVE");
    }

    @Test
    void signInReportsTheRoleStoredOnTheLogin() throws Exception {
        mockMvc.perform(post("/v1/auth/login").contentType(MediaType.APPLICATION_JSON)
                        .content("{\"identifier\":\"admin@hrms.local\",\"password\":\"Admin@123\"}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.user.roles[0]").value("SUPER_ADMIN"))
                .andExpect(jsonPath("$.data.user.permissions", hasItem("ROLE_MANAGE")));

        var employee = employeeRepository.save(Employee.builder().employeeCode("ROLE-E1").orgId(1L)
                .firstName("Role").lastName("Employee").email("role-e1@example.test")
                .dateOfJoining(LocalDate.of(2026, 1, 1)).build());
        String password = employeeLoginService.provision(employee.getId()).temporaryPassword();
        mockMvc.perform(post("/v1/auth/login").contentType(MediaType.APPLICATION_JSON)
                        .content("{\"identifier\":\"ROLE-E1\",\"password\":\"" + password + "\"}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.user.roles[0]").value("EMPLOYEE"))
                .andExpect(jsonPath("$.data.user.permissions", not(hasItem("EMPLOYEE_WRITE"))));
    }

    @Test
    void rolesChangeOnlyWithinTheRules() {
        var employee = employeeRepository.save(Employee.builder().employeeCode("ROLE-E2").orgId(1L)
                .firstName("Role").lastName("Two").email("role-e2@example.test")
                .dateOfJoining(LocalDate.of(2026, 1, 1)).build());
        var noLogin = employeeRepository.save(Employee.builder().employeeCode("ROLE-E3").orgId(1L)
                .firstName("No").lastName("Login").email("role-e3@example.test")
                .dateOfJoining(LocalDate.of(2026, 1, 1)).build());
        employeeLoginService.provision(employee.getId());
        String caller = "admin@hrms.local";

        employeeLoginService.changeRole(employee.getId(), UserRole.ADMIN, caller);
        assertThat(userRepository.findByEmployeeCode("ROLE-E2").orElseThrow().getRole()).isEqualTo(UserRole.ADMIN);

        assertThatThrownBy(() -> employeeLoginService.changeRole(employee.getId(), UserRole.SUPER_ADMIN, "role-e2@example.test"))
                .isInstanceOf(BusinessException.class).hasMessageContaining("your own role");
        assertThatThrownBy(() -> employeeLoginService.changeRole(noLogin.getId(), UserRole.ADMIN, caller))
                .isInstanceOf(BusinessException.class).hasMessageContaining("no login");

        // The seeded admin is the only super admin, so it cannot be demoted.
        var adminEmployee = adminEmployee();
        assertThatThrownBy(() -> employeeLoginService.changeRole(adminEmployee.getId(), UserRole.EMPLOYEE, "someone@example.test"))
                .isInstanceOf(BusinessException.class).hasMessageContaining("at least one Super Admin");

        // With a second super admin the demotion is allowed again; put everything back afterwards.
        employeeLoginService.changeRole(employee.getId(), UserRole.SUPER_ADMIN, caller);
        assertThat(userRepository.countByRole(UserRole.SUPER_ADMIN)).isEqualTo(2);
        employeeLoginService.changeRole(employee.getId(), UserRole.EMPLOYEE, caller);
        assertThat(userRepository.findByEmployeeCode("ROLE-E2").orElseThrow().getRole()).isEqualTo(UserRole.EMPLOYEE);
        assertThat(userRepository.countByRole(UserRole.SUPER_ADMIN)).isEqualTo(1);
    }

    @Test
    @WithMockUser(authorities = "ROLE_MANAGE")
    void anUnknownRoleValueIsABadRequest() throws Exception {
        mockMvc.perform(put("/v1/employees/1/login/role").contentType(MediaType.APPLICATION_JSON)
                        .content("{\"role\":\"BOSS\"}"))
                .andExpect(status().isBadRequest());
    }

    @Test
    @WithMockUser(authorities = "EMPLOYEE_WRITE")
    void onlyUsersWhoCanManageRolesMayChangeThem() throws Exception {
        mockMvc.perform(put("/v1/employees/1/login/role").contentType(MediaType.APPLICATION_JSON)
                        .content("{\"role\":\"ADMIN\"}"))
                .andExpect(status().isForbidden());
    }

    /** The employee record linked to the seeded admin login, created on first use. */
    private Employee adminEmployee() {
        var admin = userRepository.findByEmail("admin@hrms.local").orElseThrow();
        return employeeRepository.findByUserId(admin.getId()).orElseGet(() -> employeeRepository.save(
                Employee.builder().employeeCode("LOGIN-ADM").orgId(1L)
                        .firstName("System").lastName("Admin").email("system-admin@example.test").userId(admin.getId())
                        .dateOfJoining(LocalDate.of(2026, 1, 1)).build()));
    }

    @Test
    void leaveIsFiledForTheLoggedInUsersOwnEmployeeAndBalanceIsEntitlementMinusApprovedDays() {
        LocalDate today = LocalDate.now();
        String email = "leave-user@example.test";
        userRepository.save(User.builder().employeeCode("LEAVE-U1").email(email)
                .passwordHash("x").fullName("Leave User").build());
        var mine = employeeRepository.save(Employee.builder().employeeCode("LEAVE-E1").orgId(1L)
                .firstName("Leave").lastName("User").email(email).dateOfJoining(LocalDate.of(2026, 1, 1)).build());
        var other = employeeRepository.save(Employee.builder().employeeCode("LEAVE-E2").orgId(1L)
                .firstName("Someone").lastName("Else").email("leave-other@example.test")
                .dateOfJoining(LocalDate.of(2026, 1, 1)).build());
        var type = leaveService.createType(new LeaveTypeRequest("TCL", "Test Casual", 5, true));

        // The employee id in the request is ignored; both end dates count (2 calendar days).
        var request = leaveService.requestLeave(email, new LeaveRequestBody(
                other.getId(), type.getId(), today.plusDays(1), today.plusDays(2), "rest"));
        assertThat(request.getEmployeeId()).isEqualTo(mine.getId());
        assertThat(request.getTotalDays()).isEqualTo(2);

        // A pending request does not reduce the balance; an Admin (HR) approving it does.
        assertThat(leaveService.balances(email, null)).filteredOn(b -> b.getLeaveTypeId().equals(type.getId()))
                .singleElement().satisfies(b -> assertThat(b.getRemaining()).isEqualTo(5));
        userRepository.save(User.builder().employeeCode("LEAVE-HR").email("leave-hr@example.test")
                .passwordHash("x").role(UserRole.ADMIN).build());
        leaveService.decide("leave-hr@example.test", request.getId(), new LeaveDecision("APPROVED", null));
        assertThat(leaveService.balances(email, null)).filteredOn(b -> b.getLeaveTypeId().equals(type.getId()))
                .singleElement().satisfies(b -> assertThat(b.getRemaining()).isEqualTo(3));

        // Asking for more days than remain is refused.
        assertThatThrownBy(() -> leaveService.requestLeave(email, new LeaveRequestBody(
                null, type.getId(), today.plusDays(10), today.plusDays(13), "too long")))
                .isInstanceOf(BusinessException.class).hasMessageContaining("Insufficient");

        // Past dates and dates more than a year ahead are refused.
        assertThatThrownBy(() -> leaveService.requestLeave(email, new LeaveRequestBody(
                null, type.getId(), today.minusDays(1), today, "past")))
                .isInstanceOf(BusinessException.class).hasMessageContaining("past");
        assertThatThrownBy(() -> leaveService.requestLeave(email, new LeaveRequestBody(
                null, type.getId(), today.plusYears(1), today.plusYears(1).plusDays(1), "far")))
                .isInstanceOf(BusinessException.class).hasMessageContaining("one year");
    }

    @Test
    void leaveIsApprovedInOneStepByHrAndNeverByTheApplicant() {
        String employee = "lv-emp@example.test";
        String hr = "lv-hr@example.test";
        String otherHr = "lv-hr2@example.test";
        String ceo = "lv-ceo@example.test";
        loginWithEmployee("LV-EMP", employee, UserRole.EMPLOYEE);
        loginWithEmployee("LV-HR", hr, UserRole.ADMIN);
        loginWithEmployee("LV-HR2", otherHr, UserRole.ADMIN);
        loginWithEmployee("LV-CEO", ceo, UserRole.SUPER_ADMIN);
        var type = leaveService.createType(new LeaveTypeRequest("OSA", "One Step", 10, true));
        LocalDate start = LocalDate.now().plusDays(1);

        // An employee's request waits for HR; employees cannot decide anything, including their own.
        var request = leaveService.requestLeave(employee, new LeaveRequestBody(
                null, type.getId(), start, start.plusDays(1), "family"));
        assertThat(request.getStatus()).isEqualTo("PENDING");
        assertThatThrownBy(() -> leaveService.decide(employee, request.getId(), new LeaveDecision("APPROVED", null)))
                .isInstanceOf(BusinessException.class).hasMessageContaining("Only an Admin");
        assertThat(leaveService.pendingFor(hr)).extracting(PendingLeave::id).contains(request.getId());

        // HR approves in a single step and the days are deducted.
        assertThat(leaveService.decide(hr, request.getId(), new LeaveDecision("APPROVED", null)).getStatus())
                .isEqualTo("APPROVED");
        assertThat(leaveService.balances(employee, null)).filteredOn(b -> b.getLeaveTypeId().equals(type.getId()))
                .singleElement().satisfies(b -> assertThat(b.getRemaining()).isEqualTo(8));

        // An Admin's own leave needs a Super Admin: not themselves, not another Admin.
        var hrRequest = leaveService.requestLeave(hr, new LeaveRequestBody(
                null, type.getId(), start.plusDays(7), start.plusDays(7), "personal"));
        assertThatThrownBy(() -> leaveService.decide(hr, hrRequest.getId(), new LeaveDecision("APPROVED", null)))
                .isInstanceOf(BusinessException.class).hasMessageContaining("your own");
        assertThatThrownBy(() -> leaveService.decide(otherHr, hrRequest.getId(), new LeaveDecision("APPROVED", null)))
                .isInstanceOf(BusinessException.class).hasMessageContaining("Super Admin");
        assertThat(leaveService.pendingFor(otherHr)).extracting(PendingLeave::id).doesNotContain(hrRequest.getId());
        assertThat(leaveService.pendingFor(ceo)).extracting(PendingLeave::id).contains(hrRequest.getId());
        assertThat(leaveService.decide(ceo, hrRequest.getId(), new LeaveDecision("APPROVED", null)).getStatus())
                .isEqualTo("APPROVED");

        // A Super Admin's own leave is approved automatically and never appears in anyone's queue.
        var ceoRequest = leaveService.requestLeave(ceo, new LeaveRequestBody(
                null, type.getId(), start.plusDays(14), start.plusDays(14), "away"));
        assertThat(ceoRequest.getStatus()).isEqualTo("APPROVED");
        assertThat(leaveService.pendingFor(hr)).extracting(PendingLeave::id).doesNotContain(ceoRequest.getId());
        assertThat(leaveService.balances(ceo, null)).filteredOn(b -> b.getLeaveTypeId().equals(type.getId()))
                .singleElement().satisfies(b -> assertThat(b.getRemaining()).isEqualTo(9));
    }

    @Test
    void approvalRechecksTheBalanceSoPendingRequestsCannotOverdrawIt() {
        LocalDate today = LocalDate.now();
        String employee = "lv-emp2@example.test";
        String hr = "lv-hr3@example.test";
        loginWithEmployee("LV-EMP2", employee, UserRole.EMPLOYEE);
        loginWithEmployee("LV-HR3", hr, UserRole.ADMIN);
        var type = leaveService.createType(new LeaveTypeRequest("OVD", "Overdraw Test", 5, true));

        // Each request fits the balance on its own (3 of 5 days), so both can be filed.
        var first = leaveService.requestLeave(employee, new LeaveRequestBody(
                null, type.getId(), today.plusDays(1), today.plusDays(3), "a"));
        var second = leaveService.requestLeave(employee, new LeaveRequestBody(
                null, type.getId(), today.plusDays(10), today.plusDays(12), "b"));

        leaveService.decide(hr, first.getId(), new LeaveDecision("APPROVED", null));
        assertThatThrownBy(() -> leaveService.decide(hr, second.getId(), new LeaveDecision("APPROVED", null)))
                .isInstanceOf(BusinessException.class).hasMessageContaining("Cannot approve");
        // Rejecting is still possible and leaves the balance alone.
        assertThat(leaveService.decide(hr, second.getId(), new LeaveDecision("REJECTED", "no balance")).getStatus())
                .isEqualTo("REJECTED");
    }

    /** A claim waits for HR then a Super Admin; an Admin's claim goes straight to a Super Admin. */
    @Test
    void claimsAreApprovedByHrThenSuperAdminAndDatesAreLimited() {
        String employee = "cl-emp@example.test";
        String hr = "cl-hr@example.test";
        String otherHr = "cl-hr2@example.test";
        String ceo = "cl-ceo@example.test";
        loginWithEmployee("CL-EMP", employee, UserRole.EMPLOYEE);
        loginWithEmployee("CL-HR", hr, UserRole.ADMIN);
        loginWithEmployee("CL-HR2", otherHr, UserRole.ADMIN);
        loginWithEmployee("CL-CEO", ceo, UserRole.SUPER_ADMIN);
        LocalDate today = LocalDate.now();
        java.util.function.Function<LocalDate, ClaimRequest> claimOn = d ->
                new ClaimRequest(null, null, "MEAL", "lunch", d, null, null, java.math.BigDecimal.valueOf(100), null);

        // Not in the future, and not older than one month.
        assertThatThrownBy(() -> claimsService.submitClaim(employee, claimOn.apply(today.plusDays(1))))
                .isInstanceOf(BusinessException.class).hasMessageContaining("future");
        assertThatThrownBy(() -> claimsService.submitClaim(employee, claimOn.apply(today.minusMonths(1).minusDays(1))))
                .isInstanceOf(BusinessException.class).hasMessageContaining("last month");
        var claim = claimsService.submitClaim(employee, claimOn.apply(today.minusMonths(1)));
        assertThat(claim.getStatus()).isEqualTo("SUBMITTED");

        // Step 1 is HR only; the Super Admin cannot skip it, and the employee cannot decide anything.
        assertThatThrownBy(() -> claimsService.financeDecision(ceo, claim.getId(), new ClaimDecision("APPROVE", null)))
                .isInstanceOf(BusinessException.class).hasMessageContaining("not waiting for Super Admin");
        assertThatThrownBy(() -> claimsService.managerDecision(ceo, claim.getId(), new ClaimDecision("APPROVE", null)))
                .isInstanceOf(BusinessException.class).hasMessageContaining("Admin (HR)");
        assertThatThrownBy(() -> claimsService.managerDecision(employee, claim.getId(), new ClaimDecision("APPROVE", null)))
                .isInstanceOf(BusinessException.class);
        assertThat(claimsService.pendingFor(hr)).extracting(PendingClaim::id).contains(claim.getId());
        assertThat(claimsService.pendingFor(ceo)).extracting(PendingClaim::id).doesNotContain(claim.getId());
        assertThat(claimsService.managerDecision(hr, claim.getId(), new ClaimDecision("APPROVE", null)).getStatus())
                .isEqualTo("MANAGER_APPROVED");

        // Step 2 is the Super Admin.
        assertThat(claimsService.pendingFor(ceo)).extracting(PendingClaim::id).contains(claim.getId());
        assertThatThrownBy(() -> claimsService.financeDecision(hr, claim.getId(), new ClaimDecision("APPROVE", null)))
                .isInstanceOf(BusinessException.class).hasMessageContaining("Super Admin");
        assertThat(claimsService.financeDecision(ceo, claim.getId(), new ClaimDecision("APPROVE", null)).getStatus())
                .isEqualTo("FINANCE_APPROVED");

        // An Admin's own claim needs only a Super Admin, never the Admin themselves or another Admin.
        var hrClaim = claimsService.submitClaim(hr, claimOn.apply(today));
        assertThat(hrClaim.getStatus()).isEqualTo("MANAGER_APPROVED");
        assertThat(claimsService.pendingFor(otherHr)).extracting(PendingClaim::id).doesNotContain(hrClaim.getId());
        assertThatThrownBy(() -> claimsService.financeDecision(otherHr, hrClaim.getId(), new ClaimDecision("APPROVE", null)))
                .isInstanceOf(BusinessException.class).hasMessageContaining("Super Admin");
        assertThat(claimsService.financeDecision(ceo, hrClaim.getId(), new ClaimDecision("REJECT", "no bill")).getStatus())
                .isEqualTo("REJECTED");

        // A Super Admin's own claim is approved when filed.
        assertThat(claimsService.submitClaim(ceo, claimOn.apply(today)).getStatus()).isEqualTo("FINANCE_APPROVED");
    }

    /**
     * October 2025 has 31 days and 4 Sundays. A skilled worker (578 a day) present on all 27 other days must
     * come out as in the existing CL-III statement: earned 15,606, bonus 1,300, PF 1,872.72, ESIC 117.
     */
    @Test
    void salaryStatementAndFormIxAreBuiltFromAttendance() throws Exception {
        var worker = employeeRepository.save(Employee.builder().employeeCode("WG-1").orgId(1L)
                .firstName("Wage").lastName("Worker").email("wage@example.test")
                .dateOfJoining(LocalDate.of(2025, 1, 1)).category("Skilled").esic("111").uan("222")
                .fatherName("Dad Worker").bankAccountNo("123456789012").ifscCode("SBIN0001234").bankName("SBI")
                .gender("Male").build());
        for (LocalDate d = LocalDate.of(2025, 10, 1); d.getMonthValue() == 10; d = d.plusDays(1)) {
            if (d.getDayOfWeek() != java.time.DayOfWeek.SUNDAY) {
                attendanceRepository.save(Attendance.builder().employeeId(worker.getId()).attendanceDate(d).build());
            }
        }

        Period month = WageDataService.calendarMonth(10, 2025);
        byte[] statement = SalaryStatementWriter.write("TEST CO", null, month, wageDataService.collect(month, null));
        try (XSSFWorkbook wb = new XSSFWorkbook(new java.io.ByteArrayInputStream(statement))) {
            Sheet sheet = wb.getSheetAt(0);
            assertThat(sheet.getRow(2).getCell(0).getStringCellValue())
                    .isEqualTo("ALL LOCATIONS STAFF SALARY STATEMENT FOR THE MONTH OF OCTOBER-25");
            var row = java.util.stream.StreamSupport.stream(sheet.spliterator(), false)
                    .filter(r -> r.getCell(1) != null && "Wage Worker".equals(r.getCell(1).getStringCellValue()))
                    .findFirst().orElseThrow();
            assertThat(row.getCell(9).getNumericCellValue()).isEqualTo(27);   // working days
            assertThat(row.getCell(10).getNumericCellValue()).isEqualTo(27);  // present
            assertThat(row.getCell(11).getNumericCellValue()).isEqualTo(0);   // absent
            assertThat(row.getCell(12).getNumericCellValue()).isEqualTo(4);   // Sundays
            assertThat(row.getCell(15).getNumericCellValue()).isEqualTo(578); // rate from the category
            assertThat(row.getCell(19).getNumericCellValue()).isEqualTo(15606);
            assertThat(row.getCell(27).getNumericCellValue()).isEqualTo(1300);
            assertThat(row.getCell(29).getNumericCellValue()).isEqualTo(16906);
            assertThat(row.getCell(30).getNumericCellValue()).isCloseTo(1872.72, within(0.001));
            assertThat(row.getCell(31).getNumericCellValue()).isEqualTo(117);
            assertThat(row.getCell(36).getNumericCellValue()).isEqualTo(14916); // in hand
            assertThat(row.getCell(38).getNumericCellValue()).isEqualTo(508);   // employer ESIC
            assertThat(row.getCell(42).getStringCellValue()).isEqualTo("123456789012");
        }

        // The payslip PDF uses the same rules, so the worker's figures equal the statement row above.
        var slipRow = wageDataService.collectOne(worker.getId(), month).orElseThrow();
        var slip = com.deere.hrms.payroll.report.PayslipPdfWriter.figures(slipRow);
        assertThat(slip.basic()).isEqualTo(15606);
        assertThat(slip.gross()).isEqualTo(16906);
        assertThat(slip.pf()).isCloseTo(1872.72, within(0.001));
        assertThat(slip.net()).isEqualTo(14916);
        assertThat(new String(com.deere.hrms.payroll.report.PayslipPdfWriter.write("TEST CO", month, slipRow),
                0, 4, java.nio.charset.StandardCharsets.US_ASCII)).isEqualTo("%PDF");
        assertThat(wageDataService.collectOne(-1L, month)).isEmpty();

        // Form IX covers 26 Sep to 25 Oct: 30 day columns. Present 1-25 Oct except Sundays 5, 12, 19.
        Period cycle = WageDataService.cycle26To25(10, 2025);
        assertThat(cycle.days()).isEqualTo(30);
        byte[] register = FormIxWriter.write("TEST CO", null, cycle, wageDataService.collect(cycle, null));
        try (XSSFWorkbook wb = new XSSFWorkbook(new java.io.ByteArrayInputStream(register))) {
            Sheet sheet = wb.getSheetAt(0);
            assertThat(sheet.getRow(0).getCell(0).getStringCellValue()).isEqualTo("FORM IX");
            assertThat(sheet.getRow(4).getCell(12).getStringCellValue()).isEqualTo("From 26-09-2025 To 25-10-2025");
            int normal = java.util.stream.StreamSupport.stream(sheet.spliterator(), false)
                    .filter(r -> r.getCell(3) != null && "Wage Worker".equals(r.getCell(3).getStringCellValue()))
                    .findFirst().orElseThrow().getRowNum();
            var r = sheet.getRow(normal);
            assertThat(r.getCell(4).getStringCellValue()).isEqualTo("Dad Worker");
            assertThat(r.getCell(5).getStringCellValue()).isEqualTo("M");
            assertThat(r.getCell(12).getStringCellValue()).isEqualTo("A");      // 26 Sep, before any punch
            assertThat(r.getCell(14).getStringCellValue()).isEqualTo("W/O");    // 28 Sep is a Sunday
            assertThat(r.getCell(17).getStringCellValue()).isEqualTo("P");      // 1 Oct
            assertThat(sheet.getRow(normal + 1).getCell(11).getStringCellValue()).isEqualTo("O. T.");
            int basic = 12 + 30;
            assertThat(r.getCell(basic).getNumericCellValue()).isEqualTo(22);   // basic days
            assertThat(r.getCell(basic + 1).getNumericCellValue()).isEqualTo(4); // Sundays (28 Sep, 5, 12, 19 Oct)
            assertThat(r.getCell(basic + 5).getNumericCellValue()).isEqualTo(12716); // 22 x 578
            assertThat(r.getCell(basic + 12).getNumericCellValue()).isEqualTo(104);  // ESI 0.75%, rounded up
            assertThat(r.getCell(basic + 15).getNumericCellValue()).isCloseTo(1525.92, within(0.001)); // EPF 12%
            assertThat(r.getCell(basic + 26).getStringCellValue()).isEqualTo("123456789012");
        }

        assertThatThrownBy(() -> WageDataService.calendarMonth(13, 2025)).isInstanceOf(BusinessException.class);
    }

    @Test
    void holidaysCanBeAddedOncePerDateAndDeleted() {
        LocalDate date = LocalDate.of(2031, 8, 15);
        var holiday = leaveService.addHoliday(new com.deere.hrms.leave.dto.LeaveDtos.HolidayRequest(
                " Independence Day ", date, null));
        assertThat(holiday.getName()).isEqualTo("Independence Day");
        assertThat(holiday.isOptional()).isFalse();
        assertThat(leaveService.holidays(2031)).extracting("id").contains(holiday.getId());

        assertThatThrownBy(() -> leaveService.addHoliday(
                new com.deere.hrms.leave.dto.LeaveDtos.HolidayRequest("Again", date, true)))
                .isInstanceOf(DuplicateResourceException.class);

        leaveService.deleteHoliday(holiday.getId());
        assertThat(leaveService.holidays(2031)).isEmpty();
        assertThatThrownBy(() -> leaveService.deleteHoliday(holiday.getId()))
                .isInstanceOf(com.deere.hrms.common.exception.ResourceNotFoundException.class);
    }

    @Test
    void assetsAreAssignedOneHolderAtATimeAndEveryStepIsRecorded() {
        Employee ravi = loginWithEmployee("AS-RAVI", "as-ravi@example.test", UserRole.EMPLOYEE);
        Employee sita = loginWithEmployee("AS-SITA", "as-sita@example.test", UserRole.EMPLOYEE);

        var drill = assetService.create(new AssetRequest(null, "Tool", "Hammer Drill", "Bosch", "GBH 2-26",
                "SN-DRILL-1", LocalDate.of(2026, 1, 10), new BigDecimal("8500"), LocalDate.of(2028, 1, 10),
                null, "NEW", null));
        assertThat(drill.assetTag()).isEqualTo(String.format("AST-%05d", drill.id()));
        assertThat(drill.status()).isEqualTo("AVAILABLE");
        assertThatThrownBy(() -> assetService.create(new AssetRequest(drill.assetTag(), "Tool", "Other", null,
                null, null, null, null, null, null, null, null)))
                .isInstanceOf(DuplicateResourceException.class);
        assertThatThrownBy(() -> assetService.create(new AssetRequest(null, "Tool", "Other", null, null,
                "sn-drill-1", null, null, null, null, null, null)))
                .isInstanceOf(DuplicateResourceException.class).hasMessageContaining("Serial");

        // One holder at a time, and the date cannot be in the past.
        assertThatThrownBy(() -> assetService.assign(drill.id(), new AssignRequest(
                ravi.getId(), LocalDate.now().minusDays(1), null))).isInstanceOf(BusinessException.class);
        var given = assetService.assign(drill.id(), new AssignRequest(
                ravi.getId(), LocalDate.now().plusDays(7), "for the site job"));
        assertThat(given.status()).isEqualTo("ASSIGNED");
        assertThat(given.assignedEmployeeCode()).isEqualTo("AS-RAVI");
        assertThatThrownBy(() -> assetService.assign(drill.id(), new AssignRequest(sita.getId(), null, null)))
                .isInstanceOf(BusinessException.class).hasMessageContaining("already assigned to");
        assertThat(assetService.mine("as-ravi@example.test")).extracting("id").contains(drill.id());
        assertThat(assetService.mine("as-sita@example.test")).isEmpty();
        assertThat(assetService.heldBy(ravi.getId())).hasSize(1);

        // Coming back damaged sends it to repair, and it cannot be handed out until it is repaired.
        var back = assetService.returnAsset(drill.id(), new ReturnRequest("DAMAGED", "chuck broken"));
        assertThat(back.status()).isEqualTo("IN_REPAIR");
        assertThat(back.assignedEmployeeId()).isNull();
        assertThatThrownBy(() -> assetService.assign(drill.id(), new AssignRequest(sita.getId(), null, null)))
                .isInstanceOf(BusinessException.class).hasMessageContaining("in repair");
        assertThatThrownBy(() -> assetService.returnAsset(drill.id(), new ReturnRequest("GOOD", null)))
                .isInstanceOf(BusinessException.class);
        var repaired = assetService.changeStatus(drill.id(), new StatusRequest("AVAILABLE", "new chuck fitted"));
        assertThat(repaired.condition()).isEqualTo("GOOD");
        assetService.assign(drill.id(), new AssignRequest(sita.getId(), null, null));

        // Full history, newest first, and per-employee history.
        assertThat(assetService.history(drill.id())).extracting("type")
                .containsExactly("ASSIGNED", "REPAIRED", "SENT_TO_REPAIR", "RETURNED", "ASSIGNED", "CREATED");
        assertThat(assetService.employeeHistory(ravi.getId())).extracting("type").containsExactly("RETURNED", "ASSIGNED");

        // Lost while with someone, then found; a retired asset is closed for good.
        assertThat(assetService.changeStatus(drill.id(), new StatusRequest("LOST", null)).status()).isEqualTo("LOST");
        assertThat(assetService.heldBy(sita.getId())).isEmpty();
        assertThat(assetService.employeeHistory(sita.getId())).extracting("type").contains("LOST");
        assetService.changeStatus(drill.id(), new StatusRequest("AVAILABLE", "found in the store"));
        assetService.changeStatus(drill.id(), new StatusRequest("RETIRED", null));
        assertThatThrownBy(() -> assetService.changeStatus(drill.id(), new StatusRequest("AVAILABLE", null)))
                .isInstanceOf(BusinessException.class);
        assertThatThrownBy(() -> assetService.update(drill.id(), new AssetRequest(null, "Tool", "Renamed", null,
                null, null, null, null, null, null, null, null))).isInstanceOf(BusinessException.class);

        assertThat(assetService.list("drill", "", "")).hasSize(1);
        assertThat(assetService.summary().retired()).isGreaterThanOrEqualTo(1);
    }

    @Test
    void inventoryStockOnlyChangesThroughRecordedMovements() {
        Employee ravi = loginWithEmployee("IN-RAVI", "in-ravi@example.test", UserRole.EMPLOYEE);
        var gloves = inventoryService.create(new InventoryItemRequest(null, "Safety Gloves", "Safety", "Pair",
                new BigDecimal("8"), null, null, null));
        assertThat(gloves.itemCode()).startsWith("INV-");
        assertThat(gloves.quantityOnHand()).isEqualByComparingTo("0");

        inventoryService.stockIn(gloves.id(), new StockInRequest(new BigDecimal("10"), "PO-77", null));
        var afterIssue = inventoryService.issue(gloves.id(), new IssueRequest(new BigDecimal("4"), ravi.getId(), null));
        assertThat(afterIssue.quantityOnHand()).isEqualByComparingTo("6");
        assertThat(afterIssue.lowStock()).isTrue(); // 6 is at or under the reorder level of 8

        assertThatThrownBy(() -> inventoryService.issue(gloves.id(), new IssueRequest(new BigDecimal("7"),
                ravi.getId(), null))).isInstanceOf(BusinessException.class).hasMessageContaining("Only 6");
        // Only what was issued can come back.
        assertThatThrownBy(() -> inventoryService.returnStock(gloves.id(), new IssueRequest(new BigDecimal("5"),
                ravi.getId(), null))).isInstanceOf(BusinessException.class).hasMessageContaining("holds only 4");
        assertThat(inventoryService.returnStock(gloves.id(), new IssueRequest(new BigDecimal("3"), ravi.getId(), null))
                .quantityOnHand()).isEqualByComparingTo("9");

        // A stock-take correction needs a reason and records the difference.
        var counted = inventoryService.adjust(gloves.id(), new AdjustRequest(new BigDecimal("8"), "stock-take"));
        assertThat(counted.quantityOnHand()).isEqualByComparingTo("8");
        assertThatThrownBy(() -> inventoryService.adjust(gloves.id(), new AdjustRequest(new BigDecimal("8"), "same")))
                .isInstanceOf(BusinessException.class);

        var history = inventoryService.history(gloves.id());
        assertThat(history).extracting("type").containsExactly("ADJUSTMENT", "RETURN", "ISSUE", "STOCK_IN");
        assertThat(history.get(0).quantityChange()).isEqualByComparingTo("-1");
        assertThat(history.get(0).balanceAfter()).isEqualByComparingTo("8");
        assertThat(inventoryService.employeeHistory(ravi.getId())).extracting("type").containsExactly("RETURN", "ISSUE");
        assertThat(inventoryService.list("glove", "", true, false)).hasSize(1);

        // An inactive item takes no more stock.
        inventoryService.update(gloves.id(), new InventoryItemRequest(null, "Safety Gloves", "Safety", "Pair",
                new BigDecimal("8"), null, false, null));
        assertThatThrownBy(() -> inventoryService.stockIn(gloves.id(), new StockInRequest(BigDecimal.ONE, null, null)))
                .isInstanceOf(BusinessException.class);
        assertThat(inventoryService.list("glove", "", false, false)).isEmpty();
    }

    @Test
    void claimBillsAreCheckedByContentAndOnlyTheClaimantAndApproversCanOpenThem() {
        String emp = "bill-emp@example.test";
        String other = "bill-other@example.test";
        String hr = "bill-hr@example.test";
        loginWithEmployee("BILL-EMP", emp, UserRole.EMPLOYEE);
        loginWithEmployee("BILL-OTH", other, UserRole.EMPLOYEE);
        loginWithEmployee("BILL-HR", hr, UserRole.ADMIN);
        var claim = claimsService.submitClaim(emp, new ClaimRequest(null, null, "MEAL", "lunch",
                LocalDate.now(), null, null, java.math.BigDecimal.valueOf(250), null));

        byte[] pdf = "%PDF-1.4 test bill".getBytes(java.nio.charset.StandardCharsets.US_ASCII);
        var saved = attachmentService.upload(emp, claim.getId(), new org.springframework.mock.web.MockMultipartFile(
                "file", "..\\..\\evil/bill one.pdf", "text/html", pdf));
        assertThat(saved.contentType()).isEqualTo("application/pdf"); // decided from the content, not the header
        assertThat(saved.fileName()).isEqualTo("bill one.pdf");        // path parts stripped

        // A renamed text file, an empty file and an oversize file are refused.
        assertThatThrownBy(() -> attachmentService.upload(emp, claim.getId(),
                new org.springframework.mock.web.MockMultipartFile("file", "x.pdf", "application/pdf",
                        "just text".getBytes())))
                .isInstanceOf(BusinessException.class).hasMessageContaining("PDF, JPG or PNG");
        assertThatThrownBy(() -> attachmentService.upload(emp, claim.getId(),
                new org.springframework.mock.web.MockMultipartFile("file", "x.pdf", "application/pdf", new byte[0])))
                .isInstanceOf(BusinessException.class);
        byte[] big = new byte[6 * 1024 * 1024];
        System.arraycopy(pdf, 0, big, 0, pdf.length);
        assertThatThrownBy(() -> attachmentService.upload(emp, claim.getId(),
                new org.springframework.mock.web.MockMultipartFile("file", "big.pdf", "application/pdf", big)))
                .isInstanceOf(BusinessException.class).hasMessageContaining("5 MB");

        // Only the claimant adds files; the claimant and an approver can open them; other employees cannot.
        assertThatThrownBy(() -> attachmentService.upload(hr, claim.getId(),
                new org.springframework.mock.web.MockMultipartFile("file", "b.pdf", "application/pdf", pdf)))
                .isInstanceOf(BusinessException.class).hasMessageContaining("Only the person");
        assertThat(attachmentService.open(emp, saved.id()).bytes()).isEqualTo(pdf);
        assertThat(attachmentService.open(hr, saved.id()).contentType()).isEqualTo("application/pdf");
        assertThat(attachmentService.list(hr, claim.getId())).hasSize(1);
        assertThatThrownBy(() -> attachmentService.open(other, saved.id()))
                .isInstanceOf(BusinessException.class).hasMessageContaining("your own");
        assertThatThrownBy(() -> attachmentService.list(other, claim.getId())).isInstanceOf(BusinessException.class);

        // At most five files per claim.
        for (int i = 0; i < 4; i++) {
            attachmentService.upload(emp, claim.getId(),
                    new org.springframework.mock.web.MockMultipartFile("file", "b" + i + ".pdf", "application/pdf", pdf));
        }
        assertThatThrownBy(() -> attachmentService.upload(emp, claim.getId(),
                new org.springframework.mock.web.MockMultipartFile("file", "six.pdf", "application/pdf", pdf)))
                .isInstanceOf(BusinessException.class).hasMessageContaining("at most 5");

        // The claimant can remove a bill while the claim is pending, but not once it is finally approved.
        attachmentService.delete(emp, saved.id());
        assertThat(attachmentService.list(emp, claim.getId())).hasSize(4);
        var remaining = attachmentService.list(emp, claim.getId()).get(0);
        assertThatThrownBy(() -> attachmentService.delete(other, remaining.id()))
                .isInstanceOf(BusinessException.class).hasMessageContaining("Only the person");
        String ceo = "bill-ceo@example.test";
        loginWithEmployee("BILL-CEO", ceo, UserRole.SUPER_ADMIN);
        claimsService.managerDecision(hr, claim.getId(), new ClaimDecision("APPROVE", null));
        claimsService.financeDecision(ceo, claim.getId(), new ClaimDecision("APPROVE", null));
        assertThatThrownBy(() -> attachmentService.delete(emp, remaining.id()))
                .isInstanceOf(BusinessException.class).hasMessageContaining("approved or closed");
        assertThat(attachmentService.open(emp, remaining.id()).bytes()).isEqualTo(pdf); // still there
    }

    @Test
    void clientsAndVendorsAreKeptApartAndValidated() throws Exception {
        var req = new com.deere.hrms.partners.dto.PartnerDtos.PartnerRequest("Tata Power Ltd", "R Mohanty",
                "9437012345", "r.mohanty@example.test", "Plot 12, Mouza Goilundi", "Berhampur", "Odisha",
                "760010", "21aotpc9958a1zw", "aotpc9958a", "208586", null, null, null, null, " main client ");
        var client = partnerService.create(com.deere.hrms.partners.entity.PartnerKind.CLIENT, req);
        assertThat(client.code()).isEqualTo(String.format("CL-%04d", client.id()));
        assertThat(client.gstin()).isEqualTo("21AOTPC9958A1ZW"); // stored in capitals
        assertThat(client.notes()).isEqualTo("main client");

        // The same name or GSTIN twice for one kind is refused, but a vendor may share them.
        assertThatThrownBy(() -> partnerService.create(com.deere.hrms.partners.entity.PartnerKind.CLIENT, req))
                .isInstanceOf(DuplicateResourceException.class);
        var vendor = partnerService.create(com.deere.hrms.partners.entity.PartnerKind.VENDOR, req);
        assertThat(vendor.code()).startsWith("VN-");

        // A vendor cannot be reached through the clients type, and lists are separate.
        assertThatThrownBy(() -> partnerService.update(com.deere.hrms.partners.entity.PartnerKind.CLIENT,
                vendor.id(), req)).isInstanceOf(com.deere.hrms.common.exception.ResourceNotFoundException.class);
        assertThat(partnerService.list(com.deere.hrms.partners.entity.PartnerKind.CLIENT, "tata", false))
                .extracting("id").containsExactly(client.id());

        // Deactivated partners drop out of the default list and can be brought back.
        partnerService.setActive(com.deere.hrms.partners.entity.PartnerKind.CLIENT, client.id(), false);
        assertThat(partnerService.list(com.deere.hrms.partners.entity.PartnerKind.CLIENT, "tata", false)).isEmpty();
        assertThat(partnerService.list(com.deere.hrms.partners.entity.PartnerKind.CLIENT, "tata", true)).hasSize(1);
        assertThat(partnerService.setActive(com.deere.hrms.partners.entity.PartnerKind.CLIENT, client.id(), true).active()).isTrue();

        // Bad GSTIN / pincode / email are caught by validation.
        var bad = new com.deere.hrms.partners.dto.PartnerDtos.PartnerRequest("X", null, "12", "not-mail", null, null,
                null, "12", "BADGST", "PAN", null, null, null, "123", "ifsc", null);
        assertThat(validator.validate(bad)).extracting(v -> v.getPropertyPath().toString())
                .containsExactlyInAnyOrder("phone", "email", "pincode", "gstin", "pan", "bankAccountNo", "ifscCode");
    }

    /** A login with the given role and its employee record, linked together. */
    private Employee loginWithEmployee(String code, String email, UserRole role) {
        var user = userRepository.save(User.builder().employeeCode(code).email(email).passwordHash("x")
                .fullName(code).role(role).build());
        return employeeRepository.save(Employee.builder().employeeCode(code).orgId(1L).firstName(code)
                .lastName("Test").email(email).userId(user.getId())
                .dateOfJoining(LocalDate.of(2026, 1, 1)).build());
    }

    @Test
    void requiresEsicUanAndAValidCategory() {
        var invalid = request("test@example.test", LocalDate.of(2026, 1, 1), " ", "", "Unknown");
        assertThat(validator.validate(invalid))
                .extracting(violation -> violation.getPropertyPath().toString())
                .containsExactlyInAnyOrder("esic", "uan", "category");
    }

    @Test
    @WithMockUser(username = "hr@example.test", authorities = "EMPLOYEE_WRITE")
    void statusEndpointsRequireNoteAndReturnHistory() throws Exception {
        Employee employee = employeeRepository.save(Employee.builder()
                .employeeCode("STATUS-TEST").orgId(1L).firstName("Status").lastName("Test")
                .email("status@example.test").dateOfJoining(LocalDate.of(2026, 1, 1)).build());
        String path = "/v1/employees/" + employee.getId();

        mockMvc.perform(patch(path + "/status").param("status", "INACTIVE"))
                .andExpect(status().isBadRequest());
        mockMvc.perform(patch(path + "/status").param("status", "INACTIVE")
                        .contentType(MediaType.APPLICATION_JSON).content("{\"note\":\"  \"}"))
                .andExpect(status().isBadRequest());
        mockMvc.perform(patch(path + "/status").param("status", "INACTIVE")
                        .contentType(MediaType.APPLICATION_JSON).content("{\"note\":\"Resigned\"}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.status").value("INACTIVE"));
        mockMvc.perform(get(path + "/status-history"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data[0].previousStatus").value("ACTIVE"))
                .andExpect(jsonPath("$.data[0].newStatus").value("INACTIVE"))
                .andExpect(jsonPath("$.data[0].note").value("Resigned"))
                .andExpect(jsonPath("$.data[0].createdBy").value("hr@example.test"));
    }

    @Test
    @WithMockUser(authorities = "EMPLOYEE_READ")
    void statusHistoryRequiresEmployeeWritePermission() throws Exception {
        mockMvc.perform(get("/v1/employees/1/status-history"))
                .andExpect(status().isForbidden());
    }

    private EmployeeRequest request(String email, LocalDate joiningDate, String esic, String uan, String category) {
        return new EmployeeRequest(1L, "Test", "Employee", email, null, null, null,
                null, null, null, joiningDate, null, null, null, esic, uan, category,
                "123412341234", new BigDecimal("600000.50"),
                "Test Father", "12345678901", "sbin0001234", "SBI", new BigDecimal("578"), null);
    }
}
