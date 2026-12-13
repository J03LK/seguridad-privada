package com.uisrael.seguridad_privada.infraestructura.persistencia.jpa;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.io.Serializable;
import java.time.Instant;
import lombok.Data;

@Data
@Entity
@Table(schema = "seguridad", name = "asignacion_turno")
public class AsignacionTurnoEntity implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private Long guardiaId;
    private Long turnoId;
    private Long reemplazaId;
    private String estado;
    private Instant creadoEn;
    private String creadoPor;
    private Instant cerradoEn;
    private String motivoCierre;
}
