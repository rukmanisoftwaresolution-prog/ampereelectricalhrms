package com.deere.hrms.corehr.service;

import com.deere.hrms.common.exception.DuplicateResourceException;
import com.deere.hrms.common.exception.ResourceNotFoundException;
import com.deere.hrms.corehr.dto.DesignationRequest;
import com.deere.hrms.corehr.dto.DesignationResponse;
import com.deere.hrms.corehr.entity.Designation;
import com.deere.hrms.corehr.repository.DesignationRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class DesignationService {

    private final DesignationRepository designationRepository;

    @Transactional
    public DesignationResponse create(DesignationRequest request) {
        if (designationRepository.existsByOrgIdAndCode(request.orgId(), request.code())) {
            throw new DuplicateResourceException("Designation code already exists: " + request.code());
        }
        Designation designation = Designation.builder()
                .orgId(request.orgId())
                .code(request.code())
                .name(request.name())
                .gradeLevel(request.gradeLevel())
                .active(true)
                .build();
        return toResponse(designationRepository.save(designation));
    }

    @Transactional
    public DesignationResponse update(Long id, DesignationRequest request) {
        Designation designation = getEntity(id);
        String code = request.code().trim();
        if (!designation.getCode().equals(code)
                && designationRepository.existsByOrgIdAndCode(designation.getOrgId(), code)) {
            throw new DuplicateResourceException("Designation code already exists: " + code);
        }
        designation.setCode(code);
        designation.setName(request.name());
        designation.setGradeLevel(request.gradeLevel());
        return toResponse(designationRepository.save(designation));
    }

    @Transactional(readOnly = true)
    public List<DesignationResponse> listByOrg(Long orgId) {
        return designationRepository.findByOrgId(orgId).stream().map(this::toResponse).toList();
    }

    @Transactional(readOnly = true)
    public DesignationResponse get(Long id) {
        return toResponse(getEntity(id));
    }

    @Transactional
    public void deactivate(Long id) {
        Designation designation = getEntity(id);
        designation.setActive(false);
        designationRepository.save(designation);
    }

    private Designation getEntity(Long id) {
        return designationRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Designation", id));
    }

    private DesignationResponse toResponse(Designation d) {
        return new DesignationResponse(d.getId(), d.getOrgId(), d.getCode(), d.getName(),
                d.getGradeLevel(), d.isActive());
    }
}
