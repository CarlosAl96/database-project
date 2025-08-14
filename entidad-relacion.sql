-- Tabla de lapso
CREATE TABLE IF NOT EXISTS lapso (
     id SERIAL PRIMARY KEY,
     lapso_academico TEXT NOT NULL
);

-- Tabla de docente
CREATE TABLE IF NOT EXISTS docente (
     id SERIAL PRIMARY KEY,
     cedula TEXT NOT NULL,
     nombre TEXT NOT NULL,
     id_departamento BIGINT NOT NULL
);

-- Tabla de unidad curricular
CREATE TABLE IF NOT EXISTS unidad_curricular (
     id SERIAL PRIMARY KEY,
     codigo TEXT NOT NULL,
     nombre TEXT NOT NULL,
     uc INTEGER NOT NULL,
     id_nucleo BIGINT NOT NULL
);

-- Tabla de departamento
CREATE TABLE IF NOT EXISTS departamento (
     id SERIAL PRIMARY KEY,
     nombre TEXT NOT NULL
);

-- Tabla de nucleo
CREATE TABLE IF NOT EXISTS nucleo (
     id SERIAL PRIMARY KEY,
     nombre TEXT NOT NULL,
     id_departamento BIGINT NOT NULL
);

-- Tabla de modalidad
CREATE TABLE IF NOT EXISTS modalidad (
     id SERIAL PRIMARY KEY,
     nombre TEXT NOT NULL
);

-- Tabla de seccion (tabla de hechos)
CREATE TABLE IF NOT EXISTS seccion (
     id SERIAL PRIMARY KEY,
     fecha_carga DATE NOT NULL,
     cupos INTEGER NOT NULL,
     num INTEGER NOT NULL,
     inscritos INTEGER NOT NULL,
     inscritos_permiso INTEGER NOT NULL,
     aprobados INTEGER NOT NULL,
     aprobados_permiso INTEGER NOT NULL,
     reprobados INTEGER NOT NULL,
     reprobados_permiso INTEGER NOT NULL,
     retirados INTEGER NOT NULL,
     retirados_permiso INTEGER NOT NULL,
     parcial1_cargado BOOLEAN NOT NULL,
     parcial2_cargado BOOLEAN NOT NULL,
     parcial3_cargado BOOLEAN NOT NULL,
     parcial4_cargado BOOLEAN NOT NULL,
     id_lapso BIGINT NOT NULL,
     id_modalidad BIGINT NOT NULL,
     id_unidad_curricular BIGINT NOT NULL,
     id_docente BIGINT NOT NULL
);

-- Claves foráneas
ALTER TABLE
     seccion
ADD
     CONSTRAINT seccion_id_lapso_fk FOREIGN KEY (id_lapso) REFERENCES lapso (id),
ADD
     CONSTRAINT seccion_id_unidad_curricular_fk FOREIGN KEY (id_unidad_curricular) REFERENCES unidad_curricular (id),
ADD
     CONSTRAINT seccion_id_modalidad_fk FOREIGN KEY (id_modalidad) REFERENCES modalidad (id),
ADD
     CONSTRAINT seccion_id_docente_fk FOREIGN KEY (id_docente) REFERENCES docente (id);

ALTER TABLE
     unidad_curricular
ADD
     CONSTRAINT unidad_curricular_id_nucleo_fk FOREIGN KEY (id_nucleo) REFERENCES nucleo (id);

ALTER TABLE
     nucleo
ADD
     CONSTRAINT nucleo_id_departamento_fk FOREIGN KEY (id_departamento) REFERENCES departamento (id);

ALTER TABLE
     docente
ADD
     CONSTRAINT docente_id_departamento_fk FOREIGN KEY (id_departamento) REFERENCES departamento (id);