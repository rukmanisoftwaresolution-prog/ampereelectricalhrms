package com.deere.hrms.reports.service;

import org.junit.jupiter.api.Test;

import java.math.BigDecimal;

import static org.assertj.core.api.Assertions.assertThat;

class InvoiceRegisterWriterTest {

    @Test
    void groupsDigitsTheIndianWay() {
        assertThat(InvoiceRegisterWriter.inr(new BigDecimal("0"))).isEqualTo("0.00");
        assertThat(InvoiceRegisterWriter.inr(new BigDecimal("999.5"))).isEqualTo("999.50");
        assertThat(InvoiceRegisterWriter.inr(new BigDecimal("1000"))).isEqualTo("1,000.00");
        assertThat(InvoiceRegisterWriter.inr(new BigDecimal("100000"))).isEqualTo("1,00,000.00");
        assertThat(InvoiceRegisterWriter.inr(new BigDecimal("13999944"))).isEqualTo("1,39,99,944.00");
        assertThat(InvoiceRegisterWriter.inr(new BigDecimal("16519933.92"))).isEqualTo("1,65,19,933.92");
        assertThat(InvoiceRegisterWriter.inr(new BigDecimal("123456789.5"))).isEqualTo("12,34,56,789.50");
    }
}
