CREATE
OR REPLACE FUNCTION guardar_unidad_curricular(
     _codigo VARCHAR(50),
     _nombre TEXT,
     _uc INTEGER,
     _id_nucleo BIGINT
) RETURNS BIGINT AS $$ DECLARE id_unidad BIGINT;

BEGIN -- Verificar si la unidad curricular ya existe
SELECT
     id INTO id_unidad
FROM
     unidad_curricular
WHERE
     codigo = _codigo
     AND id_nucleo = _id_nucleo;

-- Si no existe, insertarlo
IF NOT FOUND THEN
INSERT INTO
     unidad_curricular (codigo, nombre, uc, id_nucleo)
VALUES
     (_codigo, _nombre, _uc, _id_nucleo) RETURNING id INTO id_unidad;

END IF;

-- Devolver el id de la unidad curricular
RETURN id_unidad;

END $$ LANGUAGE plpgsql;