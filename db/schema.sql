-- Esquema propuesto en el informe (PostgreSQL). Base de datos: vigilancia.
CREATE SCHEMA IF NOT EXISTS seguridad;
SET search_path TO seguridad;

CREATE TABLE cliente (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    identificacion varchar(20) NOT NULL UNIQUE,
    razon_social varchar(150) NOT NULL,
    activo boolean NOT NULL DEFAULT true
);

CREATE TABLE contrato_servicio (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    cliente_id bigint NOT NULL REFERENCES cliente(id),
    codigo varchar(30) NOT NULL UNIQUE,
    vigente_desde date NOT NULL,
    vigente_hasta date NOT NULL,
    activo boolean NOT NULL DEFAULT true,
    CHECK (vigente_hasta >= vigente_desde)
);

CREATE TABLE tipo_certificacion (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    codigo varchar(30) NOT NULL UNIQUE,
    nombre varchar(100) NOT NULL
);

CREATE TABLE puesto_vigilancia (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    contrato_id bigint NOT NULL REFERENCES contrato_servicio(id),
    tipo_certificacion_id bigint REFERENCES tipo_certificacion(id),
    codigo varchar(30) NOT NULL,
    nombre varchar(100) NOT NULL,
    ubicacion varchar(180) NOT NULL,
    guardias_requeridos smallint NOT NULL CHECK (guardias_requeridos > 0),
    UNIQUE (contrato_id, codigo)
);

CREATE TABLE guardia (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    identificacion varchar(20) NOT NULL UNIQUE,
    nombres varchar(100) NOT NULL,
    activo boolean NOT NULL DEFAULT true
);

CREATE TABLE certificacion_guardia (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    guardia_id bigint NOT NULL REFERENCES guardia(id),
    tipo_certificacion_id bigint NOT NULL REFERENCES tipo_certificacion(id),
    numero varchar(50) NOT NULL,
    vigente_desde date NOT NULL,
    vigente_hasta date NOT NULL,
    CHECK (vigente_hasta >= vigente_desde)
);

CREATE TABLE indisponibilidad_guardia (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    guardia_id bigint NOT NULL REFERENCES guardia(id),
    inicio timestamptz NOT NULL,
    fin timestamptz NOT NULL,
    motivo varchar(20) NOT NULL CHECK (motivo IN ('VACACIONES', 'PERMISO', 'AUSENCIA')),
    CHECK (fin > inicio)
);

CREATE TABLE turno (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    puesto_id bigint NOT NULL REFERENCES puesto_vigilancia(id),
    inicio timestamptz NOT NULL,
    fin timestamptz NOT NULL,
    estado varchar(15) NOT NULL CHECK (estado IN ('PROGRAMADO', 'CANCELADO')),
    CHECK (fin > inicio)
);
CREATE UNIQUE INDEX uq_turno_puesto_intervalo ON turno (puesto_id, inicio, fin) WHERE estado = 'PROGRAMADO';

CREATE TABLE asignacion_turno (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    guardia_id bigint NOT NULL REFERENCES guardia(id),
    turno_id bigint NOT NULL REFERENCES turno(id),
    reemplaza_id bigint UNIQUE REFERENCES asignacion_turno(id),
    estado varchar(15) NOT NULL
        CHECK (estado IN ('PROGRAMADA', 'EN_CURSO', 'FINALIZADA', 'CANCELADA', 'SUSTITUIDA')),
    creado_en timestamptz NOT NULL DEFAULT now(),
    creado_por varchar(80) NOT NULL,
    cerrado_en timestamptz,
    motivo_cierre varchar(180)
);
-- Impide duplicar guardia y turno en estados vigentes.
CREATE UNIQUE INDEX uq_asignacion_vigente ON asignacion_turno (guardia_id, turno_id)
    WHERE estado IN ('PROGRAMADA', 'EN_CURSO', 'FINALIZADA');

CREATE TABLE asistencia_turno (
    asignacion_id bigint PRIMARY KEY REFERENCES asignacion_turno(id),
    ingreso timestamptz NOT NULL,
    salida timestamptz,
    registrado_por varchar(80) NOT NULL,
    CHECK (salida IS NULL OR salida > ingreso)
);
