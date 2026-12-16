package com.deere.hrms.partners.entity;

import com.deere.hrms.common.exception.ResourceNotFoundException;

/** Whether a business partner is someone we work for or someone we buy from. */
public enum PartnerKind {
    CLIENT("CL", "clients"),
    VENDOR("VN", "vendors");

    private final String codePrefix;
    private final String path;

    PartnerKind(String codePrefix, String path) {
        this.codePrefix = codePrefix;
        this.path = path;
    }

    public String codePrefix() {
        return codePrefix;
    }

    /** "clients" or "vendors" as used in the URL. */
    public static PartnerKind fromPath(String path) {
        for (PartnerKind kind : values()) {
            if (kind.path.equalsIgnoreCase(path)) return kind;
        }
        throw new ResourceNotFoundException("Partner type", path);
    }
}
