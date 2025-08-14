-- Tabla de lapso
CREATE TABLE IF NOT EXISTS lapso (
     id SERIAL PRIMARY KEY,
     lapso_academico TEXT NOT NULL
);

-- Tabla de docente
CREATE TABLE IF NOT EXISTS docente (
     id SERIAL PRIMARY KEY,
     cedula TEXT NOT NULL,
     nombre TEXT NOT NULL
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
     id_docente BIGINT NOT NULL,
     fecha_carga DATE DEFAULT CURRENT_TIMESTAMP
);

-- Tabla de tiempo
CREATE TABLE IF NOT EXISTS tiempo (
     id SERIAL PRIMARY KEY,
     anio INTEGER NOT NULL,
     mes INTEGER NOT NULL,
     nombre_mes TEXT NOT NULL,
     trimestre INTEGER NOT NULL,
     semestre INTEGER NOT NULL,
     semana INTEGER NOT NULL,
     dia INTEGER NOT NULL,
     nombre_dia TEXT NOT NULL,
     fecha DATE UNIQUE DEFAULT CURRENT_TIMESTAMP
);

-- Tabla de data_temporal (tabla donde se suben los datos del csv)
CREATE TABLE IF NOT EXISTS data_temporal (
     id SERIAL PRIMARY KEY,
     lapso_academico TEXT NOT NULL,
     nombre_departamento TEXT NOT NULL,
     nombre_nucleo TEXT NOT NULL,
     codigo_unidad_curricular TEXT NOT NULL,
     nombre_unidad_curricular TEXT NOT NULL,
     uc INTEGER NOT NULL,
     nombre_modalidad TEXT NOT NULL,
     seccion INTEGER NOT NULL,
     cedula_docente TEXT NOT NULL,
     nombre_docente TEXT NOT NULL,
     cupos INTEGER NOT NULL,
     inscritos INTEGER NOT NULL,
     inscritos_permiso INTEGER NOT NULL,
     retirados INTEGER NOT NULL,
     retirados_permiso INTEGER NOT NULL,
     aprobados INTEGER NOT NULL,
     aprobados_permiso INTEGER NOT NULL,
     reprobados INTEGER NOT NULL,
     reprobados_permiso INTEGER NOT NULL,
     parcial1_cargado BOOLEAN NOT NULL,
     parcial2_cargado BOOLEAN NOT NULL,
     parcial3_cargado BOOLEAN NOT NULL,
     parcial4_cargado BOOLEAN NOT NULL
);

-- Tabla de bitacora 
CREATE TABLE IF NOT EXISTS bitacora (
     id SERIAL PRIMARY KEY,
     tabla_afectada TEXT NOT NULL,
     id_fila_afectada BIGINT NOT NULL,
     accion TEXT NOT NULL,
     usuario TEXT NOT NULL,
     fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE
     seccion
ADD
     CONSTRAINT seccion_id_lapso_fk FOREIGN KEY (id_lapso) REFERENCES lapso (id),
ADD
     CONSTRAINT seccion_id_unidad_curricular_fk FOREIGN KEY (id_unidad_curricular) REFERENCES unidad_curricular (id),
ADD
     CONSTRAINT seccion_id_modalidad_fk FOREIGN KEY (id_modalidad) REFERENCES modalidad (id),
ADD
     CONSTRAINT seccion_id_docente_fk FOREIGN KEY (id_docente) REFERENCES docente (id),
ADD
     CONSTRAINT seccion_fecha_carga_fk FOREIGN KEY (fecha_carga) REFERENCES tiempo (fecha);

ALTER TABLE
     unidad_curricular
ADD
     CONSTRAINT unidad_curricular_id_nucleo_fk FOREIGN KEY (id_nucleo) REFERENCES nucleo (id);

ALTER TABLE
     nucleo
ADD
     CONSTRAINT nucleo_id_departamento_fk FOREIGN KEY (id_departamento) REFERENCES departamento (id);