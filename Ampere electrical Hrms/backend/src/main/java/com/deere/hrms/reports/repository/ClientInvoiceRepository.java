package com.deere.hrms.reports.repository;

import com.deere.hrms.reports.entity.ClientInvoice;
import org.springframework.data.jpa.repository.JpaRepository;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

public interface ClientInvoiceRepository extends JpaRepository<ClientInvoice, Long> {

    Optional<ClientInvoice> findByInvoiceNo(String invoiceNo);

    boolean existsByEwayBillNoAndIdNot(String ewayBillNo, Long id);

    List<ClientInvoice> findByInvoiceDateBetweenOrderByInvoiceDateAscIdAsc(LocalDate from, LocalDate to);
}
