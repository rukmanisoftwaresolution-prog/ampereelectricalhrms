package com.deere.hrms.corehr.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

public record EmployeeStatusNoteRequest(
        @NotBlank(message = "A status change note is required")
        @Size(max = 1000, message = "Status change note must be at most 1000 characters")
        String note
) {}
