package com.uisrael.seguridad_privada.infraestructura.repositorios;

import org.springframework.data.jpa.repository.JpaRepository;
import com.uisrael.seguridad_privada.infraestructura.persistencia.jpa.TipoCertificacionEntity;

public interface ITipoCertificacionRepositorio extends JpaRepository<TipoCertificacionEntity, Long> {
}
