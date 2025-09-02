CREATE
OR REPLACE FUNCTION guardar_unidad_curricular(
     _codigo TEXT,
     _nombre TEXT,
     _uc INTEGER,
     _nucleo TEXT,
     _departamento TEXT
) RETURNS BIGINT AS $ $ DECLARE id_unidad BIGINT;

BEGIN -- Verificar si la unidad curricular ya existe
SELECT
     id INTO id_unidad
FROM
     unidad_curricular
WHERE
     codigo = _codigo
     AND nucleo = _nucleo
     AND departamento = _departamento;

-- Si no existe, insertarlo
IF NOT FOUND THEN
INSERT INTO
     unidad_curricular (codigo, nombre, uc, nucleo, departamento)
VALUES
     (_codigo, _nombre, _uc, _nucleo, _departamento) RETURNING id INTO id_unidad;

END IF;

-- Devolver el id de la unidad curricular
RETURN id_unidad;

END $$ LANGUAGE plpgsql;