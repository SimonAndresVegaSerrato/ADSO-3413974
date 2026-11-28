# CARACTERIZACIÓN DE LA SOLUCIÓN Y COMPARACIÓN DE METODOLOGÍAS

> **Guía 1 · Producto 1 (G1-P1) · Artefactos (a) y (b)**  
> **Programa:** Análisis y Desarrollo de Software (ADSO) · Ficha 3413974  
> **Proyecto:** POWERTRACK V1 (SIGGS / IronForge Gym)  
> **Autor:** Simón Andrés Vega Serrato (GitHub: `SimonAndresVegaSerrato`)  
> **Criterio Rúbrica:** C1 (RAP 592375 · Peso 15 %)

---

## 1. Caracterización de la Solución de Software (Artefacto a)

La caracterización del proyecto **POWERTRACK V1 (Sistema Integral de Gestión de Gimnasio - SIGGS)** se fundamenta en cuatro dimensiones críticas del contexto real del desarrollo:

| Dimensión de Caracterización | Evaluación y Contexto Real en PowerTrack V1 | Impacto en la Ingeniería del Proyecto |
|---|---|---|
| **1. Tipo de Proyecto** | Aplicación web transaccional y de gestión operativa (*B2B / B2C gym management*). Requiere autenticación de múltiples perfiles (`admin`, `entrenador`, `miembro`), renderizado de interfaces responsivas de autoservicio y control estricto de transacciones relacionales (vigencias, estados, cobros y asignaciones). | Demanda una arquitectura desacoplada y robusta (Monolito Modular en capas) con alta integridad de datos en el motor relacional. |
| **2. Tamaño del Equipo de Desarrollo** | Equipo pequeño / individual (1 desarrollador principal en el marco formativo SENA, con retroalimentación periódica del instructor técnico y el dueño del gimnasio). | Exige metodologías con baja sobrecarga burocrática, artefactos ágiles y automatización de pruebas para maximizar la productividad sin fricción documental innecesaria. |
| **3. Estabilidad de los Requisitos** | Moderada a dinámica. El núcleo de negocio (registro, membresías y reglas de entrenador) es estable, pero las reglas operativas (tarifas, promociones de pases temporales, métricas de retención e historias de comunidad) evolucionan según la respuesta del cliente. | Requiere un enfoque iterativo e incremental que permita entregas tempranas y ajustes basados en feedback real sin reescribir el sistema completo. |
| **4. Disponibilidad del Cliente / Stakeholder** | Alta disponibilidad local. El personal administrativo y los entrenadores de *IronForge Gym* interactúan continuamente en el entorno operativo, facilitando sesiones de demostración y validación presencial periódicas. | Permite validar prototipos y flujos de usuario cada 1 o 2 semanas, garantizando que los criterios de aceptación se ajusten con precisión al flujo de caja y mostrador. |

---

## 2. Comparación y Selección de Metodologías de Desarrollo (Artefacto b)

Se realiza la evaluación técnica comparativa de cuatro metodologías paradigmáticas de la industria del software (**RUP, Scrum, XP y RAD**), contrastadas contra las características diagnosticadas de PowerTrack V1:

| Criterio de Selección | Metodología RUP (*Rational Unified Process*) | Metodología Scrum (Ágil / Iterativo) | Metodología XP (*Extreme Programming*) | Metodología RAD (*Rapid Application Development*) |
|---|---|---|---|---|
| **Orientación y Filosofía** | Predictiva, orientada a procesos formales y arquitectura pesada por fases. | Adaptativa, orientada a valor de negocio, roles definidos y entregas incrementales en Sprints. | Ágil, altamente técnica, orientada a prácticas de ingeniería (TDD, pair programming, refactor continuo). | Predictiva-ágil, orientada a velocidad extrema de prototipado rápido con herramientas CASE. |
| **Idoneidad según Tamaño de Equipo** | Deficiente para equipos de 1 a 3 personas; genera burocracia documental excesiva. | **Óptima.** Se adapta perfectamente a equipos pequeños mediante roles claros y ceremonias breves. | Buena, pero requiere parejas de programación continuas (difícil para un solo desarrollador). | Regular; exige especialistas dedicados por módulo en fases comprimidas de diseño. |
| **Gestión de Requisitos Dinámicos** | Rígida; el control de cambios exige formalismos de comités de arquitectura (CCB). | **Excelente.** El Product Backlog se refina continuamente y las prioridades se ajustan Sprint a Sprint. | **Excelente.** Admite cambios de historias de usuario en cada iteración semanal. | Moderada; los cambios drásticos en fases tardías rompen los prototipos rápidos. |
| **Trazabilidad y Control de Calidad** | Exhaustiva y formal, pero con riesgo de validar el software de forma tardía. | **Alta.** Validación continua en revisiones de Sprint (Sprint Review) y criterios de *Definition of Done*. | **Excepcional.** Pruebas automatizadas unitarias obligatorias antes de codificar (TDD). | Baja; suele sacrificar la modularidad interna en favor de la rapidez de visualización. |
| **Alineación con el Cliente** | Esporádica; se concentra en hitos contractuales al final de cada fase. | **Constante y directa.** El cliente actúa como Product Owner validando incrementos funcionales. | Continua; cliente en sitio (*On-site Customer*) colaborando día a día. | Intensiva en talleres de diseño JAD (*Joint Application Development*), pero discontinua después. |

---

## 3. Justificación de la Metodología Seleccionada

### Metodología Elegida: **Scrum con Prácticas de Ingeniería Ágil**

A partir del análisis comparativo y de las cuatro características concretas de **PowerTrack V1**, se selecciona **Scrum** complementado con prácticas técnicas de **Refactorización Continua y Pruebas Unitarias**:

1. **Alineación con el tamaño del equipo:** Scrum permite gestionar el desarrollo mediante un tablero Kanban digital (Trello/GitHub Projects) sin la sobrecarga documental de RUP, organizando el esfuerzo en sprints de 2 semanas con listas de tareas manejables.
2. **Capacidad de respuesta ante cambios de membresía:** La jerarquía de planes (`Basic`, `Pro`, `Elite`, `Day Pass`, `15 Días`) y las reglas de asignación de entrenadores se validaron progresivamente; Scrum permitió lanzar primero el MVP de autenticación y socios, y posteriormente incorporar las historias de transformación física y el dashboard administrativo.
3. **Integración con la alta disponibilidad del cliente:** La presencia del personal de *IronForge Gym* encaja de manera natural con las reuniones de revisión de Sprint (*Sprint Reviews*), permitiendo probar en vivo el cálculo de vigencias y los filtros del dashboard.
4. **Descarte fundado de alternativas:**
   - Se descartó **RUP** porque la generación de más de 30 artefactos formales es inviable y contraproducente para un sistema de gimnasio con un desarrollador principal.
   - Se descartó **XP puro** porque la exigencia de programación en parejas (*Pair Programming*) no se ajusta al esquema de trabajo individual del aprendiz en la ficha.
   - Se descartó **RAD** debido a que genera deuda técnica prematura y acoplamiento en base de datos, vicios que precisamente se corrigieron en PowerTrack V1 al estructurar el Monolito Modular en 5 capas.
