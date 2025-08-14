CREATE OR REPLACE FUNCTION guardar_bitacora()
RETURNS TRIGGER AS $$
DECLARE
    operacion TEXT;
    id_fila BIGINT;
BEGIN
    -- Determinar la operación (INSERT, UPDATE, DELETE)
    IF TG_OP = 'INSERT' THEN
        operacion := 'INSERT';
        id_fila := NEW.id;  -- Extraer el id de la nueva fila insertada (BIGINT)
    ELSIF TG_OP = 'UPDATE' THEN
        operacion := 'UPDATE';
        id_fila := NEW.id;  -- Extraer el id de la fila actualizada (BIGINT)
    ELSIF TG_OP = 'DELETE' THEN
        operacion := 'DELETE';
        id_fila := OLD.id;  -- Extraer el id de la fila eliminada (BIGINT)
    END IF;

    -- Insertar el registro en la tabla de bitácora
    INSERT INTO bitacora(tabla_afectada, id_fila_afectada, usuario, fecha, accion)
    VALUES (TG_TABLE_NAME, id_fila, CURRENT_USER, CURRENT_TIMESTAMP, operacion);

    RETURN NULL;  -- Los triggers AFTER no deben devolver nada.
END;
$$ LANGUAGE plpgsql;
