package com.uisrael.seguridad_privada.infraestructura.persistencia.jpa;

import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.io.Serializable;
import java.time.Instant;
import lombok.Data;

@Data
@Entity
@Table(schema = "seguridad", name = "asistencia_turno")
public class AsistenciaTurnoEntity implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    private Long asignacionId;
    private Instant ingreso;
    private Instant salida;
    private String registradoPor;
}
