package com.uisrael.seguridad_privada.infraestructura.repositorios;

import org.springframework.data.jpa.repository.JpaRepository;
import com.uisrael.seguridad_privada.infraestructura.persistencia.jpa.AsignacionTurnoEntity;

public interface IAsignacionTurnoRepositorio extends JpaRepository<AsignacionTurnoEntity, Long> {
}
