# Lista de Chequeo y Registro de Ajustes · PowerTrack V1

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Fase:** 01-Análisis · **Actividad:** 03-conceptual-model  
> **Producto:** G1-P2 — Modelo de análisis y verificación  
> **Instrumento:** Anexo B (Lista de Chequeo) y Anexo D (Registro de Ajustes) de `Plantillas_G1.md`

---

## 1. Anexo B: Lista de Chequeo Diligenciada (15 Criterios Verificables)

A continuación se presenta la evaluación formal de calidad y consistencia técnica aplicada sobre los modelos de análisis de PowerTrack V1. Cada criterio se evalúa de forma binaria (CUMPLE: Sí / No) y se respalda con evidencia documental y técnica verificable.

| # | Dimensión Evaluada | Criterio de Aceptación Verificable | Tipo | Cumple | Evidencia Técnica Documental |
|---|---|---|:---:|:---:|---|
| 1 | **Cobertura Funcional** | El 100 % de los requisitos funcionales del SRS están mapeados a al menos un caso de uso formal. | Cobertura | **SÍ** | Matriz en `G1-P1/03-matriz-requisitos-casos-uso.md`, cubre RF-01 a RF-12 hacia 10 casos de uso. |
| 2 | **Trazabilidad Modelo** | Cada caso de uso modelado se vincula de manera unívoca a una clase de dominio conceptual y a una entidad del MER. | Trazabilidad | **SÍ** | Matriz de trazabilidad integral en `08-matriz-trazabilidad-anexo-c.md`. |
| 3 | **Trazabilidad Interfaz** | Los casos de uso críticos (CU-01, CU-04, CU-09) cuentan con un prototipo de interfaz rotulado que los atiende. | Trazabilidad | **SÍ** | Pantallas 1, 2 y 3 rotuladas explícitamente en `05-prototipo-mockup.md`. |
| 4 | **Casos de Uso UML** | Los nombres de los casos de uso siguen el estándar verbo en infinitivo + objeto y representan metas de usuario. | Notación | **SÍ** | Verificado en `04-diagrama-casos-uso.md` (p. ej., "Registrar nuevo socio", "Actualizar plan de membresía"). |
| 5 | **Relaciones Casos Uso** | Las relaciones `<<include>>` representan ejecuciones obligatorias y `<<extend>>` condiciones opcionales con punto de extensión. | Consistencia | **SÍ** | CU-04 incluye obligatoriamente CU-03; CU-04 extiende opcionalmente a CU-05 (Asignar entrenador) con punto de extensión `[Plan Pro o Elite]`. |
| 6 | **Frontera y Actores** | Los actores se ubican fuera de la frontera del sistema y no interactúan directamente entre sí mediante asociaciones. | Notación | **SÍ** | Verificado en `04-diagrama-casos-uso.drawio` y `.svg`; actores Socio, Entrenador y Admin fuera del límite. |
| 7 | **Diagrama Actividades** | Los diagramas de actividades contienen inicio, fin, calles por actor y guardas entre corchetes en todas las salidas de decisión. | Estructura | **SÍ** | CU-01 y CU-04 en `01-diagramas-actividades.md` contienen calles para Socio, Sistema y BD con guardas `[Válido]`/`[Inválido]`. |
| 8 | **Concurrencia en Actividades**| El diagrama de actividades modela procesos concurrentes mediante barras de sincronización (fork / join). | Comportamiento| **SÍ** | CU-01 implementa `fork` para bifurcar la inserción del expediente de socio y la generación de la sesión perimetral, uniéndose con `join`. |
| 9 | **Plantillas Extendidas** | Las plantillas de casos de uso contienen precondiciones, flujo principal $\ge 6$ pasos, flujos alternos y excepciones. | Especificación | **SÍ** | CU-01, CU-04 y CU-06 en `02-plantillas-casos-uso.md` cumplen con 7 a 9 pasos y al menos 2 flujos de desvío cada una. |
| 10 | **Modelo de Dominio** | El modelo de dominio conceptual define al menos 8 clases sin métodos ni claves foráneas físicas. | Abstracción | **SÍ** | 8 clases documentadas en `03-modelo-dominio.md` con atributos de negocio puros y sin firmas de funciones de software. |
| 11 | **Generalización Dominio**| El modelo conceptual utiliza herencia formal entre una superclase abstracta y sus roles especializados. | Arquitectura | **SÍ** | `Usuario` como superclase generalizadora de `Socio`, `Entrenador` y `Administrador`. |
| 12 | **Clase de Asociación** | La relación temporal y variable entre socio y entrenador está resuelta mediante una clase de asociación. | Modelado | **SÍ** | Clase `AsignacionEntrenador` vinculada a la relación de entrenamiento en `03-modelo-dominio.md` y `.drawio`. |
| 13 | **Modelo Entidad-Relación** | El MER incluye al menos 6 entidades con llaves primarias, cardinalidades mínimas y máximas, y participación declarada. | Integridad | **SÍ** | 6 entidades especificadas en `04-modelo-entidad-relacion.md` bajo notación Pata de Gallo. |
| 14 | **Resolución N:M en MER** | Las relaciones N:M se descomponen en tablas asociativas intermedias con atributos propios de auditoría. | Normalización | **SÍ** | Entidad asociativa `ASIGNACIONES_ENTRENADOR` con `id_asignacion`, `fecha_asignacion`, `fecha_finalizacion` y `estado`. |
| 15 | **Entidad Débil** | Se formaliza la dependencia de existencia de entidades que no tienen ciclo de vida autónomo sin su entidad padre. | Semántica BD | **SÍ** | `HISTORIAS_EXITO` depende enteramente de la existencia de `SOCIOS` mediante clave foránea obligatoria. |

---

## 2. Anexo D: Registro de Ajustes (5 Hallazgos Críticos Resueltos)

A continuación se documentan los 5 hallazgos encontrados durante la auditoría inicial de los artefactos previos de PowerTrack V1, detallando el estado antes de la auditoría, la corrección efectuada y el resultado de la re-verificación.

### Hallazgo 1: Confusión entre Casos de Uso del Negocio y Operaciones CRUD de Base de Datos
- **Artefacto Afectado:** Diagrama de Casos de Uso y Especificación Funcional.
- **Antes del Ajuste:** Se tenían definidos casos de uso atómicos e hiper-fragmentados como "Hacer clic en guardar", "Insertar registro en SQL" y "Validar campos de texto", lo que violaba la semántica UML de casos de uso como metas de usuario.
- **Ajuste Realizado:** Se consolidaron las operaciones en casos de uso de nivel de objetivo ("CU-01: Registrar nuevo socio" y "CU-04: Actualizar plan de membresía"), desplazando las validaciones internas a pasos del flujo y a reglas de negocio del sistema.
- **Segunda Verificación:** Criterios 4 y 5 de la lista de chequeo evaluados con calificación **CUMPLE (100 %)**.

### Hallazgo 2: Relaciones de Dependencia `<<include>>` con Dirección Invertida
- **Artefacto Afectado:** Diagrama de Casos de Uso nativo.
- **Antes del Ajuste:** La flecha de la relación `<<include>>` apuntaba erróneamente desde el caso de uso incluido hacia el caso base, indicando de forma equívoca que la funcionalidad secundaria iniciaba a la primaria.
- **Ajuste Realizado:** Se reorientó la dependencia UML 2.5: el caso base `CU-04 (Actualizar plan)` apunta mediante línea punteada y flecha abierta con estereotipo `<<include>>` hacia `CU-03 (Consultar estado y semáforo)`, justificando que la consulta de vigencia es indispensable antes del cambio.
- **Segunda Verificación:** Criterio 5 evaluado y aprobado en `04-diagrama-casos-uso.md`.

### Hallazgo 3: Guardas Incompletas en Nodos de Decisión de Actividades
- **Artefacto Afectado:** Diagrama de Actividades de Actualización de Plan.
- **Antes del Ajuste:** El rombo de decisión que evaluaba el tipo de plan solo contemplaba la rama `[Si es Pro/Elite -> Asignar Coach]`, dejando la alternativa `Basic` en un vacío conceptual sin salida modelada.
- **Ajuste Realizado:** Se implementaron guardas exhaustivas y mutuamente excluyentes: `[Plan Pro o Elite]` conduce al subflujo de selección y vinculación de coach; `[Plan Basic o 15 Días]` bifurca hacia la revocación inmediata de asignaciones activas (RN-02).
- **Segunda Verificación:** Criterio 7 evaluado y verificado en `01-diagramas-actividades.md`.

### Hallazgo 4: Presencia de Métodos de Software en el Modelo de Dominio Conceptual
- **Artefacto Afectado:** Modelo de Dominio.
- **Antes del Ajuste:** El diagrama de dominio contenía métodos de implementación orientados a objetos como `registrarUsuario()`, `login()`, `actualizarEnBD()`, confundiéndolo con un diagrama de clases de diseño.
- **Ajuste Realizado:** Se eliminó la sección de operaciones/métodos de todas las clases conceptuales, preservando exclusivamente los nombres de las clases de negocio, sus atributos tipados puros y sus multiplicidades de asociación, agregando la generalización abstracta y la clase de asociación `AsignacionEntrenador`.
- **Segunda Verificación:** Criterios 10 y 12 evaluados con calificación **CUMPLE (100 %)**.

### Hallazgo 5: Relación N:M sin Atributos de Control Histórico en el MER
- **Artefacto Afectado:** Modelo Entidad-Relación y Tablas Relacionales.
- **Antes del Ajuste:** La relación entre socios y entrenadores se planteaba como una tabla puente básica con solo dos llaves foráneas (`id_socio`, `id_entrenador`), impidiendo auditar cuándo comenzó la asesoría y cuándo finalizó.
- **Ajuste Realizado:** Se transformó la tabla puente en una entidad asociativa formalizada (`ASIGNACIONES_ENTRENADOR`) dotada de clave primaria propia (`id_asignacion`), fechas de inicio y fin, estado (`activa`/`finalizada`) y campo de observaciones para trazabilidad de auditoría.
- **Segunda Verificación:** Criterio 14 evaluado y verificado en `04-modelo-entidad-relacion.md`.
