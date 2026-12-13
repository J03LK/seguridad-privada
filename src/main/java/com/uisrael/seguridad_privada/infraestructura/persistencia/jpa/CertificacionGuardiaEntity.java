package com.uisrael.seguridad_privada.infraestructura.persistencia.jpa;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.io.Serializable;
import java.time.LocalDate;
import lombok.Data;

@Data
@Entity
@Table(schema = "seguridad", name = "certificacion_guardia")
public class CertificacionGuardiaEntity implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private Long guardiaId;
    private Long tipoCertificacionId;
    private String numero;
    private LocalDate vigenteDesde;
    private LocalDate vigenteHasta;
}
