CREATE
OR REPLACE PROCEDURE procesar_temp_data() LANGUAGE plpgsql AS $$ DECLARE v_id_lapso BIGINT;

v_id_modalidad BIGINT;

v_id_unidad_curricular BIGINT;

v_id_departamento BIGINT;

v_id_nucleo BIGINT;

v_id_docente BIGINT;

-- Variables para cada fila de temp_data
rec RECORD;

BEGIN -- Iterar sobre cada fila de la tabla temp_data
FOR rec IN
SELECT
     *
FROM
     data_temporal LOOP 

-- Obtener o insertar en la tabla lapso y obtener el ID
v_id_lapso := guardar_lapso(rec.lapso_academico);

-- Obtener o insertar en la tabla modalidad y obtener el ID
v_id_modalidad := guardar_modalidad(rec.nombre_modalidad);

-- Obtener o insertar en la tabla departamento y obtener el ID
v_id_departamento := guardar_departamento(rec.nombre_departamento);

-- Obtener o insertar en la tabla nucleo y obtener el ID
v_id_nucleo := guardar_nucleo(rec.nombre_nucleo, v_id_departamento);

-- Obtener o insertar en la tabla unidad_curricular y obtener el ID
v_id_unidad_curricular := guardar_unidad_curricular(
     rec.codigo_unidad_curricular,
     rec.nombre_unidad_curricular,
     rec.uc,
     v_id_nucleo
);

-- Obtener o insertar en la tabla docente y obtener el ID
v_id_docente := guardar_docente(
     rec.cedula_docente,
     rec.nombre_docente
);

-- Verificar si la seccion ya existe en la base de datos
IF EXISTS (
     SELECT
          1
     FROM
          seccion
     WHERE
          id_lapso = v_id_lapso
          AND id_modalidad = v_id_modalidad
          AND id_unidad_curricular = v_id_unidad_curricular
          AND id_docente = v_id_docente
          AND num = rec.seccion
) THEN -- Si ya existe, hacer un UPDATE
UPDATE
     seccion
SET
     cupos = rec.cupos,
     inscritos = rec.inscritos,
     inscritos_permiso = rec.inscritos_permiso,
     aprobados = rec.aprobados,
     aprobados_permiso = rec.aprobados_permiso,
     reprobados = rec.reprobados,
     reprobados_permiso = rec.reprobados_permiso,
     retirados = rec.retirados,
     retirados_permiso = rec.retirados_permiso,
     parcial1_cargado = rec.parcial1_cargado,
     parcial2_cargado = rec.parcial2_cargado,
     parcial3_cargado = rec.parcial3_cargado,
     parcial4_cargado = rec.parcial4_cargado,
     fecha_carga = CURRENT_DATE
WHERE
     id_lapso = v_id_lapso
     AND id_modalidad = v_id_modalidad
     AND id_unidad_curricular = v_id_unidad_curricular
     AND id_docente = v_id_docente
     AND num = rec.seccion;

ELSE -- Si no existe, hacer un INSERT
INSERT INTO
     seccion (
          cupos,
          num,
          inscritos,
          inscritos_permiso,
          aprobados,
          aprobados_permiso,
          reprobados,
          reprobados_permiso,
          retirados,
          retirados_permiso,
          parcial1_cargado,
          parcial2_cargado,
          parcial3_cargado,
          parcial4_cargado,
          id_lapso,
          id_modalidad,
          id_unidad_curricular,
          id_docente
     )
VALUES
     (
          rec.cupos,
          rec.seccion,
          rec.inscritos,
          rec.inscritos_permiso,
          rec.aprobados,
          rec.aprobados_permiso,
          rec.reprobados,
          rec.reprobados_permiso,
          rec.retirados,
          rec.retirados_permiso,
          rec.parcial1_cargado,
          rec.parcial2_cargado,
          rec.parcial3_cargado,
          rec.parcial4_cargado,
          v_id_lapso,
          v_id_modalidad,
          v_id_unidad_curricular,
          v_id_docente
     );

END IF;

END LOOP;

-- Si todo fue exitoso, eliminar los datos de temp_data
DELETE FROM
     data_temporal;

-- Mensaje de éxito
RAISE NOTICE 'Datos procesados exitosamente.';

END;

$$;