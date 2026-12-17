package com.storagemanager.storage_management.dto;

import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDate;

/**
 * Una autoliquidación rectificativa del 303 presentada fuera de la aplicación (en
 * la Sede, a mano). Los dos campos son opcionales: sin fecha, hoy; sin importe, el
 * resultado que la aplicación calcula hoy para el trimestre.
 */
@Data
public class RectificationRequest {
    private LocalDate date;
    private BigDecimal amount;
}
