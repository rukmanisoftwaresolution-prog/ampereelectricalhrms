package com.deere.hrms.corehr.dto;

/** The employee record that belongs to the logged-in user. */
public record CurrentEmployeeResponse(Long id, String employeeCode, String fullName) {}
