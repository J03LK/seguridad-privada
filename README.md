# Seguridad privada

Sistema web de gestión y planificación de asignaciones de guardias y turnos para una empresa de seguridad privada.
Proyecto de Desarrollo de Software (Universidad Israel). Spring Boot · Spring Data JPA · PostgreSQL · Lombok.

## Estructura (arquitectura limpia)

```
com.uisrael.seguridad_privada
├── aplicacion
│   ├── casouso
│   │   ├── entradas
│   │   ├── impl
│   │   └── salidas
│   └── exepciones
├── dominio
│   └── entidades
├── infraestructura
│   ├── configuracion
│   ├── mapeadores
│   ├── persistencia
│   │   ├── adaptadores
│   │   └── jpa             Entidades JPA (diez entidades del caso de estudio)
│   └── repositorios        Interfaces JpaRepository (una por entidad)
└── presentacion
    ├── controladores
    ├── dto
    └── mapeadores
```

Por ahora están hechas las entidades JPA con Lombok y sus repositorios. El resto de paquetes se completará en las siguientes clases.

## Entidades

`ClienteEntity`, `ContratoServicioEntity`, `PuestoVigilanciaEntity`, `TipoCertificacionEntity`, `GuardiaEntity`,
`CertificacionGuardiaEntity`, `IndisponibilidadGuardiaEntity`, `TurnoEntity`, `AsignacionTurnoEntity` y `AsistenciaTurnoEntity`.

## Base de datos

Base `vigilancia`, esquema `seguridad`. El script de referencia está en [`db/schema.sql`](db/schema.sql).
La conexión está en `application.properties`.
