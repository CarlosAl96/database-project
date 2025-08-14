CREATE
OR REPLACE FUNCTION guardar_docente(cedula_docente VARCHAR(50), nombre_docente TEXT) RETURNS BIGINT AS $$ DECLARE v_id_docente BIGINT;

BEGIN -- Verificar si el docente ya existe
SELECT
     id INTO v_id_docente
FROM
     docente
WHERE
     cedula = cedula_docente
LIMIT
     1;

-- Si no existe, insertarlo
IF v_id_docente IS NULL THEN
INSERT INTO
     docente (cedula, nombre)
VALUES
     (cedula_docente, nombre_docente) RETURNING id INTO v_id_docente;

END IF;

-- Retornar el id del docente
RETURN v_id_docente;

END;

$$ LANGUAGE plpgsql;