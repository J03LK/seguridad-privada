package com.uisrael.seguridad_privada.infraestructura.repositorios;

import org.springframework.data.jpa.repository.JpaRepository;
import com.uisrael.seguridad_privada.infraestructura.persistencia.jpa.CertificacionGuardiaEntity;

public interface ICertificacionGuardiaRepositorio extends JpaRepository<CertificacionGuardiaEntity, Long> {
}
