package com.deere.hrms.helpdesk.repository;

import com.deere.hrms.helpdesk.entity.Ticket;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

public interface TicketRepository extends JpaRepository<Ticket, Long> {
    Page<Ticket> findByStatus(String status, Pageable pageable);
    Page<Ticket> findByRaisedByUserId(Long userId, Pageable pageable);
    long countByStatus(String status);
}
