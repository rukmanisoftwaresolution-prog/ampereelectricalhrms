package com.deere.hrms.reports.service;

import com.deere.hrms.common.exception.BusinessException;
import com.deere.hrms.reports.entity.InvoiceSequence;
import com.deere.hrms.reports.repository.InvoiceSequenceRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

/**
 * Running invoice numbers per prefix (e.g. AE/MEIL/26-27 -> 1, 2, 3...). The next number is only suggested
 * while the invoice is being prepared; it is used up when the invoice is printed ({@link #markUsed}).
 */
@Service
@RequiredArgsConstructor
public class InvoiceNumberService {

    private final InvoiceSequenceRepository repository;

    @Transactional(readOnly = true)
    public int nextNumber(String prefix) {
        return repository.findById(clean(prefix)).map(s -> s.getLastNumber() + 1).orElse(1);
    }

    /** Records that this number is taken, so later invoices continue after it. Never moves the counter back. */
    @Transactional
    public int markUsed(String prefix, int number) {
        String key = clean(prefix);
        if (number < 1) throw new BusinessException("Invoice number must be 1 or more", HttpStatus.BAD_REQUEST);
        InvoiceSequence seq = repository.findWithLockByPrefix(key)
                .orElseGet(() -> repository.save(InvoiceSequence.builder().prefix(key).lastNumber(0).build()));
        if (number > seq.getLastNumber()) {
            seq.setLastNumber(number);
        }
        return seq.getLastNumber() + 1;
    }

    private String clean(String prefix) {
        String p = prefix == null ? "" : prefix.trim();
        if (p.isEmpty() || p.length() > 100) {
            throw new BusinessException("Invalid invoice number prefix", HttpStatus.BAD_REQUEST);
        }
        return p;
    }
}
