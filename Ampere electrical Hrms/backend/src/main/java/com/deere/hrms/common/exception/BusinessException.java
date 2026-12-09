package com.deere.hrms.common.exception;

import org.springframework.http.HttpStatus;

/**
 * Base class for all business/domain exceptions carrying an HTTP status.
 */
public class BusinessException extends RuntimeException {

    private final HttpStatus status;

    public BusinessException(String message, HttpStatus status) {
        super(message);
        this.status = status;
    }

    public HttpStatus getStatus() {
        return status;
    }
}
