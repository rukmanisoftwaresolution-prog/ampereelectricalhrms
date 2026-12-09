package com.deere.hrms.helpdesk.service;

import com.deere.hrms.common.exception.ResourceNotFoundException;
import com.deere.hrms.helpdesk.dto.HelpdeskDtos.*;
import com.deere.hrms.helpdesk.entity.Faq;
import com.deere.hrms.helpdesk.entity.Ticket;
import com.deere.hrms.helpdesk.entity.TicketComment;
import com.deere.hrms.helpdesk.repository.FaqRepository;
import com.deere.hrms.helpdesk.repository.TicketCommentRepository;
import com.deere.hrms.helpdesk.repository.TicketRepository;
import com.deere.hrms.security.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class HelpdeskService {

    private final TicketRepository ticketRepository;
    private final TicketCommentRepository commentRepository;
    private final FaqRepository faqRepository;
    private final UserRepository userRepository;

    @Transactional
    public Ticket createTicket(String email, TicketRequest req) {
        Long userId = userId(email);
        Ticket ticket = Ticket.builder()
                .ticketNo("TKT-" + System.currentTimeMillis())
                .raisedByUserId(userId).category(req.category()).subject(req.subject())
                .description(req.description())
                .priority(req.priority() == null ? "MEDIUM" : req.priority())
                .status("OPEN").build();
        return ticketRepository.save(ticket);
    }

    @Transactional
    public Ticket assign(Long id, Long assigneeUserId) {
        Ticket ticket = getTicket(id);
        ticket.setAssignedUserId(assigneeUserId);
        ticket.setStatus("IN_PROGRESS");
        return ticketRepository.save(ticket);
    }

    @Transactional
    public Ticket updateStatus(Long id, String status) {
        Ticket ticket = getTicket(id);
        ticket.setStatus(status);
        return ticketRepository.save(ticket);
    }

    @Transactional
    public TicketComment addComment(String email, Long ticketId, CommentRequest req) {
        getTicket(ticketId);
        return commentRepository.save(TicketComment.builder()
                .ticketId(ticketId).authorUserId(userId(email)).message(req.message()).build());
    }

    @Transactional(readOnly = true)
    public List<TicketComment> comments(Long ticketId) {
        return commentRepository.findByTicketIdOrderByCreatedAtAsc(ticketId);
    }

    @Transactional(readOnly = true)
    public Page<Ticket> tickets(String status, Pageable pageable) {
        return status == null ? ticketRepository.findAll(pageable)
                : ticketRepository.findByStatus(status, pageable);
    }

    @Transactional(readOnly = true)
    public Page<Ticket> myTickets(String email, Pageable pageable) {
        return ticketRepository.findByRaisedByUserId(userId(email), pageable);
    }

    // ---- FAQ ----
    @Transactional
    public Faq createFaq(FaqRequest req) {
        return faqRepository.save(Faq.builder()
                .category(req.category()).question(req.question()).answer(req.answer()).active(true).build());
    }

    @Transactional(readOnly = true)
    public List<Faq> faqs(String category) {
        return category == null ? faqRepository.findByActiveTrue()
                : faqRepository.findByCategoryAndActiveTrue(category);
    }

    private Ticket getTicket(Long id) {
        return ticketRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Ticket", id));
    }

    private Long userId(String email) {
        return userRepository.findByEmail(email).map(u -> u.getId()).orElse(null);
    }
}
