# PLAN DE ACTIVIDADES Y CRONOGRAMA DE ANÁLISIS

> **Guía 1 · Producto 1 (G1-P1) · Artefacto (c)**  
> **Programa:** Análisis y Desarrollo de Software (ADSO) · Ficha 3413974  
> **Proyecto:** POWERTRACK V1 (SIGGS / IronForge Gym)  
> **Autor:** Simón Andrés Vega Serrato (GitHub: `SimonAndresVegaSerrato`)  
> **Criterio Rúbrica:** C2 (RAP 592375 · Peso 20 %)

---

## 1. Estructura y Planificación de Actividades de Análisis

En concordancia con la metodología **Scrum** seleccionada para el proyecto **POWERTRACK V1**, la fase de análisis se organizó en actividades estructuradas dentro de un ciclo iterativo de descubrimiento y refinamiento técnico. Cada actividad cuenta con un responsable unívoco, fecha programada, prioridad, criterios de aceptación y entregable verificable.

| # | Actividad de Análisis | Responsable | Fecha Inicio | Fecha Fin | Entregable Verificable | Criterio de Aceptación / Definición de Terminado |
|---|---|---|:---:|:---:|---|---|
| **ACT-01** | **Levantamiento y Elicitación de Requisitos del Gimnasio** | Simón Vega (Analista / Dev) | 21/Oct/2026 | 24/Oct/2026 | Documento de Especificación de Requisitos de Software (SRS V1) con 12 RF y 6 RNF. | Validación presencial con el personal de *IronForge Gym*; requisitos clasificados y libres de ambigüedad. |
| **ACT-02** | **Caracterización de Procesos y Reglas de Membresías** | Simón Vega (Analista) | 25/Oct/2026 | 28/Oct/2026 | Matriz de Reglas de Negocio (RN-01 a RN-06) y jerarquía de planes. | Regla de exclusión de entrenador en planes básicos formalizada y aprobada por el cliente. |
| **ACT-03** | **Modelado Funcional de Casos de Uso del Sistema** | Simón Vega (Arquitecto / Analista) | 29/Oct/2026 | 02/Nov/2026 | Diagrama de Casos de Uso UML (10 CUs, 3 actores, relaciones «include» y «extend») en formato editable e imagen. | Cumplimiento del estándar UML 2.5; ausencia de dependencias circulares y frontera del sistema explícita. |
| **ACT-04** | **Construcción de la Matriz de Trazabilidad de Requisitos** | Simón Vega (Analista) | 03/Nov/2026 | 05/Nov/2026 | Matriz Requisito Funcional $\rightarrow$ Caso de Uso con 100 % de cobertura. | Cada uno de los 12 RF del SRS mapeado a un CU operativo; justificación de RNF asociados. |
| **ACT-05** | **Especificación Detallada de Plantillas de Casos de Uso Críticos** | Simón Vega (Analista) | 06/Nov/2026 | 09/Nov/2026 | 3 Plantillas Extendidas de Casos de Uso (CU-01, CU-04, CU-06) con flujos alternos y excepciones. | Cada plantilla contiene mínimo 6 pasos en flujo principal, 1 flujo alterno válido y 1 excepción de falla. |
| **ACT-06** | **Diseño de Flujos Operativos y Diagramas de Actividades** | Simón Vega (Diseñador / Analista) | 10/Nov/2026 | 13/Nov/2026 | 2 Diagramas de Actividades UML con calles por actor, decisiones y guardas booleanas completas. | Ramas alternas sincronizadas fielmente con las plantillas extendidas de casos de uso. |
| **ACT-07** | **Modelado Conceptual de Dominio y Entidad-Relación (MER)** | Simón Vega (Especialista Datos) | 14/Nov/2026 | 17/Nov/2026 | Modelo de Dominio (8 clases conceptuales) y MER en notación Chen / Pata de Gallo (6 entidades normalizadas). | Representación de entidades asociativas para relaciones N:M y multiplicidades completas sin atributos huérfanos. |
| **ACT-08** | **Auditoría, Inspección y Verificación con Lista de Chequeo** | Simón Vega (Auditor QA) | 18/Nov/2026 | 21/Nov/2026 | Lista de Chequeo diligenciada con 15 criterios objetivos y Registro de Ajustes de 5 hallazgos corregidos. | Doble verificación ejecutada; 100 % de hallazgos críticos solventados antes de la congelación del análisis. |

---

## 2. Coherencia Metodológica del Plan

El plan de 8 actividades responde estrictamente a la cadencia de **Scrum**:
- Las actividades **ACT-01 a ACT-04** constituyen el *Sprint 1 de Análisis (Definición de Alcance y Casos de Uso)*, entregando el producto 1 (G1-P1).
- Las actividades **ACT-05 a ACT-08** conforman el *Sprint 2 de Análisis (Modelado Detallado y Verificación)*, entregando el producto 2 (G1-P2).
- Cada actividad produce un artefacto auditable en el repositorio con trazabilidad bidireccional directa hacia el código implementado en `C:\xampp\htdocs\POWERTRACK`.
