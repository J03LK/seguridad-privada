package com.uisrael.seguridad_privada.infraestructura.persistencia.jpa;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.io.Serializable;
import lombok.Data;

@Data
@Entity
@Table(schema = "seguridad", name = "puesto_vigilancia")
public class PuestoVigilanciaEntity implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private Long contratoId;
    private Long tipoCertificacionId;
    private String codigo;
    private String nombre;
    private String ubicacion;
    private int guardiasRequeridos;
}
