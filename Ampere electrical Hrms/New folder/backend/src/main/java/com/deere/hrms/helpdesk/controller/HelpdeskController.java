package com.deere.hrms.helpdesk.controller;

import com.deere.hrms.common.response.ApiResponse;
import com.deere.hrms.common.response.PageResponse;
import com.deere.hrms.helpdesk.dto.HelpdeskDtos.*;
import com.deere.hrms.helpdesk.entity.Faq;
import com.deere.hrms.helpdesk.entity.Ticket;
import com.deere.hrms.helpdesk.entity.TicketComment;
import com.deere.hrms.helpdesk.service.HelpdeskService;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Pageable;
import org.springframework.data.web.PageableDefault;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Tag(name = "Helpdesk", description = "HR/IT tickets, comments, SLA, FAQs")
@RestController
@RequestMapping("/v1/helpdesk")
@RequiredArgsConstructor
public class HelpdeskController {

    private final HelpdeskService service;

    @PreAuthorize("hasAuthority('HELPDESK_WRITE')")
    @PostMapping("/tickets")
    public ResponseEntity<ApiResponse<Ticket>> create(@AuthenticationPrincipal String email,
            @Valid @RequestBody TicketRequest req) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.created(service.createTicket(email, req), "Ticket created"));
    }

    @PreAuthorize("hasAuthority('HELPDESK_WRITE')")
    @PatchMapping("/tickets/{id}/assign")
    public ResponseEntity<ApiResponse<Ticket>> assign(@PathVariable Long id, @RequestParam Long assigneeUserId) {
        return ResponseEntity.ok(ApiResponse.ok(service.assign(id, assigneeUserId), "Ticket assigned"));
    }

    @PreAuthorize("hasAuthority('HELPDESK_WRITE')")
    @PatchMapping("/tickets/{id}/status")
    public ResponseEntity<ApiResponse<Ticket>> status(@PathVariable Long id, @RequestParam String status) {
        return ResponseEntity.ok(ApiResponse.ok(service.updateStatus(id, status), "Status updated"));
    }

    @PreAuthorize("hasAuthority('HELPDESK_WRITE')")
    @PostMapping("/tickets/{id}/comments")
    public ResponseEntity<ApiResponse<TicketComment>> comment(@AuthenticationPrincipal String email,
            @PathVariable Long id, @Valid @RequestBody CommentRequest req) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.created(service.addComment(email, id, req), "Comment added"));
    }

    @PreAuthorize("hasAuthority('HELPDESK_READ')")
    @GetMapping("/tickets/{id}/comments")
    public ResponseEntity<ApiResponse<List<TicketComment>>> comments(@PathVariable Long id) {
        return ResponseEntity.ok(ApiResponse.ok(service.comments(id), "Comments"));
    }

    @PreAuthorize("hasAuthority('HELPDESK_READ')")
    @GetMapping("/tickets")
    public ResponseEntity<ApiResponse<PageResponse<Ticket>>> tickets(
            @RequestParam(required = false) String status,
            @PageableDefault(size = 20) Pageable pageable) {
        return ResponseEntity.ok(ApiResponse.ok(
                PageResponse.from(service.tickets(status, pageable), t -> t), "Tickets"));
    }

    @PreAuthorize("hasAuthority('HELPDESK_WRITE')")
    @GetMapping("/tickets/mine")
    public ResponseEntity<ApiResponse<PageResponse<Ticket>>> myTickets(@AuthenticationPrincipal String email,
            @PageableDefault(size = 20) Pageable pageable) {
        return ResponseEntity.ok(ApiResponse.ok(
                PageResponse.from(service.myTickets(email, pageable), t -> t), "My tickets"));
    }

    // FAQ
    @PreAuthorize("hasAuthority('HELPDESK_WRITE')")
    @PostMapping("/faqs")
    public ResponseEntity<ApiResponse<Faq>> createFaq(@Valid @RequestBody FaqRequest req) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.created(service.createFaq(req), "FAQ created"));
    }

    @PreAuthorize("hasAuthority('HELPDESK_READ')")
    @GetMapping("/faqs")
    public ResponseEntity<ApiResponse<List<Faq>>> faqs(@RequestParam(required = false) String category) {
        return ResponseEntity.ok(ApiResponse.ok(service.faqs(category), "FAQs"));
    }
}
