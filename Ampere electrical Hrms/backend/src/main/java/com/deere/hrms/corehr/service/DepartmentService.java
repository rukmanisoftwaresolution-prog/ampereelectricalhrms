package com.deere.hrms.corehr.service;

import com.deere.hrms.common.exception.DuplicateResourceException;
import com.deere.hrms.common.exception.ResourceNotFoundException;
import com.deere.hrms.corehr.dto.DepartmentRequest;
import com.deere.hrms.corehr.dto.DepartmentResponse;
import com.deere.hrms.corehr.entity.Department;
import com.deere.hrms.corehr.repository.DepartmentRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class DepartmentService {

    private final DepartmentRepository departmentRepository;

    @Transactional
    public DepartmentResponse create(DepartmentRequest request) {
        if (departmentRepository.existsByOrgIdAndCode(request.orgId(), request.code())) {
            throw new DuplicateResourceException("Department code already exists: " + request.code());
        }
        Department department = Department.builder()
                .orgId(request.orgId())
                .code(request.code())
                .name(request.name())
                .parentDepartmentId(request.parentDepartmentId())
                .headEmployeeId(request.headEmployeeId())
                .active(true)
                .build();
        return toResponse(departmentRepository.save(department));
    }

    @Transactional
    public DepartmentResponse update(Long id, DepartmentRequest request) {
        Department department = getEntity(id);
        String code = request.code().trim();
        if (!department.getCode().equals(code)
                && departmentRepository.existsByOrgIdAndCode(department.getOrgId(), code)) {
            throw new DuplicateResourceException("Department code already exists: " + code);
        }
        department.setCode(code);
        department.setName(request.name());
        department.setParentDepartmentId(request.parentDepartmentId());
        department.setHeadEmployeeId(request.headEmployeeId());
        return toResponse(departmentRepository.save(department));
    }

    @Transactional(readOnly = true)
    public List<DepartmentResponse> listByOrg(Long orgId) {
        return departmentRepository.findByOrgId(orgId).stream().map(this::toResponse).toList();
    }

    @Transactional(readOnly = true)
    public DepartmentResponse get(Long id) {
        return toResponse(getEntity(id));
    }

    @Transactional
    public void deactivate(Long id) {
        Department department = getEntity(id);
        department.setActive(false);
        departmentRepository.save(department);
    }

    private Department getEntity(Long id) {
        return departmentRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Department", id));
    }

    private DepartmentResponse toResponse(Department d) {
        return new DepartmentResponse(d.getId(), d.getOrgId(), d.getCode(), d.getName(),
                d.getParentDepartmentId(), d.getHeadEmployeeId(), d.isActive());
    }
}
