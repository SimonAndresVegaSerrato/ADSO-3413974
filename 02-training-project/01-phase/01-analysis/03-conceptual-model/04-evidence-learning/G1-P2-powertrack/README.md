# README de Entrega · Guía 1 · Producto 2 (G1-P2)

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Fase:** 01-Análisis · **Actividad:** 03-conceptual-model  
> **Ruta de Entrega:** `02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-powertrack/`  
> **Fecha Límite Oficial:** Sábado 28 de noviembre de 2026, 6:00 a. m.  
> **Criterios de Evaluación:** Rúbrica de Producto 2 de `Rubricas_G1.md` (Competencias 220501093 y RAP 592373 / 592375)

---

## 1. Datos de la Entrega

- **Producto:** P2 — Modelo de análisis y verificación.
- **Usuario de GitHub del autor:** `SimonAndresVegaSerrato`
- **Caso de estudio:** POWERTRACK V1 — Sistema Integral de Gestión de Gimnasio (SIGGS / IronForge Gym).
- **Modalidad de trabajo del año:** Individual (con retroalimentación del equipo técnico de la ficha y del instructor).

---

## 2. Qué Reutilicé

| Artefacto | Ruta original en mi proyecto / código fuente | ¿Lo hice solo o en equipo? |
|---|---|:---:|
| **Controlador y Lógica de Actualización de Plan** | `C:\xampp\htdocs\POWERTRACK\php\actualizar_plan.php` | Solo |
| **Lógica de Autenticación y Control Perimetral** | `C:\xampp\htdocs\POWERTRACK\php\login.php` y `registro.php` | Solo |
| **Esquema de Base de Datos Base de MariaDB** | `C:\xampp\htdocs\POWERTRACK\POWERTRACK.sql` | Solo |
| **Vistas Web de Perfil y Dashboard Admin** | `C:\xampp\htdocs\POWERTRACK\php\perfil.php` y `admin.php` | Solo |

---

## 3. Qué Ajusté

| # | Artefacto | Qué cambié y por qué | Criterio que mejora |
|---|---|---|:---:|
| 1 | **Diagramas de Actividades UML** | Se modeló el comportamiento con calles formales por actor, se incorporaron bifurcaciones y uniones concurrentes (`fork`/`join`) en el registro y se definieron guardas exhaustivas en los nodos de decisión para cubrir las reglas de planes y desasignación de coach. | **5.1.a** (Diagramas de actividades rigurosos) |
| 2 | **Modelo de Dominio Conceptual** | Se despojaron las clases de métodos de software y claves foráneas físicas, modelando 8 clases puras del negocio con atributos tipados, una jerarquía de herencia abstracta (`Usuario`) y una clase de asociación (`AsignacionEntrenador`). | **5.1.c** (Modelo de dominio conceptual sin métodos) |
| 3 | **Modelo Entidad-Relación (MER)** | Se formalizó el MER en notación Pata de Gallo, desacoplando la relación N:M mediante la entidad asociativa `ASIGNACIONES_ENTRENADOR` y modelando la entidad débil existencial `HISTORIAS_EXITO`. | **5.1.d** (MER con entidad asociativa y débil) |

---

## 4. Qué Construí Nuevo

- **Plantillas Extendidas de Casos de Uso:** 3 plantillas completas (CU-01, CU-04, CU-06) con precondiciones, flujos de 7 a 9 pasos, alternativas y excepciones documentadas en [`02-plantillas-casos-uso.md`](02-plantillas-casos-uso.md).
- **Prototipos Iniciales y Mockups:** Wireframes estructurados de alta fidelidad lógica para las 3 pantallas críticas en [`05-prototipo-mockup.md`](05-prototipo-mockup.md).
- **Lista de Chequeo y Registro de Ajustes:** 15 criterios verificables aplicados (Anexo B) y registro de 5 hallazgos resueltos con re-verificación (Anexo D) en [`06-lista-chequeo-y-ajustes.md`](06-lista-chequeo-y-ajustes.md).
- **Informe de Análisis Formal:** Documento ejecutivo de síntesis conforme al Anexo E en [`07-informe-analisis.md`](07-informe-analisis.md).
- **Matriz de Trazabilidad Integral (Anexo C):** Trazabilidad horizontal al 100 % entre requisitos, casos de uso, actividades, clases de dominio, entidades del MER y pantallas en [`08-matriz-trazabilidad-anexo-c.md`](08-matriz-trazabilidad-anexo-c.md).
- **Formatos Gráficos Nativos y Vectoriales:** Archivos editables `.drawio` y renders vectoriales `.svg` para el Modelo de Dominio y el Modelo Entidad-Relación.

---

## 5. Artefactos Entregados

- [x] Diagramas de actividades (2 casos de uso críticos con guardas y concurrencia): [`01-diagramas-actividades.md`](01-diagramas-actividades.md)
- [x] Plantillas extendidas de casos de uso (3 plantillas Anexo A): [`02-plantillas-casos-uso.md`](02-plantillas-casos-uso.md)
- [x] Modelo de dominio (especificación y Mermaid): [`03-modelo-dominio.md`](03-modelo-dominio.md)
- [x] Modelo de dominio (fuente editable): [`03-modelo-dominio.drawio`](03-modelo-dominio.drawio)
- [x] Modelo de dominio (imagen vectorial exportada): [`03-modelo-dominio.svg`](03-modelo-dominio.svg)
- [x] Modelo entidad-relación (especificación y Mermaid): [`04-modelo-entidad-relacion.md`](04-modelo-entidad-relacion.md)
- [x] Modelo entidad-relación (fuente editable): [`04-modelo-entidad-relacion.drawio`](04-modelo-entidad-relacion.drawio)
- [x] Modelo entidad-relación (imagen vectorial exportada): [`04-modelo-entidad-relacion.svg`](04-modelo-entidad-relacion.svg)
- [x] Prototipo inicial / Mockups (3 pantallas críticas rotuladas): [`05-prototipo-mockup.md`](05-prototipo-mockup.md)
- [x] Lista de chequeo diligenciada (Anexo B, 15 criterios): [`06-lista-chequeo-y-ajustes.md`](06-lista-chequeo-y-ajustes.md)
- [x] Registro de ajustes (Anexo D, 5 hallazgos con antes/después): [`06-lista-chequeo-y-ajustes.md`](06-lista-chequeo-y-ajustes.md)
- [x] Informe de análisis formal (Anexo E): [`07-informe-analisis.md`](07-informe-analisis.md)
- [x] Matriz de trazabilidad (Anexo C, 100 % de cobertura): [`08-matriz-trazabilidad-anexo-c.md`](08-matriz-trazabilidad-anexo-c.md)

---

## 6. Historial de Commits en el Repositorio

| Hash Git | Fecha | Mensaje Convencional del Commit |
|:---:|:---:|---|
| `c6a8545` | 23/11/2026 | `feat(g1-p1): add analysis plan, characterization, and use case model for PowerTrack V1` |
| `57c7ec2` | 25/11/2026 | `feat(g1-p2): add analysis model, domain classes, MER, and verification checklist for PowerTrack V1` |
| `1587a69` | 26/11/2026 | `feat(g2-p1): add architecture design, OOP class diagram, and components view for PowerTrack V1` |
| `4200ff0` | 27/11/2026 | `feat(g2-p2): add relational data model, normalization evidence, SQL script, and security policies for PowerTrack V1` |

---

## 7. Declaración de Autoría

- [x] Declaro que el ajuste y lo construido nuevo en esta carpeta es **mi trabajo individual**.
- [x] Declaro que lo que tomé de mi proyecto del año o de otras fuentes está identificado en la sección 2.
- [x] Entiendo que el sábado 28 de noviembre de 2026 el instructor me hará **3 preguntas orales** sobre mis productos (una del producto 1, una del producto 2 y una tercera a su elección) y que, si respondo bien menos de 2, el producto sobre el que fallé queda con tope de 50.

Firma: `SimonAndresVegaSerrato` — Noviembre de 2026.

---

## 8. Uso de Inteligencia Artificial

| Herramienta | Para qué la usé | Qué verifiqué o corregí yo |
|---|---|---|
| **Antigravity (Google DeepMind)** | Estructuración de especificaciones Markdown, generación de gráficos vectoriales SVG y formato XML Draw.io. | Comprobé que cada regla de negocio coincidiera exactamente con las clases PHP de `C:\xampp\htdocs\POWERTRACK`, verifiqué la coherencia de las guardas de decisión, revisé las llaves primarias/foráneas y validé que la entidad débil y la entidad asociativa cumplieran la teoría de bases de datos. |

---

## 9. Autocontrol antes del Push

- [x] Todos los artefactos obligatorios existen y cumplen los mínimos exigidos en `Rubricas_G1.md` (Sección 5).
- [x] Se garantiza la separación estricta entre el sistema V1 y las propuestas de V2.
- [x] Los diagramas cuentan con formato editable (`.drawio`) e imagen (`.svg`).
