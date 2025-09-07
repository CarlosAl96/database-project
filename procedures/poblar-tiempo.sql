CREATE
OR REPLACE PROCEDURE poblar_tiempo(fecha_desde DATE, fecha_hasta DATE) LANGUAGE plpgsql AS $$ DECLARE fecha_actual DATE;

BEGIN -- Bucle para recorrer el rango de fechas
fecha_actual := fecha_desde;

WHILE fecha_actual <= fecha_hasta LOOP -- Insertar los valores calculados para cada día
INSERT INTO
    tiempo (
        anio,
        mes,
        nombre_mes,
        trimestre,
        semestre,
        semana,
        dia,
        nombre_dia,
        fecha
    )
VALUES
    (
        EXTRACT(
            YEAR
            FROM
                fecha_actual
        ),
        EXTRACT(
            MONTH
            FROM
                fecha_actual
        ),
        TO_CHAR(fecha_actual, 'TMMonth'),
        CASE
            WHEN EXTRACT(
                MONTH
                FROM
                    fecha_actual
            ) IN (1, 2, 3) THEN 1
            WHEN EXTRACT(
                MONTH
                FROM
                    fecha_actual
            ) IN (4, 5, 6) THEN 2
            WHEN EXTRACT(
                MONTH
                FROM
                    fecha_actual
            ) IN (7, 8, 9) THEN 3
            ELSE 4
        END,
        CASE
            WHEN EXTRACT(
                MONTH
                FROM
                    fecha_actual
            ) IN (1, 2, 3, 4, 5, 6) THEN 1
            ELSE 2
        END,
        EXTRACT(
            WEEK
            FROM
                fecha_actual
        ),
        EXTRACT(
            DAY
            FROM
                fecha_actual
        ),
        TO_CHAR(fecha_actual, 'TMDay'),
        fecha_actual
    );

-- Avanzar a la siguiente semana
fecha_actual := fecha_actual + INTERVAL '1 day';

END LOOP;

END;

$$;