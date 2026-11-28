# README de Entrega · Guía 1 · Producto 1 (G1-P1)

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Fase:** 01-Análisis · **Actividad:** 03-conceptual-model  
> **Ruta de Entrega:** `02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P1-powertrack/`  
> **Fecha Límite Oficial:** Sábado 28 de noviembre de 2026, 6:00 a. m.  
> **Criterios de Evaluación:** C1 a C5 de `Rubricas_G1.md` (Competencia 220501093)

---

## 1. Datos de la Entrega

- **Producto:** P1 — Plan de análisis y casos de uso.
- **Usuario de GitHub del autor:** `SimonAndresVegaSerrato`
- **Caso de estudio:** POWERTRACK V1 — Sistema Integral de Gestión de Gimnasio (SIGGS / IronForge Gym).
- **Trabajo en equipo del año:** Individual (con retroalimentación del equipo formativo y del instructor técnico de la ficha).

---

## 2. Qué Reutilicé

| Artefacto | Ruta original en mi proyecto / fork | ¿Lo hice solo o en equipo? |
|---|---|:---:|
| **Tablero Kanban y Flujo Operativo** | `evidencia-ga1-trello-powertrack/Informe_Tecnico_TIC_Gestion_Agil_Trello.html` | Solo |
| **Especificación de Reglas de Negocio V1** | `C:\xampp\htdocs\POWERTRACK\docs\analisis\ARCH-monolito-modular-report.md` | Solo |
| **Gobernanza y Reglas de Desarrollo** | `C:\xampp\htdocs\POWERTRACK\AGENTS.md — POWERTRACK.md` | Solo |
| **Esquema de Base de Datos Base** | `C:\xampp\htdocs\POWERTRACK\POWERTRACK.sql` | Solo |

---

## 3. Qué Ajusté

| # | Artefacto | Qué cambié y por qué | Criterio que mejora |
|---|---|---|:---:|
| 1 | **Matriz Requisito $\rightarrow$ Caso de Uso** | Se consolidaron los 12 requisitos funcionales y 6 requisitos no funcionales dispersos del código y la documentación en una matriz unificada con 100 % de cobertura hacia 10 casos de uso formalizados. | **C3** (Interpreta informe de requisitos, RAP 592373) |
| 2 | **Diagrama de Casos de Uso UML** | Se rediseñó el modelo funcional erradicando dependencias circulares, situando los 3 actores fuera de la frontera del sistema y justificando matemáticamente las relaciones `<<include>>` (obligatorias) y `<<extend>>` (con puntos de extensión explícitos). | **C4** (Elabora diagramas de casos de uso UML, RAP 592373) |
| 3 | **Caracterización y Comparación Metodológica** | Se estructuró la evaluación multidimensional de 4 características del proyecto (tipo, equipo, estabilidad, disponibilidad) y se contrastaron 4 metodologías (RUP, Scrum, XP, RAD) justificando la selección de Scrum. | **C1 y C2** (Identifica y establece actividades de análisis, RAP 592375) |

---

## 4. Qué Construí Nuevo

- **Documento Maestro de Contexto:** `docs/POWERTRACK_V1_FUENTE_DE_VERDAD.md` consolidando el alcance, actores, procesos, reglas de negocio y restricciones técnicas reales de PowerTrack V1 frente a propuestas de V2.
- **Plan de Actividades de Análisis:** Cronograma de 8 actividades secuenciales con fecha, responsable y entregable según el marco Scrum.
- **Fuentes Gráficas del Diagrama de Casos de Uso:** Archivo XML nativo editable para Draw.io (`04-diagrama-casos-uso.drawio`) y renderizado vectorial de alta resolución (`04-diagrama-casos-uso.svg`).

---

## 5. Artefactos Entregados

- [x] Caracterización de la solución: [`01-caracterizacion-y-metodologia.md`](01-caracterizacion-y-metodologia.md)
- [x] Comparación de metodologías y selección justificada: [`01-caracterizacion-y-metodologia.md`](01-caracterizacion-y-metodologia.md)
- [x] Plan de actividades, cronograma y entregables: [`02-plan-actividades-analisis.md`](02-plan-actividades-analisis.md)
- [x] Diagrama de casos de uso (especificación y Mermaid): [`04-diagrama-casos-uso.md`](04-diagrama-casos-uso.md)
- [x] Diagrama de casos de uso (fuente editable): [`04-diagrama-casos-uso.drawio`](04-diagrama-casos-uso.drawio)
- [x] Diagrama de casos de uso (imagen vectorial exportada): [`04-diagrama-casos-uso.svg`](04-diagrama-casos-uso.svg)
- [x] Matriz requisito $\rightarrow$ caso de uso (100 % cobertura): [`03-matriz-requisitos-casos-uso.md`](03-matriz-requisitos-casos-uso.md)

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
| **Antigravity (Google DeepMind)** | Auditoría profunda de requisitos, maquetación de esquemas Markdown y estructuración de archivos XML Draw.io y SVG. | Verifiqué que cada caso de uso coincidiera con el código PHP real de `C:\xampp\htdocs\POWERTRACK`, corregí las multiplicidades y relaciones `<<include>>` / `<<extend>>` conforme al estándar UML 2.5 y validé que no se mezclaran funcionalidades de V2. |

---

## 9. Autocontrol antes del Push

- [x] Todos los artefactos obligatorios existen y cumplen los mínimos exigidos en `Rubricas_G1.md`.
- [x] Se garantiza la separación estricta entre el sistema V1 y las propuestas de V2.
- [x] Los diagramas cuentan con formato editable (`.drawio`) e imagen (`.svg`).
