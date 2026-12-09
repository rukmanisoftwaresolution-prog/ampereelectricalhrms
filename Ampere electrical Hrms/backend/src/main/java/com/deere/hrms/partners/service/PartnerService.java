package com.deere.hrms.partners.service;

import com.deere.hrms.common.exception.DuplicateResourceException;
import com.deere.hrms.common.exception.ResourceNotFoundException;
import com.deere.hrms.partners.dto.PartnerDtos.PartnerRequest;
import com.deere.hrms.partners.dto.PartnerDtos.PartnerResponse;
import com.deere.hrms.partners.entity.Partner;
import com.deere.hrms.partners.entity.PartnerKind;
import com.deere.hrms.partners.repository.PartnerRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.UUID;

/** Clients and vendors. Nothing is deleted: a partner that is no longer used is deactivated. */
@Service
@RequiredArgsConstructor
public class PartnerService {

    private final PartnerRepository repository;

    @Transactional
    public PartnerResponse create(PartnerKind kind, PartnerRequest req) {
        String name = req.name().trim();
        String gstin = upperOrNull(req.gstin());
        checkDuplicates(kind, name, gstin, null);

        Partner partner = Partner.builder().kind(kind)
                .code("T" + UUID.randomUUID().toString().replace("-", "").substring(0, 18)).name(name).build();
        apply(partner, req, gstin);
        partner = repository.save(partner);

        String candidate = String.format("%s-%04d", kind.codePrefix(), partner.getId());
        partner.setCode(repository.existsByCode(candidate) ? candidate + "-" + System.nanoTime() % 1000 : candidate);
        return toResponse(repository.save(partner));
    }

    @Transactional
    public PartnerResponse update(PartnerKind kind, Long id, PartnerRequest req) {
        Partner partner = get(kind, id);
        String name = req.name().trim();
        String gstin = upperOrNull(req.gstin());
        checkDuplicates(kind, name, gstin, id);
        partner.setName(name);
        apply(partner, req, gstin);
        return toResponse(repository.save(partner));
    }

    @Transactional
    public PartnerResponse setActive(PartnerKind kind, Long id, boolean active) {
        Partner partner = get(kind, id);
        partner.setActive(active);
        return toResponse(repository.save(partner));
    }

    @Transactional(readOnly = true)
    public List<PartnerResponse> list(PartnerKind kind, String search, boolean includeInactive) {
        return repository.search(kind, search == null ? "" : search.trim(), includeInactive).stream()
                .map(this::toResponse).toList();
    }

    @Transactional(readOnly = true)
    public long activeCount(PartnerKind kind) {
        return repository.countByKindAndActiveTrue(kind);
    }

    private void checkDuplicates(PartnerKind kind, String name, String gstin, Long id) {
        boolean nameTaken = id == null ? repository.existsByKindAndNameIgnoreCase(kind, name)
                : repository.existsByKindAndNameIgnoreCaseAndIdNot(kind, name, id);
        if (nameTaken) {
            throw new DuplicateResourceException("A " + kind.name().toLowerCase() + " named \"" + name + "\" already exists");
        }
        if (gstin != null) {
            boolean gstTaken = id == null ? repository.existsByKindAndGstinIgnoreCase(kind, gstin)
                    : repository.existsByKindAndGstinIgnoreCaseAndIdNot(kind, gstin, id);
            if (gstTaken) {
                throw new DuplicateResourceException("A " + kind.name().toLowerCase()
                        + " with GSTIN " + gstin + " already exists");
            }
        }
    }

    private void apply(Partner p, PartnerRequest req, String gstin) {
        p.setContactPerson(blankToNull(req.contactPerson()));
        p.setPhone(blankToNull(req.phone()));
        p.setEmail(blankToNull(req.email()));
        p.setAddressLine(blankToNull(req.addressLine()));
        p.setCity(blankToNull(req.city()));
        p.setState(blankToNull(req.state()));
        p.setPincode(blankToNull(req.pincode()));
        p.setGstin(gstin);
        p.setPan(upperOrNull(req.pan()));
        p.setOurVendorCode(blankToNull(req.ourVendorCode()));
        p.setCategory(blankToNull(req.category()));
        p.setBankName(blankToNull(req.bankName()));
        p.setBankAccountNo(blankToNull(req.bankAccountNo()));
        p.setIfscCode(upperOrNull(req.ifscCode()));
        p.setNotes(blankToNull(req.notes()));
    }

    /** Looking up by kind as well as id means a vendor id can never be opened through the clients URL. */
    private Partner get(PartnerKind kind, Long id) {
        return repository.findById(id).filter(p -> p.getKind() == kind)
                .orElseThrow(() -> new ResourceNotFoundException(kind.name().toLowerCase(), id));
    }

    private PartnerResponse toResponse(Partner p) {
        return new PartnerResponse(p.getId(), p.getKind().name(), p.getCode(), p.getName(), p.getContactPerson(),
                p.getPhone(), p.getEmail(), p.getAddressLine(), p.getCity(), p.getState(), p.getPincode(),
                p.getGstin(), p.getPan(), p.getOurVendorCode(), p.getCategory(), p.getBankName(),
                p.getBankAccountNo(), p.getIfscCode(), p.getNotes(), p.isActive());
    }

    private static String blankToNull(String value) {
        return value == null || value.isBlank() ? null : value.trim();
    }

    private static String upperOrNull(String value) {
        String v = blankToNull(value);
        return v == null ? null : v.toUpperCase();
    }
}
