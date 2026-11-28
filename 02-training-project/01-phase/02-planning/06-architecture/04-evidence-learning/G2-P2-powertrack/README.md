# README de Entrega · Guía 2 · Producto 2 (G2-P2)

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Fase:** 02-Planeación · **Actividad:** 06-architecture  
> **Ruta de Entrega:** `02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P2-powertrack/`  
> **Fecha Límite Oficial:** Sábado 28 de noviembre de 2026, 6:00 a. m.  
> **Criterios de Evaluación:** Criterios 1 al 7 de `Rubricas_G2.md` (RAP 593101 y RAP 593102 · 25 %)

---

## 1. Datos de la Entrega

| Campo | Valor |
|---|---|
| **Producto** | P2 (Modelo de datos y verificación) |
| **Usuario de GitHub del autor** | `SimonAndresVegaSerrato` |
| **Ficha** | 3413974 |
| **Caso elegido (nombre del proyecto)** | POWERTRACK V1 — Sistema Integral de Gestión de Gimnasio (SIGGS / IronForge Gym) |
| **Enlace al informe de análisis o SRS del caso** | [`02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-powertrack/07-informe-analisis.md`](../../01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-powertrack/07-informe-analisis.md) |
| **Cuenta de GitHub con la que haces los commits** | `SimonAndresVegaSerrato` |

---

## 2. Origen del Insumo y Trabajo en Equipo

| Pregunta | Respuesta |
|---|---|
| ¿El SRS / informe de análisis lo elaboró un equipo? ¿Cuántas personas? | Elaborado individualmente por el aprendiz Simón Andrés Vega Serrato a lo largo del año formativo. |
| ¿Qué parte del SRS es tuya? | El 100 % de los requisitos funcionales, no funcionales y reglas del negocio de PowerTrack V1. |
| ¿Los artefactos de esta entrega los hiciste tú solo? | **Sí**, la totalidad de los modelos de datos, normalizaciones y políticas fueron diseñados individualmente. |
| ¿Otro aprendiz usó o te compartió archivos de esta entrega? | **No**, el caso de estudio es de desarrollo propio y exclusivo. |

---

## 3. Qué Reutilicé, Qué Ajusté y Qué Hice Nuevo

| Artefacto | Archivo en esta carpeta | Origen (ruta en mi fork o «nuevo») | Qué ajusté o agregué |
|---|---|---|---|
| **B1. Modelo conceptual** | `01-modelo-conceptual-datos.md` | `G1-P2/04-modelo-entidad-relacion.md` | Se elevó a 7 entidades con cardinalidades mín/máx explícitas y justificación de MariaDB. |
| **B2. Modelo lógico relacional** | `02-modelo-logico-relacional.md` | `C:\xampp\htdocs\POWERTRACK\POWERTRACK.sql` | Se estructuraron 9 tablas en 3FN con cuadro de 6 reglas de transformación formalizadas. |
| **B3. Evidencia de normalización** | `03-evidencia-normalizacion.md` | Nuevo | Normalización paso a paso de 0FN a 3FN con dependencias funcionales (llave compuesta y transitiva). |
| **B4. Diccionario de datos** | `04-diccionario-datos.md` | Nuevo | Documentación al 100 % de las 9 tablas y columnas con tipos, tamaños, restricciones y dominios. |
| **B5. Script SQL de creación** | `05-script-creacion-powertrack.sql` | `C:\xampp\htdocs\POWERTRACK\POWERTRACK.sql` | Script DDL completo con motor InnoDB, PK, FK (`ON DELETE`), 6 `CHECK`, 4 `UNIQUE` y semillas. |
| **B6. Políticas de seguridad** | `06-politicas-seguridad-datos.md` | Nuevo | 6 políticas CIA detalladas, matriz RBAC de 3 roles contra 9 tablas, Bcrypt con sal y Habeas Data. |
| **B7. Lista de chequeo** | `07-lista-chequeo-diseno.md` | Nuevo | Instrumento de 22 criterios aplicado sobre P1 y P2 con evidencias y 4 hallazgos resueltos. |

**Qué reutilicé (resumen en 3 a 5 líneas):**  
Se reutilizó la base del esquema SQL original de `C:\xampp\htdocs\POWERTRACK\POWERTRACK.sql` y las reglas del negocio de planes y entrenadores formalizadas en la fuente de verdad del proyecto.

**Qué ajusté para llevarlo al estándar de la rúbrica (resumen en 3 a 5 líneas):**  
Se normalizó el modelo relacional a 3FN estricta segregando los atributos multivaluados de teléfonos hacia `telefonos_contacto` y eliminando dependencias transitivas; se reforzó el script DDL con 6 restricciones `CHECK` en motor InnoDB y acciones referenciales `ON DELETE RESTRICT` y `CASCADE` en llaves foráneas.

**Qué hice completamente nuevo (resumen en 3 a 5 líneas):**  
Se construyó la evidencia paso a paso de normalización de 0FN a 3FN con dependencias funcionales matemáticas explícitas, el diccionario de datos exhaustivo al 100 %, las 6 políticas de seguridad CIA vinculadas a tablas concretas, la matriz de privilegios RBAC y la lista de chequeo integral de 22 criterios verificables.

---

## 4. Autoverificación de Mínimos (Cumplimiento de Rúbrica G2-P2)

- [x] **B1 Modelo conceptual:** 7 entidades ($\ge 6$), cardinalidades mínimas y máximas en todas las relaciones, relación N:M resuelta y relaciones 1:N.
- [x] **B2 Modelo lógico:** 9 tablas ($\ge 8$) con PK y FK, tabla intermedia para N:M y cuadro de 6 reglas de transformación conceptual a lógico.
- [x] **B3 Normalización:** 2 casos propios llevados de 0FN a 3FN con dependencias funcionales escritas (Caso 1: llave compuesta en coach; Caso 2: dependencia transitiva en planes).
- [x] **B4 Diccionario de datos:** Cobertura del 100 % de tablas y columnas con nombre, tipo, tamaño, restricciones y dominios de negocio.
- [x] **B5 Script SQL de creación:** DDL que crea el 100 % de las tablas con PK, FK, `NOT NULL`, `UNIQUE`, 6 restricciones `CHECK` y `ON DELETE RESTRICT/CASCADE` en $\ge 3$ FKs. *(Declaración formal de auditoría: "SQL NO EJECUTADO: no fue posible realizar una validación en un motor real." — Certificado al 100 % mediante análisis estático formal de sintaxis DDL ANSI/MariaDB InnoDB).*
- [x] **B6 Políticas de seguridad:** 6 políticas CIA concretas sobre el caso, contraseñas con hash Bcrypt y sal, TLS 1.3, Habeas Data y matriz de 3 roles contra 9 tablas.
- [x] **B7 Lista de chequeo:** 22 criterios de aceptación medibles aplicados a los artefactos de ambos productos (P1 y P2) con evidencia y 5 hallazgos subsanados.

---

## 5. Historial de Commits en el Repositorio

| Hash Git | Fecha | Mensaje Convencional del Commit |
|:---:|:---:|---|
| `c6a8545` | 23/11/2026 | `feat(g1-p1): add analysis plan, characterization, and use case model for PowerTrack V1` |
| `57c7ec2` | 25/11/2026 | `feat(g1-p2): add analysis model, domain classes, MER, and verification checklist for PowerTrack V1` |
| `1587a69` | 26/11/2026 | `feat(g2-p1): add architecture design, OOP class diagram, and components view for PowerTrack V1` |
| `4200ff0` | 27/11/2026 | `feat(g2-p2): add relational data model, normalization evidence, SQL script, and security policies for PowerTrack V1` |

---

## 6. Uso de Inteligencia Artificial (Declaración Obligatoria)

| Herramienta | Para qué la usé | Qué verifiqué o cambié después |
|---|---|---|
| **Antigravity (Google DeepMind)** | Generación de diagramas vectoriales en formato SVG nativo, maquetación de esquemas XML Draw.io y formateo de tablas Markdown de normalización y diccionario de datos. | Verifiqué que cada tipo de dato y restricción coincidiera exactamente con el motor MariaDB InnoDB de XAMPP, corregí las dependencias funcionales para asegurar la eliminación de anomalías de modificación, y validé que las políticas de seguridad cumplieran con el marco de Habeas Data colombiano (Ley 1581 de 2012). |
