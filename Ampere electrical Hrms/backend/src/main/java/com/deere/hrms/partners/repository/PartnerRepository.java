package com.deere.hrms.partners.repository;

import com.deere.hrms.partners.entity.Partner;
import com.deere.hrms.partners.entity.PartnerKind;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface PartnerRepository extends JpaRepository<Partner, Long> {

    boolean existsByKindAndNameIgnoreCase(PartnerKind kind, String name);

    boolean existsByKindAndNameIgnoreCaseAndIdNot(PartnerKind kind, String name, Long id);

    boolean existsByKindAndGstinIgnoreCase(PartnerKind kind, String gstin);

    boolean existsByKindAndGstinIgnoreCaseAndIdNot(PartnerKind kind, String gstin, Long id);

    boolean existsByCode(String code);

    @Query("""
            SELECT p FROM Partner p
            WHERE p.kind = :kind
              AND (:search = '' OR LOWER(p.name) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(p.code) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(COALESCE(p.contactPerson, '')) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(COALESCE(p.gstin, '')) LIKE LOWER(CONCAT('%', :search, '%')))
              AND (:includeInactive = TRUE OR p.active = TRUE)
            ORDER BY p.active DESC, p.name ASC
            """)
    List<Partner> search(@Param("kind") PartnerKind kind, @Param("search") String search,
                         @Param("includeInactive") boolean includeInactive);

    long countByKindAndActiveTrue(PartnerKind kind);
}
