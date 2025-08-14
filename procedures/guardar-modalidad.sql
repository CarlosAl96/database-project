CREATE
OR REPLACE FUNCTION guardar_modalidad(nombre_modalidad TEXT) RETURNS BIGINT AS $$ DECLARE v_id_modalidad BIGINT;

BEGIN -- Verificar si la modalidad ya existe
SELECT
     id INTO v_id_modalidad
FROM
     modalidad
WHERE
     nombre = nombre_modalidad
LIMIT
     1;

-- Si no existe, insertarla
IF v_id_modalidad IS NULL THEN
INSERT INTO
     modalidad (nombre)
VALUES
     (nombre_modalidad) RETURNING id INTO v_id_modalidad;

END IF;

-- Retornar el id de la modalidad
RETURN v_id_modalidad;

END;

$$ LANGUAGE plpgsql;