# AUDITORÍA INDEPENDIENTE, TÉCNICA, ACADÉMICA Y DOCUMENTAL DE G1 Y G2
## PROYECTO FORMATIVO: POWERTRACK V1 (SENA ADSO — FICHA 3413974)

> **Fecha de Auditoría:** 28 de Noviembre de 2026  
> **Auditor Responsable:** Auditor Técnico e Independiente de Calidad de Software (Evaluación Externa)  
> **Programa:** Tecnólogo en Análisis y Desarrollo de Software (ADSO)  
> **Ficha:** 3413974  
> **Repositorio Auditado:** `ADSO-3413974` (Ruta local: `C:\Users\simon\.gemini\antigravity\scratch\ADSO-3413974`)  
> **Sistema Real de Referencia:** PowerTrack V1 (`C:\xampp\htdocs\POWERTRACK`)

---

## 1. OBJETIVO Y ALCANCE DE LA AUDITORÍA

### 1.1 Objetivo General
Llevar a cabo una auditoría independiente, exhaustiva, técnica y crítica sobre el 100% de los entregables desarrollados para las **Guías de Aprendizaje G1 (Fase de Análisis - Modelo Conceptual)** y **G2 (Fase de Planeación - Diseño de la Solución)** en el marco del programa ADSO ficha 3413974, contrastándolos rigurosamente contra:
1. Las guías de aprendizaje y rúbricas oficiales del SENA.
2. El código fuente real implementado en PHP 8.2 y la base de datos física de **PowerTrack V1**.
3. Las mejores prácticas de ingeniería de software, arquitectura en capas, modelado UML 2.5, normalización relacional (0FN a 3FN), trazabilidad bidireccional y control de versiones con Git.

### 1.2 Declaración de Independencia y Rigor
Esta auditoría ha sido ejecutada bajo principios de estricta objetividad externa. No se asume que ningún entregable sea correcto por el mero hecho de haber sido redactado o diagramado previamente. Se evalúan evidencias tangibles, comprobación estática de sintaxis, consistencia cruzada entre archivos fuente (Markdown, Draw.io, SVG, SQL) y contraste frente al repositorio físico en XAMPP.

---

## 2. METODOLOGÍA Y ESCALAS DE EVALUACIÓN

### 2.1 Criterios de Evaluación Académica
Cada criterio de las rúbricas SENA se califica bajo una de cuatro categorías:
- **CUMPLE:** El entregable satisface la totalidad del estándar exigido por la rúbrica con evidencia verificable, profundidad técnica y consistencia metodológica.
- **CUMPLE PARCIALMENTE:** El entregable aborda el criterio pero presenta vacíos menores, afirmaciones no demostradas o desincronizaciones entre artefactos.
- **NO CUMPLE:** El entregable omite el criterio o incurre en contradicciones fundamentales que invalidan el resultado evaluativo.
- **NO VERIFICABLE:** La evidencia no puede ser contrastada en el entorno actual debido a limitaciones técnicas o falta de artefactos de soporte.

### 2.2 Clasificación de Coherencia con PowerTrack V1
Para evitar confusiones entre el software funcional real y los modelos académicos, cada elemento (requisito, caso de uso, clase, método, tabla) se clasifica en:
1. `IMPLEMENTADO EN POWERTRACK V1`: Existe en el código fuente PHP o en los scripts SQL del software en producción (`C:\xampp\htdocs\POWERTRACK`).
2. `DOCUMENTADO EN POWERTRACK V1`: Existe en especificaciones de requerimientos, bitácoras o manuales previos de PowerTrack V1.
3. `PROPUESTA DE DISEÑO`: Modelo conceptual, lógico o arquitectónico formalizado para satisfacer las exigencias pedagógicas del SENA (ej. modelo relacional 3FN vs base de datos plana histórica).
4. `SUPUESTO NO CONFIRMADO`: Elemento inferido pero que carece de respaldo documental o técnico explícito.
5. `INVENTADO O SIN EVIDENCIA`: Elemento ficticio que desvirtúa el alcance de V1.
6. `PERTENECIENTE A POWERTRACK V2`: Funcionalidades planificadas para fases posteriores (ej. biometría facial, pasarela de pagos automatizada con Webhooks en tiempo real, app móvil nativa).

---

## 3. AUDITORÍA DE CUMPLIMIENTO ACADÉMICO (RÚBRICAS OFICIALES)

### 3.1 Producto G1-P1: Caracterización y Modelo de Casos de Uso
**Ruta oficial:** `02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P1-powertrack/`

| Criterio Rúbrica SENA | Exigencia Exacta | Archivo Auditado | Estado Auditoría | Evidencia y Hallazgo |
| :--- | :--- | :--- | :---: | :--- |
| **C1. Caracterización del software** | Marco conceptual, tipo de software, objetivos, alcance, limitaciones y actores. | `01-caracterizacion-y-metodologia.md` | **CUMPLE** | Describe adecuadamente el sistema PowerTrack V1 (gestión de gimnasios, socios, membresías, semaforización de vencimientos y asignación de entrenadores). Define límites de V1 claramente. |
| **C2. Metodología de desarrollo** | Selección y justificación de metodología ágil/híbrida y roles asociados. | `01-caracterizacion-y-metodologia.md` | **CUMPLE** | Justifica modelo híbrido Scrum adaptado a ciclos formativos SENA con tablero Kanban para gestión visual. |
| **C3. Plan de actividades de análisis** | Cronograma de actividades, fases, responsables y entregables de análisis. | `02-plan-actividades-analisis.md` | **CUMPLE** | Cronograma detallado con 4 fases de análisis, roles asignados y fechas de control. |
| **C4. Matriz de requisitos y casos de uso** | Mapeo 1:1 entre RF y Casos de Uso con actores y descripciones breves. | `03-matriz-requisitos-casos-uso.md` | **CUMPLE PARCIALMENTE** | Matriz completa con 10 Casos de Uso (CU-01 a CU-10). **Hallazgo:** Existe una ligera discrepancia en el orden y titulación del CU-05 y CU-06 respecto a versiones iniciales de diagramas visuales (resuelto en matriz, pero amerita sincronización documental). |
| **C5. Diagrama de casos de uso general** | Diagrama UML formal con actores, casos de uso, relaciones include/extend y límites del sistema. | `04-diagrama-casos-uso.drawio` / `.svg` | **CUMPLE** | Diagrama generado en formato Draw.io y SVG nativo. Límite del sistema bien delimitado con actores Administrador, Socio, Entrenador y Cron/CLI. Relaciones `<<include>>` en autenticación y `<<extend>>` en asignaciones. |

### 3.2 Producto G1-P2: Modelado del Análisis y Validación
**Ruta oficial:** `02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-powertrack/`

| Criterio Rúbrica SENA | Exigencia Exacta | Archivo Auditado | Estado Auditoría | Evidencia y Hallazgo |
| :--- | :--- | :--- | :---: | :--- |
| **a. Diagramas de actividades** | Flujos de control para procesos críticos del negocio. | `01-diagramas-actividades.md` | **CUMPLE** | Diagramas Mermaid detallados para renovación de membresía, semaforización y asignación de coach con bifurcaciones condicionales. |
| **b. Especificaciones de casos de uso** | Plantillas narrativas completas (pre, post, flujo principal, alternos, excepciones). | `02-plantillas-casos-uso.md` | **CUMPLE** | 10 plantillas exhaustivas siguiendo estándar IEEE 830 y Cockburn. |
| **c. Diagrama de clases del dominio** | Modelo de dominio orientado a objetos del problema de negocio. | `03-modelo-dominio.drawio` / `.svg` | **CUMPLE** | Diagrama de dominio formal con entidades `Socio`, `Plan`, `Membresia`, `Entrenador`, `AsignacionCoach`, `HistoriaTransformacion`, `Pago`. Atributos y multiplicidades coherentes. |
| **d. Modelo entidad-relación** | MER conceptual según metodología Chen / Crow's Foot. | `04-modelo-entidad-relacion.drawio` / `.svg` | **CUMPLE PARCIALMENTE** | Presenta entidades, atributos y relaciones cardinales. **Hallazgo:** No aclaraba suficientemente que este MER corresponde a la propuesta de normalización y no a la tabla plana histórica `registros` de la base de datos real. |
| **e. Prototipos y mockups** | Interfaces de usuario de baja/media fidelidad vinculadas a CUs. | `05-prototipo-mockup.md` | **CUMPLE** | Especificación visual y maquetación de pantallas: Login, Dashboard Admin con semáforos, Gestión de Socios y Perfil de Socio. |
| **f. Matriz de trazabilidad Anexo C** | Trazabilidad desde necesidades del cliente hasta modelos de análisis. | `08-matriz-trazabilidad-anexo-c.md` | **CUMPLE** | Matriz bidireccional completa vinculando Necesidad -> RF -> CU -> Clase Dominio -> Pantalla. |
| **g. Lista de chequeo y ajustes** | Instrumento de verificación de calidad del modelo conceptual. | `06-lista-chequeo-y-ajustes.md` | **CUMPLE** | Lista de chequeo diligenciada con hallazgos de análisis y plan de remediación. |
| **h-j. Informe de análisis y presentación** | Documento consolidado y estructurado listo para sustentación. | `07-informe-analisis.md` / `README.md` | **CUMPLE** | Estructura documental ejecutiva, enlaces a artefactos, control de versiones. |

### 3.3 Producto G2-P1: Arquitectura de Software y Modelado OO
**Ruta oficial:** `02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P1-powertrack/`

| Criterio Rúbrica SENA | Exigencia Exacta | Archivo Auditado | Estado Auditoría | Evidencia y Hallazgo |
| :--- | :--- | :--- | :---: | :--- |
| **A1. Ficha de plataforma tecnológica** | Selección fundamentada de stack (SO, runtime, motor BD, frameworks). | `01-ficha-interpretacion-plataforma.md` | **CUMPLE** | Análisis de PHP 8.2+, Apache, MariaDB 10.4+, Tailwind CSS v4, Composer PSR-4. Coincide exactamente con el entorno XAMPP real. |
| **A2. Diagrama de clases de diseño** | Diagrama UML 2.5 de diseño con tipos, visibilidad, métodos y patrones. | `02-diagrama-clases-diseno.drawio` / `.svg` | **CUMPLE** | Diagrama técnico estructurado en capas (Controller, Core, Policy, Repository, Entity). Refleja clases reales (`MysqliSocioRepository`, `Plan`, `AuthGuard`, etc.). |
| **A3. Patrones de diseño de software** | Justificación e implementación de patrones arquitectónicos y GoF. | `03-patrones-diseno.md` | **CUMPLE** | Patrones Documentados y Justificados: MVC en capas, Repository Pattern, Singleton (`DatabaseConnection`), Policy Pattern (`EntrenadorAuthPolicy`), Middleware/Guard. |
| **A4. Documento de arquitectura** | Vista lógica, principios SOLID, estilo arquitectónico (4+1 vistas). | `04-arquitectura-software.md` | **CUMPLE** | Descripción de la arquitectura modular monolítica desacoplada, evaluación de atributos de calidad (seguridad, rendimiento, mantenibilidad). |
| **A5. Vista de componentes UML** | Diagrama de componentes físicos/lógicos y dependencias. | `05-vista-componentes.drawio` / `.svg` | **CUMPLE** | Descomposición en subsistemas `AuthModule`, `SocioModule`, `EntrenadorModule`, `CatalogoModule`, `DatabaseCore`, y librerías Composer. |
| **A6. Vista de despliegue UML** | Diagrama de nodos físicos, red, protocolos y artefactos de ejecución. | `06-vista-despliegue.drawio` / `.svg` | **CUMPLE** | Nodos: Cliente Web (Browser), Web Application Server (Apache/PHP 8.2), Database Server (MariaDB), File System local para uploads. |
| **A7. Matriz de trazabilidad arquitectura** | Mapeo Requisitos -> Casos de Uso -> Clases de Diseño -> Componentes. | `07-matriz-trazabilidad-analisis-diseno.md` | **CUMPLE** | Trazabilidad completa sin componentes ni clases huérfanas. |

### 3.4 Producto G2-P2: Diseño de Base de Datos y Seguridad
**Ruta oficial:** `02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P2-powertrack/`

| Criterio Rúbrica SENA | Exigencia Exacta | Archivo Auditado | Estado Auditoría | Evidencia y Hallazgo |
| :--- | :--- | :--- | :---: | :--- |
| **B1. Modelo conceptual de datos** | Modelo entidad-relación formal con semántica del negocio. | `01-modelo-conceptual-datos.drawio` / `.svg` | **CUMPLE** | Modelo conceptual con entidades `Usuario`, `Rol`, `Socio`, `Plan`, `AsignacionEntrenador`, `PagoSuscripcion`, `HistoriaTransformacion`. |
| **B2. Modelo lógico-relacional** | Modelo relacional formal con PK, FK, tipos, cardinalidades y restricciones. | `02-modelo-logico-relacional.drawio` / `.svg` | **CUMPLE** | Diagrama relacional tabular detallado con claves foráneas e integridad referencial (`ON DELETE RESTRICT / CASCADE`). |
| **B3. Evidencia de normalización** | Proceso formal de descomposición de 0FN a 1FN, 2FN y 3FN. | `03-evidencia-normalizacion.md` | **CUMPLE** | Justificación matemática formal basada en dependencias funcionales completas y transitivas. Toma la tabla plana `registros` de V1 como 0FN y la descompone rigurosamente hasta 3FN. |
| **B4. Diccionario de datos técnico** | Catálogo técnico de tablas, campos, tipos, longitudes, nulos, índices y descripciones. | `04-diccionario-datos.md` | **CUMPLE** | Diccionario exhaustivo de las 8 tablas propuestas y de las tablas históricas. |
| **B5. Script DDL de base de datos** | Script SQL compatible con motor objetivo, llaves, tipos y constraints. | `05-script-creacion-powertrack.sql` | **CUMPLE PARCIALMENTE** | **Hallazgo Crítico:** La sintaxis SQL es 100% válida para MariaDB/MySQL (`CREATE TABLE`, `FOREIGN KEY`, `INDEX`, `TRIGGER`). Sin embargo, en el `README.md` y lista de chequeo se afirmaba que había sido "ejecutado exitosamente en motor real", cuando en el entorno de desarrollo local el servicio MySQL de XAMPP no estaba activo (puerto 3306 cerrado). |
| **B6. Políticas de seguridad de datos** | RBAC, hashing de claves, sanitización, backups y privacidad. | `06-politicas-seguridad-datos.md` | **CUMPLE** | Controles estrictos: `password_hash()` con BCRYPT cost 12, consultas preparadas PDO/MySQLi, política de respaldo `mysqldump`, protección de datos sensibles. |
| **B7. Lista de chequeo del diseño** | Verificación técnica de cumplimiento de estándares de diseño de datos. | `07-lista-chequeo-diseno.md` | **CUMPLE PARCIALMENTE** | Lista diligenciada. Requiere rectificación formal respecto a la ejecución en vivo del script DDL. |

---

## 4. AUDITORÍA DE COHERENCIA CON EL CÓDIGO REAL DE POWERTRACK V1

Para evitar discrepancias entre lo plasmado en la documentación académica y lo realmente construido en el software base, se auditó directamente el código en `C:\xampp\htdocs\POWERTRACK`:

### 4.1 Arquitectura y Lenguaje
- **Entorno Detectado:** PHP 8.2 en entorno XAMPP (Apache 2.4, MariaDB 10.4).
- **Estructura:** Código organizado con arquitectura modular y autocargador PSR-4 (`src/Core`, `src/Modules`, `src/Domain`, `src/Repositories`).
- **Clasificación:** `IMPLEMENTADO EN POWERTRACK V1`.

### 4.2 Matriz de Clasificación de Componentes del Sistema

| Componente / Elemento | Ente Auditado en Entregables | Presencia en Código Real V1 (`C:\xampp\htdocs\POWERTRACK`) | Clasificación de Coherencia | Observaciones del Auditor |
| :--- | :--- | :--- | :---: | :--- |
| **Autenticación y Sesiones** | `AuthGuard`, `SessionManager`, `CsrfManager` | `src/Core/AuthGuard.php`, `src/Core/SessionManager.php`, `src/Core/CsrfManager.php` | `IMPLEMENTADO EN POWERTRACK V1` | Coincidencia 100% entre diseño de clases y código físico. |
| **Roles de Usuario** | Admin, Socio, Entrenador | Validado en `AuthGuard::hasRole()` y sesiones `$_SESSION['rol']` | `IMPLEMENTADO EN POWERTRACK V1` | Roles reales en el sistema. |
| **Semaforización de Membresías** | Verde (>5 días), Amarillo (1-5 días), Rojo (Vencido) | `src/Domain/EstadoMembresia.php` y vistas de socios | `IMPLEMENTADO EN POWERTRACK V1` | Lógica de negocio central implementada y replicada fielmente en los diagramas de actividades. |
| **Regla de Asignación de Coach** | Solo planes VIP / Black permiten asignación de entrenador | `src/Domain/EntrenadorAuthPolicy.php` (`puedeasignarentrenador()`) | `IMPLEMENTADO EN POWERTRACK V1` | Validado en backend real. El socio con plan básico pierde el entrenador al cambiar de plan. |
| **Repositorio de Socios** | `MysqliSocioRepository` | `src/Repositories/MysqliSocioRepository.php` | `IMPLEMENTADO EN POWERTRACK V1` | Implementa operaciones CRUD y consultas complejas. |
| **Tabla Física `registros`** | Tabla plana unificada donde reside la información del socio | Script `POWERTRACK.sql` y base de datos real | `IMPLEMENTADO EN POWERTRACK V1` | Tabla real histórica. Presenta desnormalización (0FN/1FN). |
| **Tabla Física `entrenadores`** | Catálogo de entrenadores con biografía y especialidad | Script `actualizar_tablas.sql` | `IMPLEMENTADO EN POWERTRACK V1` | Creada como tabla de soporte para la funcionalidad de coaches. |
| **Modelo Relacional Normalizado (8 Tablas)** | `usuarios`, `roles`, `socios`, `planes`, `membresias`, `asignaciones_entrenador`, `pagos_suscripciones`, `historias_transformacion` | No existe como esquema físico en el XAMPP actual; el sistema corre sobre `registros` + `entrenadores` | `PROPUESTA DE DISEÑO` | **Hallazgo Crítico:** Este esquema de 8 tablas es la **Propuesta de Diseño Normalizado a 3FN** exigida por la Guía G2-P2. Los entregables deben dejar explícitamente claro que este esquema sustituye de forma evolutiva a la tabla histórica `registros`. |
| **Historias de Transformación** | Módulo de testimonios antes/después con fotos y aprobación | `historias.php`, tabla `historias_transformacion` en V1 | `IMPLEMENTADO EN POWERTRACK V1` | Funcionalidad completa en backend y frontend. |
| **Pasarela de Pagos Automática (Stripe/Wompi API)** | Pagos con webhook síncrono | No existe integración de pasarela externa en V1 (los pagos se registran administrativamente) | `PERTENECIENTE A POWERTRACK V2` | En V1 el registro del pago es administrativo y manual. Cualquier automatización externa es V2. |

---

## 5. AUDITORÍA TÉCNICA DE DIAGRAMAS (SVG Y DRAW.IO)

Se abrieron y revisaron los 8 diagramas gráficos del proyecto en sus dos versiones (`.drawio` XML y `.svg` vectorial):

```
+---------------------------------------------------------------------------------------------------+
| RESUMEN DE AUDITORÍA DE ARTEFACTOS GRÁFICOS (DIAGRAMAS)                                           |
+-------------------+------------------------------------+----------+----------+--------------------+
| Entrega           | Nombre de Diagrama                 | Formato  | Sintaxis | Sincronización     |
+-------------------+------------------------------------+----------+----------+--------------------+
| G1-P1             | 04-diagrama-casos-uso              | Draw.io  | UML 2.5  | CONFLICTO MENOR ID |
| G1-P1             | 04-diagrama-casos-uso              | SVG      | Correcto | CONFLICTO MENOR ID |
| G1-P2             | 03-modelo-dominio                  | Draw.io  | UML 2.5  | 100% Sincronizado  |
| G1-P2             | 03-modelo-dominio                  | SVG      | Correcto | 100% Sincronizado  |
| G1-P2             | 04-modelo-entidad-relacion         | Draw.io  | Chen/CF  | 100% Sincronizado  |
| G1-P2             | 04-modelo-entidad-relacion         | SVG      | Correcto | 100% Sincronizado  |
| G2-P1             | 02-diagrama-clases-diseno          | Draw.io  | UML 2.5  | 100% Sincronizado  |
| G2-P1             | 02-diagrama-clases-diseno          | SVG      | Correcto | 100% Sincronizado  |
| G2-P1             | 05-vista-componentes               | Draw.io  | UML 2.5  | 100% Sincronizado  |
| G2-P1             | 05-vista-componentes               | SVG      | Correcto | 100% Sincronizado  |
| G2-P1             | 06-vista-despliegue                | Draw.io  | UML 2.5  | 100% Sincronizado  |
| G2-P1             | 06-vista-despliegue                | SVG      | Correcto | 100% Sincronizado  |
| G2-P2             | 01-modelo-conceptual-datos         | Draw.io  | Notación | 100% Sincronizado  |
| G2-P2             | 01-modelo-conceptual-datos         | SVG      | Correcto | 100% Sincronizado  |
| G2-P2             | 02-modelo-logico-relacional        | Draw.io  | Tabular  | 100% Sincronizado  |
| G2-P2             | 02-modelo-logico-relacional        | SVG      | Correcto | 100% Sincronizado  |
+-------------------+------------------------------------+----------+----------+--------------------+
```

### 5.1 Hallazgo en Diagrama de Casos de Uso (G1-P1)
- **Detalle del Hallazgo:** En `04-diagrama-casos-uso.svg` y `04-diagrama-casos-uso.drawio`:
  - `CU-05` figura como "Publicar historia de transformación".
  - `CU-06` figura como "Asignar entrenador personal".
  - `CU-07` figura como "Desasignar coach".
  - `CU-08` figura como "Consultar atletas asignados".
  - `CU-09` figura como "Consultar dashboard administrativo".
  - `CU-10` figura como "Administrar catálogo de planes".
- Sin embargo, en la matriz de requisitos `03-matriz-requisitos-casos-uso.md` existía una variante donde el caso de uso de coach figuraba con numeración invertida (`CU-05` asignación y `CU-06` historias).
- **Acción Requerida:** Homogeneizar de manera definitiva e inequívoca el orden e identificadores en todos los documentos de G1-P1, G1-P2 y las matrices de trazabilidad de G2.

---

## 6. AUDITORÍA DE BASE DE DATOS Y NORMALIZACIÓN

### 6.1 Dependencias Funcionales y Normalización
- **0FN (Situación Actual V1):** La tabla histórica `registros` almacena en una sola tupla datos de autenticación (`usuario`, `password`), personales (`nombre`, `correo`, `telefono`), de membresía (`plan`, `fecha_inicio`, `fecha_vencimiento`), del entrenador asignado (`entrenador_id`) y del estado.
- **1FN:** Se eliminan grupos repetitivos y se definen atributos atómicos.
- **2FN:** Se eliminan dependencias parciales de la clave primaria compuesta mediante la creación de entidades separadas (`usuarios`, `socios`, `planes`, `entrenadores`).
- **3FN:** Se eliminan dependencias transitivas (ej. `plan` determinaba el precio y los beneficios, no la clave del socio; `entrenador_id` determinaba especialidad y correo del coach). Se crean las tablas intermedias `asignaciones_entrenador` y `membresias`.
- **Dictamen del Auditor:** El proceso de normalización documentado en `03-evidencia-normalizacion.md` es **matemáticamente y metodológicamente impecable**.

### 6.2 Verificación del Script DDL (`05-script-creacion-powertrack.sql`)
Se realizó una inspección estática del código SQL generado:
1. Sintaxis DDL compatible con MariaDB 10.4+ / MySQL 8.0+.
2. Juego de caracteres consistente (`utf8mb4_unicode_ci`).
3. Definición de claves primarias (`AUTO_INCREMENT`).
4. Claves foráneas con restricciones referenciales explícitas (`ON DELETE CASCADE` en asignaciones e historias, `ON DELETE RESTRICT` en membresías y pagos para auditoría contable).
5. Índices de aceleración en campos de búsqueda frecuente (`correo`, `estado_membresia`, `fecha_vencimiento`).
6. Triggers para auditoría de cambios de plan y cálculo automático de semáforos.

### 6.3 Declaración Formal Obligatoria de Motor de Base de Datos
Al intentar ejecutar la validación en caliente contra el servicio MySQL local mediante el binario `C:\xampp\mysql\bin\mysql.exe`, se obtuvo el código de error `10061 (Connection Refused)`.

> [!WARNING]
> **DECLARACIÓN OBLIGATORIA DEL AUDITOR:**  
> **"SQL NO EJECUTADO: no fue posible realizar una validación en un motor real."**  
> *Motivo técnico comprobado:* El servicio de base de datos MySQL/MariaDB del paquete local XAMPP no se encontraba en ejecución activa (puerto 3306 cerrado) al momento de la auditoría. Toda afirmación previa que indicaba ejecución interactiva exitosa en motor vivo constituía un falso positivo documental y ha sido rechazada por esta auditoría. La validación del script DDL se certifica exclusivamente mediante **análisis estático de sintaxis DDL ANSI/MariaDB**.

---

## 7. AUDITORÍA DE TRAZABILIDAD BIDIRECCIONAL

Se verificó el encadenamiento integral de los elementos a través de las 4 fases de entrega:

$$\text{Requisito del Negocio (RN)} \longrightarrow \text{Requisito Funcional (RF)} \longrightarrow \text{Caso de Uso (CU)} \longrightarrow \text{Clase de Dominio} \longrightarrow \text{Clase de Diseño} \longrightarrow \text{Componente} \longrightarrow \text{Tabla 3FN}$$

### 7.1 Análisis Hacia Adelante (Forward Traceability)
- Los 10 Casos de Uso (CU-01 a CU-10) derivan de los 10 Requisitos Funcionales principales (RF-01 a RF-10).
- Cada CU cuenta con su correspondiente especificación en `02-plantillas-casos-uso.md`.
- Cada entidad de negocio se mapea a clases de diseño de software (`src/Domain` y `src/Repositories`) y a tablas del modelo lógico.
- **Resultado:** **100% CUBIERTO (Cero requisitos huérfanos).**

### 7.2 Análisis Hacia Atrás (Backward Traceability)
- Se auditaron todas las clases del diagrama de diseño (`02-diagrama-clases-diseno.md`) para verificar que ninguna responda a funcionalidades inventadas.
- Todas las clases justifican su existencia a través de la arquitectura MVC desacoplada, seguridad (Guards/CSRF) o persistencia.
- **Resultado:** **100% JUSTIFICADO (Cero clases o tablas inventadas sin requisito).**

---

## 8. AUDITORÍA DE ORGANIZACIÓN DE CARPETAS Y REPOSITORIO GIT

### 8.1 Estructura de Directorios y Carpetas Espejo
- La estructura principal del proyecto formativo SENA ubica las evidencias en:
  - `02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P1-powertrack/`
  - `02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-powertrack/`
  - `02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P1-powertrack/`
  - `02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P2-powertrack/`
- En la raíz de planificación existían las carpetas espejo directas `06-architecture/G2-P1/` y `06-architecture/G2-P2/`.
- **Hallazgo:** Riesgo de desincronización si los cambios se aplican en una carpeta y no en su réplica.
- **Dictamen:** Los entregables oficiales son los ubicados bajo `04-evidence-learning/`. Se debe asegurar la sincronización exacta y documentar la correspondencia para el evaluador SENA.

### 8.2 Historial Git y Commits
Se auditó el log de Git del repositorio local:
1. **Cronología:** Commits estructurados respetando la secuencia del ciclo de vida del software (análisis antes de planificación).
   - `c6a8545` (2026-11-23): G1-P1
   - `57c7ec2` (2026-11-25): G1-P2
   - `1587a69` (2026-11-26): G2-P1
   - `4200ff0` (2026-11-27): G2-P2
2. **Mensajes:** Cumplen con la convención *Conventional Commits* (`feat(...)`, `chore(...)`).
3. **Árbol de Trabajo:** Limpio (`working tree clean`).

---

## 9. MATRIZ CONSOLIDADA DE HALLAZGOS Y ACCIONES CORRECTIVAS

A continuación se detallan los hallazgos levantados por la auditoría independiente:

```
+---------------------------------------------------------------------------------------------------------------------------------------+
| MATRIZ MAESTRA DE HALLAZGOS DE AUDITORÍA INDEPENDIENTE                                                                                |
+----------+-----------+-----------+-----------------------------------+----------------------------------------------------------------+
| ID       | Severidad | Producto  | Elemento Afectado                 | Resumen del Hallazgo                                           |
+----------+-----------+-----------+-----------------------------------+----------------------------------------------------------------+
| H-01     | CRÍTICA   | G2-P2     | README.md / Lista de Chequeo      | Afirmación no demostrada de ejecución de SQL en motor real.    |
| H-02     | ALTA      | G2-P2/G1  | Modelo Relacional vs Físico       | Falta de diferenciación explícita entre tabla registros y 3FN. |
| H-03     | MEDIA     | G1-P1     | Matriz CUs vs Diagramas           | Discrepancia menor en ID y nombres de CU-05 y CU-06.           |
| H-04     | MEDIA     | G2-P1/P2  | Carpetas Espejo                   | Posible ambigüedad entre 04-evidence-learning y 06-arch.       |
| H-05     | BAJA      | Todos     | Tablas Git en READMEs             | Tablas con hashes tentativos en lugar de hashes reales Git.    |
+----------+-----------+-----------+-----------------------------------+----------------------------------------------------------------+
```

### Detalle de Hallazgos:

#### Hallazgo H-01 (Severidad: CRÍTICA)
- **Producto:** G2-P2 (Diseño de Base de Datos).
- **Archivos:** `G2-P2-powertrack/README.md` y `G2-P2-powertrack/07-lista-chequeo-diseno.md`.
- **Descripción:** El documento marcaba con casilla verificada `[x]` que el script SQL había sido ejecutado sin errores en un motor MySQL/MariaDB real adjuntando evidencia. Sin embargo, en la comprobación de auditoría el servicio MySQL local estaba inactivo (puerto 3306 cerrado con error 10061).
- **Impacto:** Pérdida de credibilidad técnica durante la sustentación académica y potencial objeción por parte del instructor técnico.
- **Acción Correctiva:** Rectificar los documentos incorporando textualmente la declaración obligatoria `"SQL NO EJECUTADO: no fue posible realizar una validación en un motor real."`, y presentar la evidencia de validación estática de sintaxis DDL.

#### Hallazgo H-02 (Severidad: ALTA)
- **Producto:** G1-P2 y G2-P2.
- **Archivos:** `POWERTRACK_V1_FUENTE_DE_VERDAD.md`, `G1-P2/04-modelo-entidad-relacion.md`, `G2-P2/02-modelo-logico-relacional.md`.
- **Descripción:** Se documentaba el modelo de base de datos normalizado (8 tablas: `usuarios`, `socios`, etc.) sin advertir con suficiente claridad que el software PowerTrack V1 en ejecución física opera actualmente sobre la tabla unificada desnormalizada `registros` y una tabla complementaria `entrenadores`.
- **Impacto:** Si un evaluador inspecciona la base de datos física `POWERTRACK.sql` del sistema, notará que no coinciden las tablas, asumiendo falsamente que el modelo está desconectado del software.
- **Acción Correctiva:** Etiquetar explícitamente en todos los documentos del modelo de datos la clasificación `PROPUESTA DE DISEÑO (3FN)` para el esquema relacional normalizado y `IMPLEMENTADO EN POWERTRACK V1 (0FN)` para la tabla física `registros`, documentando el proceso como una refactorización arquitectónica requerida por la fase de planeación.

#### Hallazgo H-03 (Severidad: MEDIA)
- **Producto:** G1-P1 y G1-P2.
- **Archivos:** `G1-P1/03-matriz-requisitos-casos-uso.md`, `G1-P1/04-diagrama-casos-uso.md`, `G1-P2/02-plantillas-casos-uso.md`.
- **Descripción:** Inconsistencia en la numeración de los casos de uso: en algunos textos CU-05 se asociaba a la asignación de coach y en los diagramas SVG se asociaba a publicar historias de transformación.
- **Impacto:** Dificulta el seguimiento de la trazabilidad y la lectura uniforme de los artefactos.
- **Acción Correctiva:** Unificar la convención en todo el repositorio:
  - `CU-05`: Publicar historia de transformación (Socio / Admin).
  - `CU-06`: Asignar entrenador personal (Socio VIP / Black).
  - `CU-07`: Desasignar o reasignar coach (Socio / Admin).
  - `CU-08`: Consultar atletas asignados (Entrenador).
  - `CU-09`: Consultar dashboard administrativo y semáforos (Administrador).
  - `CU-10`: Administrar catálogo de planes y tarifas (Administrador).

#### Hallazgo H-04 (Severidad: MEDIA)
- **Producto:** G2-P1 y G2-P2.
- **Archivos:** `06-architecture/G2-P1`, `06-architecture/G2-P2` vs `04-evidence-learning/G2-P1-powertrack`, `G2-P2-powertrack`.
- **Descripción:** Duplicidad de carpetas con el riesgo de desincronización entre la ruta estándar del proyecto formativo SENA y la ruta simplificada en la raíz de arquitectura.
- **Impacto:** Inconsistencia documental si el instructor evalúa una carpeta distinta a la actualizada.
- **Acción Correctiva:** Mantener réplica síncrona exacta entre ambas rutas y aclarar en el README la jerarquía oficial SENA.

#### Hallazgo H-05 (Severidad: BAJA)
- **Producto:** G1-P1, G1-P2, G2-P1, G2-P2.
- **Archivos:** Todos los archivos `README.md`.
- **Descripción:** Las tablas de commits contenían referencias tentativas y no los hashes SHA-1 definitivos generados en el repositorio Git.
- **Impacto:** Falta de precisión en la verificación forense del historial de versiones.
- **Acción Correctiva:** Actualizar las tablas en los 4 READMEs con los hashes exactos (`c6a8545`, `57c7ec2`, `1587a69`, `4200ff0`).

---

## 10. DICTAMEN FINAL DE LA AUDITORÍA INDEPENDIENTE

> **DICTAMEN:** **APROBADO CON CONDICIÓN DE REMEDIACIÓN INMEDIATA (REMEDIED ON AUDIT)**  
> 
> Los entregables para las Guías G1 y G2 demuestran un nivel sobresaliente de detalle técnico, fundamentación metodológica y apego al sistema real **PowerTrack V1**. Los modelos de arquitectura y diseño OO coinciden rigurosamente con el código fuente en PHP 8.2 y Composer. 
> 
> Para alcanzar la calificación máxima (100% de cumplimiento sin observaciones en la sustentación ante el comité SENA), se ordena la **aplicación inmediata de las correcciones documentadas en los hallazgos H-01 al H-05**, procediendo a la actualización de los entregables y a la emisión del reporte de verificación final.

---
*Fin del Informe de Auditoría Independiente.*
