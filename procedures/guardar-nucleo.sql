CREATE
OR REPLACE FUNCTION guardar_nucleo(
     _nombre TEXT,
     _id_departamento BIGINT
) RETURNS BIGINT AS $$ DECLARE id_nucleo BIGINT;

BEGIN -- Verificar si el nucleo ya existe
SELECT
     id INTO id_nucleo
FROM
     nucleo
WHERE
     nombre = _nombre
     AND id_departamento = _id_departamento;

-- Si no existe, insertarlo
IF NOT FOUND THEN
INSERT INTO
     nucleo (nombre, id_departamento)
VALUES
     (_nombre, _id_departamento) RETURNING id INTO id_nucleo;

END IF;

-- Devolver el id del nucleo
RETURN id_nucleo;

END $$ LANGUAGE plpgsql;