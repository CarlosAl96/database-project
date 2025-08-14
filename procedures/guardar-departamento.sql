CREATE
OR REPLACE FUNCTION guardar_departamento(_nombre TEXT) RETURNS BIGINT AS $$ DECLARE id_departamento BIGINT;

BEGIN -- Verificar si el departamento ya existe
SELECT
     id INTO id_departamento
FROM
     departamento
WHERE
     nombre = _nombre;

-- Si no existe, insertarlo
IF NOT FOUND THEN
INSERT INTO
     departamento (nombre)
VALUES
     (_nombre) RETURNING id INTO id_departamento;

END IF;

-- Devolver el id del departamento
RETURN id_departamento;

END $$ LANGUAGE plpgsql;