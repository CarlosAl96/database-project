CREATE
OR REPLACE FUNCTION guardar_lapso(lapso_a TEXT) RETURNS BIGINT AS $$ DECLARE v_id_lapso BIGINT;

BEGIN -- Verificar si el lapso ya existe
SELECT
     id INTO v_id_lapso
FROM
     lapso
WHERE
     lapso_academico = lapso_a
LIMIT
     1;

-- Si no existe, insertarlo
IF v_id_lapso IS NULL THEN
INSERT INTO
     lapso (lapso_academico)
VALUES
     (lapso_a) RETURNING id INTO v_id_lapso;

END IF;

-- Retornar el id del lapso
RETURN v_id_lapso;

END;

$$ LANGUAGE plpgsql;