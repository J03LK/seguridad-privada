package com.uisrael.seguridad_privada.infraestructura.repositorios;

import org.springframework.data.jpa.repository.JpaRepository;
import com.uisrael.seguridad_privada.infraestructura.persistencia.jpa.ContratoServicioEntity;

public interface IContratoServicioRepositorio extends JpaRepository<ContratoServicioEntity, Long> {
}
