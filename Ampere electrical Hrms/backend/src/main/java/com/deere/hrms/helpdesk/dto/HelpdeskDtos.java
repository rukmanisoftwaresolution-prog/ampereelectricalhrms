package com.deere.hrms.helpdesk.dto;

import jakarta.validation.constraints.NotBlank;

public class HelpdeskDtos {

    public record TicketRequest(
            @NotBlank String category,   // HR or IT
            @NotBlank String subject,
            String description,
            String priority
    ) {}

    public record CommentRequest(
            @NotBlank String message
    ) {}

    public record FaqRequest(
            @NotBlank String category,
            @NotBlank String question,
            @NotBlank String answer
    ) {}
}
