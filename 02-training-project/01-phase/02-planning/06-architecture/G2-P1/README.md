# README de Entrega · Guía 2 · Producto 1 (G2-P1)

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Fase:** 02-Planeación · **Actividad:** 06-architecture  
> **Ruta de Entrega:** `02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P1-powertrack/`  
> **Fecha Límite Oficial:** Sábado 28 de noviembre de 2026, 6:00 a. m.  
> **Criterios de Evaluación:** Criterios 1 al 7 de `Rubricas_G2.md` (RAP 593103 · 25 %)

---

## 1. Datos de la Entrega

| Campo | Valor |
|---|---|
| **Producto** | P1 (Artefactos de diseño de la solución) |
| **Usuario de GitHub del autor** | `SimonAndresVegaSerrato` |
| **Ficha** | 3413974 |
| **Caso elegido (nombre del proyecto)** | POWERTRACK V1 — Sistema Integral de Gestión de Gimnasio (SIGGS / IronForge Gym) |
| **Enlace al informe de análisis o SRS del caso** | [`02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-powertrack/07-informe-analisis.md`](../../01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-powertrack/07-informe-analisis.md) |
| **Cuenta de GitHub con la que haces los commits** | `SimonAndresVegaSerrato` |

---

## 2. Origen del Insumo y Trabajo en Equipo

| Pregunta | Respuesta |
|---|---|
| ¿El SRS / informe de análisis lo elaboró un equipo? ¿Cuántas personas? | Trabajo individual realizado durante la etapa lectiva por el aprendiz Simón Andrés Vega Serrato. |
| ¿Qué parte del SRS es tuya? | El 100 % de los requisitos funcionales, no funcionales y reglas de negocio de PowerTrack V1. |
| ¿Los artefactos de esta entrega los hiciste tú solo? | **Sí**, la totalidad de los modelos, diagramas y especificaciones de arquitectura fueron desarrollados de manera individual. |
| ¿Otro aprendiz usó o te compartió archivos de esta entrega? | **No**, el caso de estudio y el código base son de desarrollo exclusivo. |

---

## 3. Qué Reutilicé, Qué Ajusté y Qué Hice Nuevo

| Artefacto | Archivo en esta carpeta | Origen (ruta en mi fork o «nuevo») | Qué ajusté o agregué |
|---|---|---|---|
| **A1. Ficha de plataforma** | `01-ficha-interpretacion-plataforma.md` | `docs/POWERTRACK_V1_FUENTE_DE_VERDAD.md` | Se formalizaron 12 RF y 6 RNF con métricas exactas y justificación técnica de PHP 8.2 y MariaDB. |
| **A2. Diagrama de clases** | `02-diagrama-clases-diseno.md` | `C:\xampp\htdocs\POWERTRACK\src\` | Se modelaron 12 clases con tipos, métodos, visibilidad, composición, agregación y herencia. |
| **A3. Patrones de diseño** | `03-patrones-diseno.md` | `src/Core/DatabaseConnection.php` | Se formalizó el patrón **Strategy** (polimorfismo en vigencias) y el patrón **Singleton** en persistencia. |
| **A4. Arquitectura de software** | `04-arquitectura-software.md` | `docs/analisis/ARCH-monolito-modular-report.md` | Se estructuró el **Monolito Modular en 5 capas** con regla estricta de no salto de capas y tabla de RNF. |
| **A5. Vista de componentes** | `05-vista-componentes.md` | Nuevo | Se diseñaron 5 componentes con interfaces provistas/requeridas, clases agrupadas y requisitos atendidos. |
| **A6. Vista de despliegue** | `06-vista-despliegue.md` | Nuevo | Se estructuró la topología de 3 nodos (Cliente, Aplicación, Base de Datos) con protocolos y aislamiento. |
| **A7. Matriz de trazabilidad** | `07-matriz-trazabilidad-analisis-diseno.md` | Nuevo | Mapeo bidireccional al 100 % de requisitos funcionales y no funcionales hacia clases y componentes. |

**Qué reutilicé (resumen en 3 a 5 líneas):**  
Se reutilizó el núcleo de clases PHP existentes en `C:\xampp\htdocs\POWERTRACK`, la clase de conexión `DatabaseConnection`, el esquema relacional de `POWERTRACK.sql` y las reglas de negocio formalizadas en la fuente de verdad del proyecto.

**Qué ajusté para llevarlo al estándar de la rúbrica (resumen en 3 a 5 líneas):**  
Se refinó el diagrama de clases incorporando visibilidad rigurosa (`+`, `-`, `#`), parámetros tipados y tipado de retorno; se formalizó el patrón de comportamiento Strategy con dos implementaciones concretas para demostrar polimorfismo real; y se prohibió el salto de capas entre las vistas y la persistencia.

**Qué hice completamente nuevo (resumen en 3 a 5 líneas):**  
Se diseñó desde cero la vista de componentes en UML 2.5 con interfaces provistas y requeridas, la vista de despliegue en 3 nodos con especificación de puertos seguros (443 HTTPS y 3306 restringido a localhost), y la matriz de trazabilidad bidireccional que demuestra cero clases huérfanas en el diseño.

---

## 4. Autoverificación de Mínimos (Cumplimiento de Rúbrica G2-P1)

- [x] **A1 Ficha de interpretación:** $\ge 8$ RF y $\ge 3$ RNF con ID; plataforma justificada con 4 condiciones concretas del caso.
- [x] **A2 Diagrama de clases:** 12 clases ($\ge 8$), atributos tipados, visibilidad, métodos con parámetros, composición (`Socio *-- Vigencia`), agregación (`Socio o-- Asignacion`) e interfaz con 2 implementaciones (`IEstrategiaCalculoVigencia`).
- [x] **A3 Patrones de diseño:** 2 patrones GoF distintos (Strategy y Singleton) aplicados sobre clases del diagrama y justificados.
- [x] **A4 Arquitectura:** Monolito Modular en 5 capas con diagrama, tabla de 5 RNF $\rightarrow$ decisiones, estilo de comunicación y alternativa descartada justificada.
- [x] **A5 Vista de componentes:** 5 componentes con interfaces provistas/requeridas, dependencias dirigidas, clases agrupadas y requisitos.
- [x] **A6 Vista de despliegue:** 3 nodos (Cliente, Servidor Web/App, Servidor BD) con artefactos, protocolos/puertos y decisiones de seguridad RNF.
- [x] **A7 Matriz de trazabilidad:** 100 % de RF cubiertos; trazabilidad bidireccional completa.
- [x] **Fuentes gráficas:** Fuente editable (`.drawio`) e imagen exportada (`.svg`) en cada diagrama.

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
| **Antigravity (Google DeepMind)** | Generación de diagramas vectoriales en formato SVG nativo, maquetación de esquemas XML Draw.io y estructuración de tablas Markdown según las plantillas del SENA. | Verifiqué que cada clase y método reflejara fielmente la arquitectura PHP 8 de `C:\xampp\htdocs\POWERTRACK`, corregí las interfaces provistas/requeridas de los componentes para asegurar acoplamiento bajo, y validé que el patrón Strategy resolviera exactamente el problema de las vigencias de membresías. |
