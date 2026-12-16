package com.deere.hrms.corehr.service;

import com.deere.hrms.corehr.repository.EmployeeRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;

import java.util.Locale;
import java.util.Objects;

@Component
@RequiredArgsConstructor
public class EmployeeCodeGenerator {

    private final JdbcTemplate jdbcTemplate;
    private final EmployeeRepository employeeRepository;

    public String nextCode() {
        String code;
        do {
            Long next = Objects.requireNonNull(
                    jdbcTemplate.queryForObject("SELECT nextval('employee_code_seq')", Long.class),
                    "Employee code sequence returned no value");
            code = "AE" + String.format(Locale.ROOT, "%06d", next);
        } while (employeeRepository.existsByEmployeeCode(code));
        return code;
    }
}
