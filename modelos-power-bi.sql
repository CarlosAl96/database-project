-- =====================================================
-- MODELOS DE DATOS ESTRELLA PARA POWER BI - VERSIÓN OPTIMIZADA
-- Data Warehouse - Rendimiento Académico Universitario
-- =====================================================
-- 3 MODELOS ESPECIALIZADOS QUE CUBREN TODOS LOS INDICADORES
-- =====================================================

-- =====================================================
-- MODELO 1: RENDIMIENTO ACADÉMICO COMPLETO
-- Cubre 16 de 18 indicadores: Todas las métricas de estudiantes + parciales
-- =====================================================

-- Fact Table: Rendimiento Académico Completo
CREATE OR REPLACE VIEW fact_rendimiento_completo AS
SELECT 
    s.id as fact_key,
    -- Foreign Keys para dimensiones
    s.id_lapso,
    s.id_modalidad,
    s.id_unidad_curricular,
    s.id_docente,
    s.fecha_carga as id_fecha,
    -- Jerarquía organizacional (desnormalizada para performance)
    uc.id_nucleo,
    n.id_departamento,
    -- Métricas base de estudiantes
    s.cupos,
    s.num as numero_seccion,
    s.inscritos,
    s.inscritos_permiso,
    s.aprobados,
    s.aprobados_permiso,
    s.reprobados,
    s.reprobados_permiso,
    s.retirados,
    s.retirados_permiso,
    -- Métricas de parciales (convertidas a INTEGER para suma)
    s.parcial1_cargado::INTEGER as parcial1_subido,
    s.parcial2_cargado::INTEGER as parcial2_subido,
    s.parcial3_cargado::INTEGER as parcial3_subido,
    s.parcial4_cargado::INTEGER as parcial4_subido,
    -- Contador de sección (para denominadores de tasas)
    1 as contador_seccion,
    -- Métricas calculadas para facilitar DAX en Power BI
    (s.inscritos - s.inscritos_permiso) as inscritos_sin_permiso,
    (s.aprobados - s.aprobados_permiso) as aprobados_sin_permiso,
    (s.reprobados - s.reprobados_permiso) as reprobados_sin_permiso,
    (s.retirados - s.retirados_permiso) as retirados_sin_permiso,
    -- Pre-cálculo de factores para tasas (opcional)
    CASE WHEN s.cupos > 0 THEN s.inscritos::NUMERIC / s.cupos ELSE 0 END as factor_ocupacion,
    CASE WHEN s.inscritos > 0 THEN s.aprobados::NUMERIC / s.inscritos ELSE 0 END as factor_aprobacion,
    CASE WHEN s.inscritos > 0 THEN s.reprobados::NUMERIC / s.inscritos ELSE 0 END as factor_reprobacion,
    CASE WHEN s.inscritos > 0 THEN s.retirados::NUMERIC / s.inscritos ELSE 0 END as factor_retiro
FROM 
    seccion s
    INNER JOIN unidad_curricular uc ON s.id_unidad_curricular = uc.id
    INNER JOIN nucleo n ON uc.id_nucleo = n.id;

-- Dimensión: Período Académico
CREATE OR REPLACE VIEW dim_periodo AS
SELECT 
    l.id as periodo_key,
    l.lapso_academico as codigo_lapso,
    -- Atributos derivados del lapso
    CASE 
        WHEN l.lapso_academico ~ '^\d{4}-\d+$' THEN 
            SUBSTRING(l.lapso_academico FROM '^\d{4}')::INTEGER
        ELSE EXTRACT(YEAR FROM CURRENT_DATE)::INTEGER
    END as anio_academico,
    CASE 
        WHEN l.lapso_academico ~ '^\d{4}-(\d+)$' THEN 
            SUBSTRING(l.lapso_academico FROM '-(\d+)$')::INTEGER
        ELSE 1 
    END as numero_periodo,
    -- Descripciones amigables
    CASE 
        WHEN l.lapso_academico ~ '-1$' THEN 'Primer Semestre'
        WHEN l.lapso_academico ~ '-2$' THEN 'Segundo Semestre'
        WHEN l.lapso_academico ~ '-3$' THEN 'Período Intensivo'
        ELSE 'Período Regular'
    END as tipo_periodo,
    -- Orden para sorting
    l.lapso_academico as periodo_orden
FROM 
    lapso l;

-- Dimensión: Unidad Curricular (con jerarquía completa)
CREATE OR REPLACE VIEW dim_materia AS
SELECT 
    uc.id as materia_key,
    uc.codigo as codigo_materia,
    uc.nombre as nombre_materia,
    uc.uc as creditos,
    -- Jerarquía organizacional
    n.id as nucleo_key,
    n.nombre as nombre_nucleo,
    d.id as departamento_key,
    d.nombre as nombre_departamento,
    -- Categorización
    CASE 
        WHEN uc.uc <= 2 THEN '1. Baja (1-2 UC)'
        WHEN uc.uc <= 3 THEN '2. Media (3 UC)'
        WHEN uc.uc <= 4 THEN '3. Alta (4 UC)'
        ELSE '4. Muy Alta (5+ UC)'
    END as categoria_creditos,
    -- Path jerárquico para drill-down
    d.nombre || ' > ' || n.nombre || ' > ' || uc.nombre as jerarquia_completa
FROM 
    unidad_curricular uc
    INNER JOIN nucleo n ON uc.id_nucleo = n.id
    INNER JOIN departamento d ON n.id_departamento = d.id;

-- Dimensión: Docente
CREATE OR REPLACE VIEW dim_profesor AS
SELECT 
    d.id as profesor_key,
    d.cedula as cedula_profesor,
    d.nombre as nombre_completo,
    -- Parsing del nombre (asumiendo formato: Nombre Apellido)
    SPLIT_PART(d.nombre, ' ', 1) as primer_nombre,
    CASE 
        WHEN ARRAY_LENGTH(STRING_TO_ARRAY(d.nombre, ' '), 1) >= 2 
        THEN SUBSTRING(d.nombre FROM POSITION(' ' IN d.nombre) + 1)
        ELSE '' 
    END as apellidos,
    -- Identificador anónimo para reportes públicos
    'DOC-' || LPAD(d.id::TEXT, 5, '0') as codigo_profesor
FROM 
    docente d;

-- Dimensión: Modalidad
CREATE OR REPLACE VIEW dim_modalidad_estudio AS
SELECT 
    m.id as modalidad_key,
    m.nombre as modalidad,
    -- Clasificación de modalidades
    CASE 
        WHEN UPPER(m.nombre) LIKE '%PRESENCIAL%' THEN 'Presencial'
        WHEN UPPER(m.nombre) LIKE '%DISTANCIA%' OR UPPER(m.nombre) LIKE '%VIRTUAL%' THEN 'A Distancia'
        WHEN UPPER(m.nombre) LIKE '%SEMI%' OR UPPER(m.nombre) LIKE '%MIX%' THEN 'Semipresencial'
        ELSE 'Otra'
    END as tipo_modalidad,
    -- Orden de preferencia
    CASE 
        WHEN UPPER(m.nombre) LIKE '%PRESENCIAL%' THEN 1
        WHEN UPPER(m.nombre) LIKE '%SEMI%' THEN 2
        WHEN UPPER(m.nombre) LIKE '%DISTANCIA%' THEN 3
        ELSE 4
    END as orden_modalidad
FROM 
    modalidad m;

-- =====================================================
-- MODELO 2: ANÁLISIS TEMPORAL Y TENDENCIAS  
-- Cubre todos los indicadores con dimensión temporal para análisis de evolución
-- =====================================================

-- Fact Table: Rendimiento con Análisis Temporal
CREATE OR REPLACE VIEW fact_rendimiento_temporal AS
SELECT 
    s.id || '-' || COALESCE(t.id, 0) as temporal_key,
    -- Foreign Keys
    s.id_lapso,
    s.id_modalidad,
    s.id_unidad_curricular,
    s.id_docente,
    COALESCE(t.id, 0) as id_tiempo,
    uc.id_nucleo,
    n.id_departamento,
    -- Todas las métricas base
    s.cupos,
    s.num as numero_seccion,
    s.inscritos,
    s.inscritos_permiso,
    s.aprobados,
    s.aprobados_permiso,
    s.reprobados,
    s.reprobados_permiso,
    s.retirados,
    s.retirados_permiso,
    s.parcial1_cargado::INTEGER as parcial1_subido,
    s.parcial2_cargado::INTEGER as parcial2_subido,
    s.parcial3_cargado::INTEGER as parcial3_subido,
    s.parcial4_cargado::INTEGER as parcial4_subido,
    1 as contador_seccion,
    -- Información temporal
    COALESCE(t.anio, EXTRACT(YEAR FROM s.fecha_carga)) as anio,
    COALESCE(t.mes, EXTRACT(MONTH FROM s.fecha_carga)) as mes,
    COALESCE(t.trimestre, EXTRACT(QUARTER FROM s.fecha_carga)) as trimestre,
    -- Acumulados por período académico para tendencias
    SUM(s.inscritos) OVER (
        PARTITION BY s.id_lapso 
        ORDER BY COALESCE(t.fecha, s.fecha_carga)
        ROWS UNBOUNDED PRECEDING
    ) as inscritos_acumulado_periodo,
    SUM(s.aprobados) OVER (
        PARTITION BY s.id_lapso 
        ORDER BY COALESCE(t.fecha, s.fecha_carga)
        ROWS UNBOUNDED PRECEDING  
    ) as aprobados_acumulado_periodo,
    -- Comparación con período anterior (LAG)
    LAG(s.inscritos) OVER (
        PARTITION BY s.id_unidad_curricular, s.id_modalidad 
        ORDER BY s.id_lapso
    ) as inscritos_periodo_anterior,
    LAG(s.aprobados) OVER (
        PARTITION BY s.id_unidad_curricular, s.id_modalidad 
        ORDER BY s.id_lapso
    ) as aprobados_periodo_anterior
FROM 
    seccion s
    INNER JOIN unidad_curricular uc ON s.id_unidad_curricular = uc.id
    INNER JOIN nucleo n ON uc.id_nucleo = n.id
    LEFT JOIN tiempo t ON s.fecha_carga = t.fecha;

-- Dimensión: Tiempo (calendario académico)
CREATE OR REPLACE VIEW dim_calendario AS
SELECT 
    t.id as tiempo_key,
    t.fecha,
    -- Atributos temporales
    t.anio,
    t.mes,
    t.nombre_mes,
    t.dia,
    t.nombre_dia,
    -- Agrupaciones
    t.trimestre,
    'T' || t.trimestre as codigo_trimestre,
    CASE t.trimestre
        WHEN 1 THEN 'Ene-Mar'
        WHEN 2 THEN 'Abr-Jun'
        WHEN 3 THEN 'Jul-Sep'
        WHEN 4 THEN 'Oct-Dic'
    END as nombre_trimestre,
    t.semestre,
    'S' || t.semestre as codigo_semestre,
    t.semana as semana_anio,
    -- Indicadores especiales
    CASE 
        WHEN t.nombre_dia IN ('Sábado', 'Domingo') THEN 'Fin de Semana'
        ELSE 'Día Hábil'
    END as tipo_dia,
    CASE 
        WHEN t.mes IN (1,2,7,8) THEN 'Período Vacacional'
        WHEN t.mes IN (3,4,5,6) THEN 'Primer Semestre'
        WHEN t.mes IN (9,10,11,12) THEN 'Segundo Semestre'
    END as periodo_academico,
    -- Formato de fechas para visualización
    TO_CHAR(t.fecha, 'DD/MM/YYYY') as fecha_formato,
    TO_CHAR(t.fecha, 'Mon YYYY') as mes_anio,
    t.anio || '-' || LPAD(t.mes::TEXT, 2, '0') as anio_mes_orden
FROM 
    tiempo t;

-- =====================================================
-- MODELO 3: KPIs AGREGADOS Y COMPARATIVOS
-- Vista pre-agregada para dashboards ejecutivos + análisis comparativo
-- =====================================================

-- Fact Table: KPIs Agregados con Comparativos
CREATE OR REPLACE VIEW fact_kpi_agregado AS
SELECT 
    ROW_NUMBER() OVER () as kpi_key,
    l.id as id_lapso,
    d.id as id_departamento,
    n.id as id_nucleo,
    m.id as id_modalidad,
    -- Identificadores para comparación
    l.lapso_academico,
    LAG(l.lapso_academico) OVER (PARTITION BY d.id ORDER BY l.lapso_academico) as lapso_anterior,
    -- Métricas agregadas actuales
    COUNT(DISTINCT s.id) as total_secciones,
    COUNT(DISTINCT s.id_unidad_curricular) as total_materias,
    COUNT(DISTINCT s.id_docente) as total_docentes,
    SUM(s.cupos) as suma_cupos,
    SUM(s.inscritos) as suma_inscritos,
    SUM(s.inscritos_permiso) as suma_inscritos_permiso,
    SUM(s.aprobados) as suma_aprobados,
    SUM(s.aprobados_permiso) as suma_aprobados_permiso,
    SUM(s.reprobados) as suma_reprobados,
    SUM(s.reprobados_permiso) as suma_reprobados_permiso,
    SUM(s.retirados) as suma_retirados,
    SUM(s.retirados_permiso) as suma_retirados_permiso,
    SUM(s.parcial1_cargado::INTEGER) as suma_parcial1_subido,
    SUM(s.parcial2_cargado::INTEGER) as suma_parcial2_subido,
    SUM(s.parcial3_cargado::INTEGER) as suma_parcial3_subido,
    SUM(s.parcial4_cargado::INTEGER) as suma_parcial4_subido,
    -- Métricas período anterior para comparación
    LAG(SUM(s.inscritos)) OVER (PARTITION BY d.id ORDER BY l.lapso_academico) as suma_inscritos_anterior,
    LAG(SUM(s.aprobados)) OVER (PARTITION BY d.id ORDER BY l.lapso_academico) as suma_aprobados_anterior,
    LAG(SUM(s.reprobados)) OVER (PARTITION BY d.id ORDER BY l.lapso_academico) as suma_reprobados_anterior,
    LAG(SUM(s.retirados)) OVER (PARTITION BY d.id ORDER BY l.lapso_academico) as suma_retirados_anterior,
    -- Tasas pre-calculadas
    CASE 
        WHEN SUM(s.cupos) > 0 
        THEN (SUM(s.inscritos)::NUMERIC / SUM(s.cupos)) * 100 
        ELSE 0 
    END as tasa_ocupacion_agregada,
    CASE 
        WHEN SUM(s.inscritos) > 0 
        THEN (SUM(s.aprobados)::NUMERIC / SUM(s.inscritos)) * 100 
        ELSE 0 
    END as tasa_aprobacion_agregada,
    CASE 
        WHEN SUM(s.inscritos) > 0 
        THEN (SUM(s.reprobados)::NUMERIC / SUM(s.inscritos)) * 100 
        ELSE 0 
    END as tasa_reprobacion_agregada,
    CASE 
        WHEN SUM(s.inscritos) > 0 
        THEN (SUM(s.retirados)::NUMERIC / SUM(s.inscritos)) * 100 
        ELSE 0 
    END as tasa_retiro_agregada,
    -- Tasas de parciales agregadas
    CASE 
        WHEN COUNT(s.id) > 0 
        THEN (SUM(s.parcial1_cargado::INTEGER)::NUMERIC / COUNT(s.id)) * 100 
        ELSE 0 
    END as tasa_parcial1_agregada,
    CASE 
        WHEN COUNT(s.id) > 0 
        THEN (SUM(s.parcial2_cargado::INTEGER)::NUMERIC / COUNT(s.id)) * 100 
        ELSE 0 
    END as tasa_parcial2_agregada,
    CASE 
        WHEN COUNT(s.id) > 0 
        THEN (SUM(s.parcial3_cargado::INTEGER)::NUMERIC / COUNT(s.id)) * 100 
        ELSE 0 
    END as tasa_parcial3_agregada,
    CASE 
        WHEN COUNT(s.id) > 0 
        THEN (SUM(s.parcial4_cargado::INTEGER)::NUMERIC / COUNT(s.id)) * 100 
        ELSE 0 
    END as tasa_parcial4_agregada
FROM 
    seccion s
    INNER JOIN lapso l ON s.id_lapso = l.id
    INNER JOIN modalidad m ON s.id_modalidad = m.id
    INNER JOIN unidad_curricular uc ON s.id_unidad_curricular = uc.id
    INNER JOIN nucleo n ON uc.id_nucleo = n.id
    INNER JOIN departamento d ON n.id_departamento = d.id
GROUP BY 
    l.id, l.lapso_academico, d.id, n.id, m.id;

-- Dimensión: Jerarquía Organizacional Completa
CREATE OR REPLACE VIEW dim_organizacion AS
SELECT 
    d.id as departamento_key,
    d.nombre as nombre_departamento,
    n.id as nucleo_key,
    n.nombre as nombre_nucleo,
    uc.id as materia_key,
    uc.codigo as codigo_materia,
    uc.nombre as nombre_materia,
    uc.uc as creditos,
    -- Jerarquía completa para drill-down
    d.nombre || ' > ' || n.nombre as jerarquia_depto_nucleo,
    d.nombre || ' > ' || n.nombre || ' > ' || uc.nombre as jerarquia_completa,
    -- Estadísticas por departamento
    COUNT(DISTINCT n.id) OVER (PARTITION BY d.id) as nucleos_por_departamento,
    COUNT(DISTINCT uc.id) OVER (PARTITION BY d.id) as materias_por_departamento,
    COUNT(DISTINCT uc.id) OVER (PARTITION BY n.id) as materias_por_nucleo
FROM 
    departamento d
    LEFT JOIN nucleo n ON d.id = n.id_departamento
    LEFT JOIN unidad_curricular uc ON n.id = uc.id_nucleo;

-- =====================================================
-- VISTAS AUXILIARES PARA POWER BI
-- =====================================================

-- Vista: Tabla de Parámetros para What-If Analysis
CREATE OR REPLACE VIEW parametros_analisis AS
SELECT 
    'Meta Tasa Aprobación' as parametro, 70.0 as valor_meta, '%' as unidad
UNION ALL SELECT 'Meta Tasa Ocupación', 85.0, '%'
UNION ALL SELECT 'Umbral Tasa Retiro', 15.0, '%'
UNION ALL SELECT 'Umbral Tasa Reprobación', 20.0, '%'
UNION ALL SELECT 'Meta Parciales Completos', 100.0, '%';

-- =====================================================
-- ÍNDICES RECOMENDADOS PARA OPTIMIZACIÓN
-- =====================================================

-- Índices en tabla de hechos principal
CREATE INDEX IF NOT EXISTS idx_seccion_lapso ON seccion(id_lapso);
CREATE INDEX IF NOT EXISTS idx_seccion_modalidad ON seccion(id_modalidad);
CREATE INDEX IF NOT EXISTS idx_seccion_unidad_curricular ON seccion(id_unidad_curricular);
CREATE INDEX IF NOT EXISTS idx_seccion_docente ON seccion(id_docente);
CREATE INDEX IF NOT EXISTS idx_seccion_fecha_carga ON seccion(fecha_carga);

-- Índices en dimensiones
CREATE INDEX IF NOT EXISTS idx_unidad_curricular_nucleo ON unidad_curricular(id_nucleo);
CREATE INDEX IF NOT EXISTS idx_nucleo_departamento ON nucleo(id_departamento);
CREATE INDEX IF NOT EXISTS idx_tiempo_fecha ON tiempo(fecha);
CREATE INDEX IF NOT EXISTS idx_tiempo_anio_mes ON tiempo(anio, mes);

-- Índices únicos para lookups
CREATE UNIQUE INDEX IF NOT EXISTS idx_lapso_academico ON lapso(lapso_academico);
CREATE UNIQUE INDEX IF NOT EXISTS idx_docente_cedula ON docente(cedula);
CREATE UNIQUE INDEX IF NOT EXISTS idx_unidad_curricular_codigo ON unidad_curricular(codigo);

-- =====================================================
-- DOCUMENTACIÓN DE LOS 3 MODELOS OPTIMIZADOS
-- =====================================================
COMMENT ON VIEW fact_rendimiento_completo IS 'MODELO 1: Tabla de hechos principal que cubre 16 de 18 indicadores. Incluye todas las métricas de estudiantes (inscritos, aprobados, reprobados, retirados) y control de parciales en una sola vista optimizada.';

COMMENT ON VIEW fact_rendimiento_temporal IS 'MODELO 2: Tabla de hechos con dimensión temporal para análisis de tendencias, evolución histórica y comparaciones período a período. Incluye acumulados y métricas LAG.';

COMMENT ON VIEW fact_kpi_agregado IS 'MODELO 3: Tabla de hechos pre-agregada para dashboards ejecutivos con comparativos automáticos. Optimizada para reportes gerenciales y análisis de alto nivel por departamento/núcleo.';

-- =====================================================
-- RESUMEN DE COBERTURA DE INDICADORES
-- =====================================================
/*
MODELO 1 (fact_rendimiento_completo) - CUBRE 16 INDICADORES:
✅ Inscritos, Inscritos con permiso
✅ Aprobados, Aprobados con permiso  
✅ Reprobados, Reprobados con permiso
✅ Retirados, Retirados con permiso
✅ Tasa de Ocupación de Cupos
✅ Tasa de Inscripción con Permiso
✅ Tasa de Aprobación, Tasa de Aprobación con Permiso
✅ Tasa de Reprobación, Tasa de Reprobación con Permiso
✅ Tasa de Retiro, Tasa de Retiro con Permiso
✅ Tasa de 1er, 2do, 3er, 4to Parcial subido

MODELO 2 (fact_rendimiento_temporal) - ANÁLISIS TEMPORAL:
🔄 Todos los indicadores anteriores con dimensión temporal
🔄 Comparaciones período anterior, acumulados, tendencias

MODELO 3 (fact_kpi_agregado) - DASHBOARD EJECUTIVO:
📊 Todos los indicadores agregados por departamento/núcleo/modalidad
📊 Comparativos automáticos con período anterior
📊 Tasas pre-calculadas para performance optimizada
*/