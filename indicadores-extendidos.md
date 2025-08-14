# Indicadores Extendidos para Análisis Académico
## Data Warehouse - Rendimiento Académico Universitario

### Resumen
Basándome en los datos disponibles en el data warehouse, propongo **25 indicadores adicionales** que proporcionarían insights valiosos para la gestión académica universitaria.

---

## 📊 CATEGORÍAS DE INDICADORES EXTENDIDOS

### **🎯 1. INDICADORES DE EFICIENCIA ACADÉMICA**

#### **1.1 Índice de Eficiencia Global por Materia**
- **Fórmula**: `((Aprobados / Inscritos) * 0.6) + ((Cupos Ocupados / Cupos) * 0.4) * 100`
- **Descripción**: Combina tasa de aprobación con ocupación para medir eficiencia integral
- **Uso**: Identificar materias con alto rendimiento académico y ocupación óptima

#### **1.2 Índice de Deserción Temprana**
- **Fórmula**: `(Retirados / Inscritos) * 100`
- **Descripción**: Porcentaje de estudiantes que se retiran (ya incluido, pero con análisis temporal)
- **Uso**: Detectar problemas de retención estudiantil

#### **1.3 Tasa de Supervivencia Académica**
- **Fórmula**: `((Aprobados + Reprobados) / Inscritos) * 100`
- **Descripción**: Porcentaje de estudiantes que completan el período académico
- **Uso**: Medir persistencia estudiantil

#### **1.4 Índice de Rendimiento con Permiso**
- **Fórmula**: `(Aprobados_Permiso / Inscritos_Permiso) * 100`
- **Descripción**: Tasa de aprobación específica para estudiantes con permiso
- **Uso**: Evaluar efectividad de políticas de inclusión

---

### **🏫 2. INDICADORES ORGANIZACIONALES**

#### **2.1 Carga Académica Promedio por Docente**
- **Fórmula**: `SUM(Inscritos) / COUNT(DISTINCT Docente_ID)`
- **Descripción**: Promedio de estudiantes por docente
- **Uso**: Planificación de recursos humanos

#### **2.2 Diversidad de Modalidades por Departamento**
- **Fórmula**: `COUNT(DISTINCT Modalidad) / Total_Modalidades_Disponibles`
- **Descripción**: Variedad de modalidades ofertadas por departamento
- **Uso**: Evaluar flexibilidad de oferta académica

#### **2.3 Índice de Concentración de Materias**
- **Fórmula**: `SUM(Inscritos_Top3_Materias) / SUM(Total_Inscritos) * 100`
- **Descripción**: Concentración de demanda en las 3 materias más populares
- **Uso**: Identificar cuellos de botella en la oferta académica

#### **2.4 Eficiencia de Cupos por Núcleo**
- **Fórmula**: `(SUM(Inscritos) / SUM(Cupos)) * 100`
- **Descripción**: Porcentaje de aprovechamiento de cupos por núcleo
- **Uso**: Optimización de oferta de cupos

---

### **📈 3. INDICADORES DE CALIDAD Y SEGUIMIENTO**

#### **3.1 Índice de Cumplimiento de Evaluaciones**
- **Fórmula**: `(Parcial1 + Parcial2 + Parcial3 + Parcial4) / (4 * Total_Secciones) * 100`
- **Descripción**: Porcentaje promedio de cumplimiento de evaluaciones
- **Uso**: Monitorear calidad del proceso evaluativo

#### **3.2 Consistencia de Evaluación por Docente**
- **Fórmula**: `STDEV(Parciales_Subidos_por_Sección) / PROMEDIO(Parciales_Subidos_por_Sección)`
- **Descripción**: Coeficiente de variación en cumplimiento de parciales
- **Uso**: Identificar docentes con patrones irregulares

#### **3.3 Tasa de Completitud Evaluativa**
- **Fórmula**: `COUNT(Secciones con 4 Parciales) / COUNT(Total_Secciones) * 100`
- **Descripción**: Porcentaje de secciones con evaluación completa
- **Uso**: Control de calidad del proceso académico

#### **3.4 Índice de Progresión Evaluativa**
- **Fórmula**: `AVG((Parcial1*0.1 + Parcial2*0.3 + Parcial3*0.6 + Parcial4*1.0))`
- **Descripción**: Progreso ponderado de carga de evaluaciones
- **Uso**: Seguimiento temporal del cumplimiento

---

### **🔄 4. INDICADORES COMPARATIVOS Y DE TENDENCIAS**

#### **4.1 Velocidad de Crecimiento/Decrecimiento**
- **Fórmula**: `((Inscritos_Actual - Inscritos_Anterior) / Inscritos_Anterior) * 100`
- **Descripción**: Tasa de cambio en inscripciones entre períodos
- **Uso**: Detectar tendencias de crecimiento o declive

#### **4.2 Volatilidad de Rendimiento**
- **Fórmula**: `STDEV(Tasa_Aprobación_Últimos_3_Períodos)`
- **Descripción**: Estabilidad del rendimiento académico en el tiempo
- **Uso**: Identificar materias con rendimiento inconsistente

#### **4.3 Índice de Mejora Continua**
- **Fórmula**: `(Tasa_Aprobación_Actual - Tasa_Aprobación_Período_Anterior) / Tasa_Aprobación_Período_Anterior * 100`
- **Descripción**: Mejora relativa en tasas de aprobación
- **Uso**: Reconocer mejoras en calidad académica

#### **4.4 Coeficiente de Estacionalidad**
- **Fórmula**: `MAX(Inscritos_por_Período) / MIN(Inscritos_por_Período)`
- **Descripción**: Variabilidad de demanda entre períodos
- **Uso**: Planificación de recursos estacionales

---

### **⚖️ 5. INDICADORES DE EQUIDAD Y BALANCE**

#### **5.1 Índice de Equidad de Permisos**
- **Fórmula**: `(Estudiantes_con_Permiso / Total_Estudiantes) * 100`
- **Descripción**: Representación de estudiantes con permisos especiales
- **Uso**: Monitorear políticas de inclusión

#### **5.2 Balance de Carga por Modalidad**
- **Fórmula**: `STDEV(Inscritos_por_Modalidad) / PROMEDIO(Inscritos_por_Modalidad)`
- **Descripción**: Distribución equilibrada entre modalidades
- **Uso**: Evaluar diversificación de la oferta

#### **5.3 Ratio de Aprovechamiento Diferencial**
- **Fórmula**: `(Tasa_Aprobación_Sin_Permiso - Tasa_Aprobación_Con_Permiso)`
- **Descripción**: Diferencia en rendimiento entre grupos
- **Uso**: Evaluar efectividad de apoyos especiales

---

### **🎖️ 6. INDICADORES DE EXCELENCIA ACADÉMICA**

#### **6.1 Índice de Excelencia por Docente**
- **Fórmula**: `((Tasa_Aprobación * 0.4) + (Cumplimiento_Parciales * 0.3) + (Ocupación_Cupos * 0.3))`
- **Descripción**: Índice compuesto de desempeño docente
- **Uso**: Reconocimiento y desarrollo profesional

#### **6.2 Ranking de Materias por Demanda**
- **Fórmula**: `RANK() OVER (ORDER BY (Inscritos/Cupos) DESC)`
- **Descripción**: Posición relativa de popularidad de materias
- **Uso**: Identificar materias de alta demanda

#### **6.3 Índice de Saturación Académica**
- **Fórmula**: `COUNT(Materias con Ocupación > 95%) / COUNT(Total_Materias) * 100`
- **Descripción**: Porcentaje de materias con ocupación crítica
- **Uso**: Alertas para expansión de oferta

---

### **🚨 7. INDICADORES DE ALERTA TEMPRANA**

#### **7.1 Alerta de Deserción Masiva**
- **Fórmula**: `IF(Tasa_Retiro > 25%, "CRÍTICO", IF(Tasa_Retiro > 15%, "ALTO", "NORMAL"))`
- **Descripción**: Sistema de alertas por niveles de retiro
- **Uso**: Intervención temprana en materias problemáticas

#### **7.2 Alerta de Incumplimiento Evaluativo**
- **Fórmula**: `IF(Parciales_Faltantes > 2, "URGENTE", IF(Parciales_Faltantes > 1, "ATENCIÓN", "OK"))`
- **Descripción**: Alertas por retraso en evaluaciones
- **Uso**: Seguimiento de cumplimiento académico

#### **7.3 Predictor de Riesgo Académico**
- **Fórmula**: `IF(Tasa_Aprobación < 60% AND Tasa_Retiro > 20%, "ALTO RIESGO", "NORMAL")`
- **Descripción**: Identificación de materias en riesgo
- **Uso**: Intervenciones preventivas

---

## 🛠️ IMPLEMENTACIÓN EN POWER BI

### **Nuevas Medidas DAX Requeridas**

```dax
// 1. Índice de Eficiencia Global
Índice Eficiencia Global = 
VAR TasaAprobacion = DIVIDE([Total Aprobados], [Total Inscritos], 0)
VAR TasaOcupacion = DIVIDE([Total Inscritos], [Total Cupos], 0)
RETURN (TasaAprobacion * 0.6 + TasaOcupacion * 0.4) * 100

// 2. Carga Promedio por Docente
Carga Promedio Docente = 
DIVIDE([Total Inscritos], DISTINCTCOUNT(fact_rendimiento_completo[id_docente]), 0)

// 3. Tasa de Supervivencia
Tasa Supervivencia = 
DIVIDE([Total Aprobados] + [Total Reprobados], [Total Inscritos], 0) * 100

// 4. Índice de Cumplimiento Evaluativo
Índice Cumplimiento Evaluativo = 
VAR TotalParciales = [Parcial 1 Subido] + [Parcial 2 Subido] + [Parcial 3 Subido] + [Parcial 4 Subido]
VAR MaximoPosible = [Total Secciones] * 4
RETURN DIVIDE(TotalParciales, MaximoPosible, 0) * 100

// 5. Velocidad de Crecimiento
Velocidad Crecimiento Inscritos = 
VAR InscritosActual = [Total Inscritos]
VAR InscritosAnterior = CALCULATE([Total Inscritos], DATEADD(dim_periodo[periodo_orden], -1, YEAR))
RETURN DIVIDE(InscritosActual - InscritosAnterior, InscritosAnterior, 0) * 100

// 6. Alerta Deserción
Alerta Deserción = 
VAR TasaRetiro = [Tasa Retiro]
RETURN 
IF(TasaRetiro > 25, "🔴 CRÍTICO",
   IF(TasaRetiro > 15, "🟡 ALTO", "🟢 NORMAL"))

// 7. Ranking Demanda
Ranking Demanda = 
RANKX(ALL(dim_materia[nombre_materia]), [Tasa Ocupación], , DESC)

// 8. Índice Excelencia Docente
Índice Excelencia Docente = 
VAR TasaAprobacion = [Tasa Aprobación] / 100
VAR CumplimientoParciales = [Índice Cumplimiento Evaluativo] / 100
VAR OcupacionCupos = [Tasa Ocupación] / 100
RETURN (TasaAprobacion * 0.4 + CumplimientoParciales * 0.3 + OcupacionCupos * 0.3) * 100
```

### **Nuevas Columnas Calculadas**

```dax
// En dim_materia
Categoría Créditos Extendida = 
SWITCH(TRUE(),
    dim_materia[creditos] <= 1, "🟦 Muy Baja (1 UC)",
    dim_materia[creditos] <= 2, "🟨 Baja (2 UC)", 
    dim_materia[creditos] = 3, "🟧 Media (3 UC)",
    dim_materia[creditos] = 4, "🟥 Alta (4 UC)",
    "🟪 Muy Alta (5+ UC)"
)

// En fact_rendimiento_completo
Eficiencia Sección = 
IF(fact_rendimiento_completo[cupos] > 0,
   (fact_rendimiento_completo[aprobados] / fact_rendimiento_completo[cupos]) * 100,
   0)

Estado Evaluativo = 
VAR TotalParciales = fact_rendimiento_completo[parcial1_subido] + 
                     fact_rendimiento_completo[parcial2_subido] + 
                     fact_rendimiento_completo[parcial3_subido] + 
                     fact_rendimiento_completo[parcial4_subido]
RETURN 
SWITCH(TotalParciales,
    4, "✅ Completo",
    3, "🟡 Avanzado", 
    2, "🟠 Medio",
    1, "🔴 Atrasado",
    "❌ Sin Iniciar")
```

---

## 🏗️ USO DE JERARQUÍAS EN POWER BI

### **1. CREAR JERARQUÍAS ORGANIZACIONALES**

#### **Jerarquía Principal: Organización Académica**
```
📊 Organización Académica
├── 🏛️ Departamento (dim_materia[nombre_departamento])
│   ├── 🏢 Núcleo (dim_materia[nombre_nucleo])
│   │   └── 📚 Materia (dim_materia[nombre_materia])
```

**Pasos en Power BI:**
1. **Ir a la tabla `dim_materia`**
2. **Click derecho → "Crear jerarquía"**
3. **Arrastrar campos en orden:**
   - Nivel 1: `nombre_departamento`
   - Nivel 2: `nombre_nucleo` 
   - Nivel 3: `nombre_materia`
4. **Renombrar jerarquía a "Organización Académica"**

#### **Jerarquía Temporal: Período Académico**
```
📅 Tiempo Académico
├── 🗓️ Año Académico (dim_periodo[anio_academico])
│   └── 📆 Período (dim_periodo[codigo_lapso])
```

#### **Jerarquía de Rendimiento: Niveles de Desempeño**
```
📈 Niveles de Rendimiento
├── 🎯 Categoría General (calculada)
│   ├── 🏆 Subcategoría (calculada)
│   │   └── 📊 Materia Individual
```

### **2. CONFIGURAR DRILL-DOWN AUTOMÁTICO**

#### **En Visualizaciones:**
1. **Matriz/Tabla**: Usar jerarquía como filas para drill-down automático
2. **Gráfico de Barras**: Jerarquía en eje X permite exploración por niveles
3. **Treemap**: Excelente para mostrar jerarquías con métricas de tamaño

#### **Ejemplo de Drill-Down por Rendimiento:**
```
Departamento → Núcleo → Materia → Sección Individual
      ↓            ↓         ↓            ↓
   Ing. Sistemas → Software → Programación I → Sección 1-A
```

### **3. FILTROS JERÁRQUICOS INTELIGENTES**

#### **Slicers con Jerarquías:**
```dax
// Crear medida para filtro inteligente
Filtro Departamento Activo = 
IF(ISFILTERED(dim_materia[nombre_departamento]),
   SELECTEDVALUE(dim_materia[nombre_departamento]),
   "Todos los Departamentos")

// Medida condicional por nivel
Metric por Nivel = 
SWITCH(TRUE(),
    ISFILTERED(dim_materia[nombre_materia]), [Total Inscritos], // Nivel Materia
    ISFILTERED(dim_materia[nombre_nucleo]), [Total Inscritos], // Nivel Núcleo  
    [Total Inscritos] // Nivel Departamento
)
```

### **4. NAVEGACIÓN JERARQUICA EN DASHBOARDS**

#### **Técnicas Avanzadas:**
1. **Botones de Navegación**: Crear botones para subir/bajar niveles
2. **Breadcrumbs**: Mostrar path actual de navegación
3. **Context Cards**: KPIs que cambian según nivel seleccionado

#### **Ejemplo de Implementación:**
```dax
// Título dinámico según nivel
Título Dinámico = 
VAR NivelActual = 
    IF(ISFILTERED(dim_materia[nombre_materia]), "Materia: " & SELECTEDVALUE(dim_materia[nombre_materia]),
       IF(ISFILTERED(dim_materia[nombre_nucleo]), "Núcleo: " & SELECTEDVALUE(dim_materia[nombre_nucleo]),
          IF(ISFILTERED(dim_materia[nombre_departamento]), "Departamento: " & SELECTEDVALUE(dim_materia[nombre_departamento]),
             "Vista General")))
RETURN NivelActual

// KPI contextual
KPI Contextual = 
IF(ISFILTERED(dim_materia[nombre_materia]),
   "Tasa de Aprobación: " & FORMAT([Tasa Aprobación], "0.0%"),
   "Materias Ofertadas: " & [Total Materias])
```

### **5. MEJORES PRÁCTICAS PARA JERARQUÍAS**

#### **✅ Hacer:**
- **Ordenar niveles lógicamente** (general → específico)
- **Usar nombres descriptivos** para cada nivel
- **Mantener consistencia** en nomenclatura
- **Validar integridad** de datos jerárquicos

#### **❌ Evitar:**
- **Jerarquías muy profundas** (max 4-5 niveles)
- **Saltos lógicos** en la jerarquía
- **Campos con valores NULL** en niveles superiores
- **Nombres duplicados** en el mismo nivel

---

## 📋 CHECKLIST DE IMPLEMENTACIÓN

### **Fase 1: Preparación de Datos**
- [ ] Ejecutar nuevas medidas DAX
- [ ] Crear columnas calculadas necesarias
- [ ] Validar integridad de jerarquías
- [ ] Probar cálculos con datos de prueba

### **Fase 2: Construcción de Jerarquías**
- [ ] Crear jerarquía organizacional
- [ ] Configurar jerarquía temporal
- [ ] Establecer jerarquías de rendimiento
- [ ] Validar drill-down en todas las direcciones

### **Fase 3: Dashboards Extendidos**
- [ ] Dashboard de Eficiencia Académica
- [ ] Panel de Alertas Tempranas
- [ ] Reportes de Excelencia Docente
- [ ] Análisis Comparativo Avanzado

### **Fase 4: Testing y Validación**
- [ ] Probar navegación jerárquica
- [ ] Validar cálculos en todos los niveles
- [ ] Testing de performance con datos reales
- [ ] Capacitación a usuarios finales

Estos indicadores extendidos proporcionarán una visión 360° del rendimiento académico, permitiendo una gestión más informada y proactiva de la universidad.