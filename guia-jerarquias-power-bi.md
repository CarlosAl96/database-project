# Guía Completa: Jerarquías en Power BI para Análisis Académico
## Implementación Paso a Paso

### 🎯 Objetivo
Esta guía te enseña cómo crear y usar jerarquías efectivas en Power BI para el análisis de rendimiento académico, permitiendo navegación intuitiva desde vistas generales hasta detalles específicos.

---

## 📋 PASO 1: PREPARACIÓN DE DATOS

### **1.1 Verificar Integridad de Datos**
Antes de crear jerarquías, asegúrate que los datos estén limpios:

```dax
// Medida para verificar integridad
Verificación Jerarquía = 
VAR DeptosConNucleos = CALCULATE(DISTINCTCOUNT(dim_materia[nucleo_key]), ALLEXCEPT(dim_materia, dim_materia[departamento_key]))
VAR NucleosConMaterias = CALCULATE(DISTINCTCOUNT(dim_materia[materia_key]), ALLEXCEPT(dim_materia, dim_materia[nucleo_key]))
RETURN "Deptos: " & DeptosConNucleos & " | Núcleos: " & NucleosConMaterias
```

### **1.2 Crear Columnas de Ordenamiento**
Para garantizar orden lógico en las jerarquías:

```dax
// En dim_materia
Orden Departamento = 
SWITCH(dim_materia[nombre_departamento],
    "Ingeniería", 1,
    "Ciencias", 2, 
    "Humanidades", 3,
    99)

// En dim_periodo  
Orden Periodo = 
VAR Anio = dim_periodo[anio_academico]
VAR Periodo = dim_periodo[numero_periodo]
RETURN Anio * 10 + Periodo
```

---

## 🏗️ PASO 2: CREAR JERARQUÍAS EN POWER BI

### **2.1 Jerarquía Organizacional Principal**

#### **Método 1: Drag & Drop (Recomendado para principiantes)**
1. **Ir a la vista de Modelo** en Power BI Desktop
2. **Localizar la tabla `dim_materia`**
3. **Click derecho en `nombre_departamento`** → "Crear jerarquía"
4. **Renombrar** la jerarquía a "🏛️ Organización Académica"
5. **Arrastrar campos** en este orden:
   ```
   Nivel 1: nombre_departamento
   Nivel 2: nombre_nucleo  
   Nivel 3: nombre_materia
   ```

#### **Método 2: Panel de Campos (Más control)**
1. **En el panel de Campos**, click derecho en `dim_materia`
2. **"Nueva jerarquía"** → nombrar "Organización Académica"
3. **Arrastrar campos** a la jerarquía en orden
4. **Click derecho en cada nivel** → "Propiedades"
5. **Configurar orden personalizado** usando las columnas de orden creadas

### **2.2 Jerarquía Temporal Académica**

```
📅 Período Académico
├── Año Académico (2024, 2023, 2022...)
│   ├── Tipo Período (Primer Semestre, Segundo Semestre...)  
│   │   └── Código Lapso (2024-1, 2024-2...)
```

**Implementación:**
1. **En `dim_periodo`**, crear jerarquía "Período Académico"
2. **Agregar niveles:**
   - `anio_academico`
   - `tipo_periodo`
   - `codigo_lapso`

### **2.3 Jerarquía de Modalidades Educativas**

```
🎓 Modalidades de Estudio
├── Tipo Modalidad (Presencial, Virtual, Híbrida)
│   └── Modalidad Específica (Presencial Diurna, Virtual Síncrona...)
```

---

## 🎨 PASO 3: CONFIGURAR VISUALIZACIONES JERÁRQUICAS

### **3.1 Matriz con Drill-Down Automático**

#### **Configuración Básica:**
1. **Crear una Matriz**
2. **Arrastrar jerarquía completa** a "Filas"
3. **Agregar métricas** a "Valores":
   ```dax
   Total Inscritos, Tasa Aprobación, Índice Eficiencia
   ```
4. **Habilitar drill-down** con el ícono de flecha hacia abajo

#### **Configuración Avanzada:**
```dax
// Medida que cambia según el nivel de drill
Métrica Contextual = 
SWITCH(TRUE(),
    // Nivel Materia (más específico)
    ISFILTERED(dim_materia[nombre_materia]), 
        "Secciones: " & [Total Secciones] & " | " & 
        "Aprobación: " & FORMAT([Tasa Aprobación]/100, "0.0%"),
    
    // Nivel Núcleo
    ISFILTERED(dim_materia[nombre_nucleo]),
        "Materias: " & DISTINCTCOUNT(dim_materia[materia_key]) & " | " &
        "Promedio Aprobación: " & FORMAT(AVERAGE([Tasa Aprobación])/100, "0.0%"),
    
    // Nivel Departamento  
    ISFILTERED(dim_materia[nombre_departamento]),
        "Núcleos: " & DISTINCTCOUNT(dim_materia[nucleo_key]) & " | " &
        "Total Estudiantes: " & FORMAT([Total Inscritos], "#,##0"),
    
    // Vista General
    "Departamentos: " & DISTINCTCOUNT(dim_materia[departamento_key]) & " | " &
    "Universidad Total: " & FORMAT([Total Inscritos], "#,##0")
)
```

### **3.2 Gráfico de Barras con Jerarquía**

#### **Setup:**
1. **Crear gráfico de barras agrupadas**
2. **Eje X**: Jerarquía "Organización Académica"
3. **Eje Y**: Medidas principales
4. **Leyenda**: `dim_modalidad_estudio[tipo_modalidad]`

#### **Interactividad:**
- **Doble-click** en una barra para hacer drill-down
- **Click en flecha "subir"** para volver al nivel anterior
- **Click derecho** → "Drill down" para navegación manual

### **3.3 Treemap Jerárquico**

**Perfecto para mostrar proporciones y jerarquías:**
1. **Crear Treemap**
2. **Grupo**: Jerarquía completa
3. **Valores**: `Total Inscritos` (para tamaño)
4. **Saturación de color**: `Tasa Aprobación` (para performance)

---

## 🔍 PASO 4: NAVEGACIÓN INTELIGENTE

### **4.1 Breadcrumbs (Migas de Pan)**

```dax
// Mostrar path actual de navegación
Breadcrumb Navegación = 
VAR Departamento = IF(ISFILTERED(dim_materia[nombre_departamento]), SELECTEDVALUE(dim_materia[nombre_departamento]), "")
VAR Nucleo = IF(ISFILTERED(dim_materia[nombre_nucleo]), SELECTEDVALUE(dim_materia[nombre_nucleo]), "")
VAR Materia = IF(ISFILTERED(dim_materia[nombre_materia]), SELECTEDVALUE(dim_materia[nombre_materia]), "")

RETURN 
IF(Materia <> "", "🏛️ " & Departamento & " > 🏢 " & Nucleo & " > 📚 " & Materia,
   IF(Nucleo <> "", "🏛️ " & Departamento & " > 🏢 " & Nucleo,
      IF(Departamento <> "", "🏛️ " & Departamento,
         "🏫 Universidad - Vista General")))
```

### **4.2 Botones de Navegación**

#### **Botón "Subir Nivel":**
1. **Insertar botón** en el dashboard
2. **Configurar acción**: "Drill up"
3. **Texto dinámico**:
```dax
Texto Botón Subir = 
IF(ISFILTERED(dim_materia[nombre_materia]), "⬆️ Ver Núcleo",
   IF(ISFILTERED(dim_materia[nombre_nucleo]), "⬆️ Ver Departamento", 
      IF(ISFILTERED(dim_materia[nombre_departamento]), "⬆️ Vista General", "")))
```

#### **Botón "Drill Down":**
```dax
Texto Botón Bajar = 
IF(NOT ISFILTERED(dim_materia[nombre_departamento]), "⬇️ Ver Departamentos",
   IF(NOT ISFILTERED(dim_materia[nombre_nucleo]), "⬇️ Ver Núcleos",
      IF(NOT ISFILTERED(dim_materia[nombre_materia]), "⬇️ Ver Materias", "")))
```

### **4.3 Cards Contextuales**

```dax
// KPI que cambia según nivel
KPI Principal = 
SWITCH(TRUE(),
    ISFILTERED(dim_materia[nombre_materia]),
        FORMAT([Tasa Aprobación]/100, "0.0%") & " Aprobación",
    ISFILTERED(dim_materia[nombre_nucleo]), 
        FORMAT([Total Inscritos], "#,##0") & " Estudiantes",
    ISFILTERED(dim_materia[nombre_departamento]),
        DISTINCTCOUNT(dim_materia[nucleo_key]) & " Núcleos",
    DISTINCTCOUNT(dim_materia[departamento_key]) & " Departamentos"
)

// Descripción contextual
Descripción Contextual = 
SWITCH(TRUE(),
    ISFILTERED(dim_materia[nombre_materia]), "Rendimiento de la materia seleccionada",
    ISFILTERED(dim_materia[nombre_nucleo]), "Total de estudiantes en el núcleo", 
    ISFILTERED(dim_materia[nombre_departamento]), "Núcleos en el departamento",
    "Total de departamentos en la universidad"
)
```

---

## 📊 PASO 5: DASHBOARDS CON JERARQUÍAS

### **5.1 Dashboard Ejecutivo con Drill-Down**

#### **Layout Recomendado:**
```
┌─────────────────────────────────────────────────────┐
│  📊 UNIVERSIDAD - VISTA EJECUTIVA                   │
├─────────────────────────────────────────────────────┤
│  🏠 Vista General > 🏛️ Departamento > 🏢 Núcleo     │ ← Breadcrumb
├─────────────────────────────────────────────────────┤
│  ┌─────────┐  ┌─────────┐  ┌─────────┐  ┌─────────┐ │
│  │ 12,450  │  │  89.3%  │  │   156   │  │  92.1%  │ │ ← KPIs Contextuales
│  │Estudian │  │Aprobac. │  │Materias │  │Ocupación│ │
│  └─────────┘  └─────────┘  └─────────┘  └─────────┘ │
├─────────────────────────────────────────────────────┤
│  ┌─────────────────────┐  ┌─────────────────────────┐ │
│  │   Matriz Jerárquica │  │   Gráfico Comparativo  │ │
│  │   (Drill-down)      │  │   (Por Modalidad)       │ │
│  │                     │  │                         │ │
│  └─────────────────────┘  └─────────────────────────┘ │
├─────────────────────────────────────────────────────┤
│  ┌─────────────────────────────────────────────────┐ │
│  │        Treemap Departamentos/Núcleos            │ │
│  │        (Tamaño: Inscritos, Color: Aprobación)   │ │
│  └─────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────┘
```

### **5.2 Filtros Jerárquicos Inteligentes**

#### **Slicer Cascada:**
1. **Slicer 1**: `dim_materia[nombre_departamento]`
2. **Slicer 2**: `dim_materia[nombre_nucleo]` (filtrado por Slicer 1)
3. **Slicer 3**: `dim_materia[nombre_materia]` (filtrado por Slicer 2)

#### **Configuración de Interacciones:**
- **Slicer Departamento** → afecta todos los visuales
- **Slicer Núcleo** → afecta visuales detallados
- **Slicer Materia** → afecta solo gráficos específicos

---

## ⚡ PASO 6: TÉCNICAS AVANZADAS

### **6.1 Jerarquías Dinámicas**

```dax
// Tabla calculada para jerarquía dinámica
Jerarquía Dinámica = 
UNION(
    SELECTCOLUMNS(
        SUMMARIZE(fact_rendimiento_completo, dim_materia[nombre_departamento]),
        "Nivel", "Departamento",
        "Nombre", dim_materia[nombre_departamento],
        "Padre", "Universidad",
        "Orden", 1
    ),
    SELECTCOLUMNS(
        SUMMARIZE(fact_rendimiento_completo, dim_materia[nombre_departamento], dim_materia[nombre_nucleo]),
        "Nivel", "Núcleo", 
        "Nombre", dim_materia[nombre_nucleo],
        "Padre", dim_materia[nombre_departamento],
        "Orden", 2
    ),
    SELECTCOLUMNS(
        SUMMARIZE(fact_rendimiento_completo, dim_materia[nombre_nucleo], dim_materia[nombre_materia]),
        "Nivel", "Materia",
        "Nombre", dim_materia[nombre_materia], 
        "Padre", dim_materia[nombre_nucleo],
        "Orden", 3
    )
)
```

### **6.2 Tooltips Contextuales**

```dax
// Tooltip que muestra información relevante según nivel
Tooltip Inteligente = 
VAR NivelActual = 
    IF(ISFILTERED(dim_materia[nombre_materia]), "Materia",
       IF(ISFILTERED(dim_materia[nombre_nucleo]), "Núcleo", "Departamento"))

RETURN 
SWITCH(NivelActual,
    "Materia", 
        "📚 " & SELECTEDVALUE(dim_materia[nombre_materia]) & UNICHAR(13) &
        "👥 Inscritos: " & FORMAT([Total Inscritos], "#,##0") & UNICHAR(13) &
        "✅ Aprobación: " & FORMAT([Tasa Aprobación]/100, "0.0%") & UNICHAR(13) &
        "📝 Parciales: " & [Parcial 1 Subido] + [Parcial 2 Subido] + [Parcial 3 Subido] + [Parcial 4 Subido] & "/4",
    
    "Núcleo",
        "🏢 " & SELECTEDVALUE(dim_materia[nombre_nucleo]) & UNICHAR(13) &
        "📚 Materias: " & DISTINCTCOUNT(dim_materia[materia_key]) & UNICHAR(13) &
        "👥 Total Estudiantes: " & FORMAT([Total Inscritos], "#,##0") & UNICHAR(13) &
        "📊 Promedio Aprobación: " & FORMAT(AVERAGE([Tasa Aprobación])/100, "0.0%"),
    
    "🏛️ " & SELECTEDVALUE(dim_materia[nombre_departamento]) & UNICHAR(13) &
    "🏢 Núcleos: " & DISTINCTCOUNT(dim_materia[nucleo_key]) & UNICHAR(13) &
    "📚 Materias: " & DISTINCTCOUNT(dim_materia[materia_key]) & UNICHAR(13) &
    "👥 Total Estudiantes: " & FORMAT([Total Inscritos], "#,##0")
)
```

### **6.3 Animaciones y Transiciones**

Para mejorar la experiencia de usuario:
1. **Habilitar transiciones** en Formato → General → Transiciones
2. **Configurar duración** (500ms recomendado)
3. **Usar colores consistentes** en todos los niveles jerárquicos

---

## 🎯 MEJORES PRÁCTICAS

### **✅ Hacer:**
- **Mantener jerarquías lógicas** (general → específico)
- **Usar iconos** para identificar niveles visualmente
- **Proveer múltiples formas** de navegación (drill, slicers, botones)
- **Validar datos** antes de crear jerarquías
- **Usar nombres descriptivos** y consistentes

### **❌ Evitar:**
- **Jerarquías muy profundas** (máximo 4-5 niveles)
- **Saltos lógicos** en la estructura
- **Nombres duplicados** en el mismo nivel jerárquico
- **Campos con muchos valores NULL**

### **🔧 Tips de Performance:**
- **Usar DirectQuery** para datasets grandes
- **Crear índices** en las columnas de jerarquía en la base de datos
- **Limitar niveles visibles** inicialmente
- **Pre-agregar datos** cuando sea posible

---

Con estas técnicas, tendrás dashboards que permiten exploración intuitiva desde vistas ejecutivas hasta análisis detallado de materias específicas, manteniendo el contexto y facilitando insights profundos sobre el rendimiento académico.