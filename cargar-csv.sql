--Copia el CSV en la tabla data_temporal para ser procesada luego a traves de un procedure, respetar el orden de las columnas en el csv, debe coincidir con el orden de las columnas de data_temporal
COPY data_temporal (
    lapso_academico,
    nombre_departamento,
    nombre_nucleo,
    codigo_unidad_curricular,
    nombre_unidad_curricular,
    uc,
    nombre_modalidad,
    seccion,
    cedula_docente,
    nombre_docente,
    cupos,
    inscritos,
    inscritos_permiso,
    retirados,
    retirados_permiso,
    aprobados,
    aprobados_permiso,
    reprobados,
    reprobados_permiso,
    parcial1_cargado,
    parcial2_cargado,
    parcial3_cargado,
    parcial4_cargado
)
FROM
    'C:\Users\DarkSoul\Desktop\data.csv' DELIMITER ';' CSV;

--El primer parámetro es la fecha desde y el segundo la fecha hasta, se debe respetar el formato de fecha aaaa-mm-dd
CALL poblar_tiempo('2023-01-01', '2026-12-31');

CALL procesar_temp_data();


\copy data_temporal (
    lapso_academico,
    nombre_departamento,
    nombre_nucleo,
    codigo_unidad_curricular,
    nombre_unidad_curricular,
    uc,
    nombre_modalidad,
    seccion,
    cedula_docente,
    nombre_docente,
    cupos,
    inscritos,
    inscritos_permiso,
    retirados,
    retirados_permiso,
    aprobados,
    aprobados_permiso,
    reprobados,
    reprobados_permiso,
    parcial1_cargado,
    parcial2_cargado,
    parcial3_cargado,
    parcial4_cargado
)
FROM
    '/tmp/data-rand.csv' DELIMITER ';' CSV;
