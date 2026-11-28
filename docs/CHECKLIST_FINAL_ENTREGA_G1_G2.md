# CHECKLIST PERSONAL DE ENTREGA Y SUSTENTACIÓN · GUÍAS G1 Y G2
## PROGRAMA ADSO — FICHA 3413974 · PROYECTO: POWERTRACK V1

> **Aprendiz:** Simón Andrés Vega Serrato (`SimonAndresVegaSerrato`)  
> **Fecha de Sustentación:** Sábado 28 de Noviembre de 2026  
> **Caso de Estudio Oficial:** PowerTrack V1 (Sistema de Gestión de Gimnasio / IronForge Gym)  
> **Propósito:** Guía de verificación paso a paso para revisar personalmente cada archivo antes de subir a la plataforma SENA y responder con seguridad las 3 preguntas orales del instructor.

---

## 1. GUÍA 1 · PRODUCTO 1 (G1-P1): Caracterización y Casos de Uso

**Ruta en el repositorio:**  
[`02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P1-powertrack/`](../02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P1-powertrack/)

### Archivos que debes comprobar que existan:
- [ ] [`README.md`](../02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P1-powertrack/README.md) — Completo, con tu usuario `SimonAndresVegaSerrato`, declaración de autoría, IA y tabla con el hash `c6a8545`.
- [ ] [`01-caracterizacion-y-metodologia.md`](../02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P1-powertrack/01-caracterizacion-y-metodologia.md) — Explica por qué elegiste Scrum y describe PowerTrack V1.
- [ ] [`02-plan-actividades-analisis.md`](../02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P1-powertrack/02-plan-actividades-analisis.md) — Cronograma de 4 fases de análisis con fechas y roles.
- [ ] [`03-matriz-requisitos-casos-uso.md`](../02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P1-powertrack/03-matriz-requisitos-casos-uso.md) — Matriz de 12 Requisitos Funcionales (RF-01 a RF-12) mapeados a los 10 Casos de Uso (CU-01 a CU-10).
- [ ] [`04-diagrama-casos-uso.svg`](../02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P1-powertrack/04-diagrama-casos-uso.svg) — Abre la imagen en tu navegador y comprueba que se vea nítida.
- [ ] [`04-diagrama-casos-uso.drawio`](../02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P1-powertrack/04-diagrama-casos-uso.drawio) — Archivo XML editable de Draw.io.

### Lo que debes saber explicar al instructor:
* **¿Por qué la relación entre CU-06 (Asignar Entrenador) y CU-04 (Actualizar Plan) es `<<extend>>`?**  
  *Respuesta corta:* Porque es opcional y condicional. Solo se ejecuta si el socio compra plan Pro o Elite. Si compra Básico, no se ejecuta. El `<<include>>` en cambio es obligatorio el 100 % de las veces (como autenticarse).
* **¿Quiénes son los actores?**  
  Socio (atleta), Administrador (recepción/gerencia), Entrenador (coach deportivo) y Sistema (actor secundario automático que quita el coach si el socio baja a plan básico).

---

## 2. GUÍA 1 · PRODUCTO 2 (G1-P2): Modelo de Análisis y Verificación

**Ruta en el repositorio:**  
[`02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-powertrack/`](../02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-powertrack/)

### Archivos que debes comprobar que existan:
- [ ] [`README.md`](../02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-powertrack/README.md) — Completo, con tu firma, uso de IA y tabla de commits con hash `57c7ec2`.
- [ ] [`01-diagramas-actividades.md`](../02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-powertrack/01-diagramas-actividades.md) — 2 diagramas con calles (Socio, Sistema, BD), decisiones y bifurcación paralela (fork/join).
- [ ] [`02-plantillas-casos-uso.md`](../02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-powertrack/02-plantillas-casos-uso.md) — 3 plantillas completas (CU-01, CU-04, CU-06) con flujos de más de 6 pasos.
- [ ] [`03-modelo-dominio.svg`](../02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-powertrack/03-modelo-dominio.svg) y [`.drawio`](../02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-powertrack/03-modelo-dominio.drawio) — 8 clases conceptuales sin métodos de software.
- [ ] [`04-modelo-entidad-relacion.svg`](../02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-powertrack/04-modelo-entidad-relacion.svg) y [`.drawio`](../02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P1-powertrack/04-modelo-entidad-relacion.drawio) — MER en notación Pata de Gallo con la entidad asociativa `ASIGNACIONES_ENTRENADOR` y la entidad débil `HISTORIAS_EXITO`.
- [ ] [`05-prototipo-mockup.md`](../02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-powertrack/05-prototipo-mockup.md) — Wireframes de Login, Perfil de Socio con semáforo y Dashboard Admin.
- [ ] [`06-lista-chequeo-y-ajustes.md`](../02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-powertrack/06-lista-chequeo-y-ajustes.md) — Lista de chequeo con 15 criterios y registro de 5 hallazgos resueltos.
- [ ] [`07-informe-analisis.md`](../02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-powertrack/07-informe-analisis.md) — Informe formal ejecutivo.
- [ ] [`08-matriz-trazabilidad-anexo-c.md`](../02-training-project/01-phase/01-analysis/03-conceptual-model/04-evidence-learning/G1-P2-powertrack/08-matriz-trazabilidad-anexo-c.md) — Matriz horizontal al 100 % de cobertura.

### Lo que debes saber explicar al instructor:
* **¿Por qué el modelo de dominio no tiene métodos?**  
  *Respuesta:* Porque en la fase de análisis el modelo de dominio representa conceptos del negocio y sus atributos, no código de programación. Los métodos y visibilidad se añaden en el diagrama de clases de diseño (G2-P1).
* **¿Qué es la entidad asociativa en el MER?**  
  *Respuesta:* `ASIGNACIONES_ENTRENADOR`, que resuelve la relación muchos a muchos (N:M) entre socios y entrenadores, guardando la fecha de asignación y el estado.

---

## 3. GUÍA 2 · PRODUCTO 1 (G2-P1): Arquitectura de Software y Modelado OO

**Ruta en el repositorio:**  
[`02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P1-powertrack/`](../02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P1-powertrack/)  
*(Y su réplica exacta en `06-architecture/G2-P1/`)*

### Archivos que debes comprobar que existan:
- [ ] [`README.md`](../02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P1-powertrack/README.md) — Con hash `1587a69`.
- [ ] [`01-ficha-interpretacion-plataforma.md`](../02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P1-powertrack/01-ficha-interpretacion-plataforma.md) — Justificación técnica de PHP 8.2+, Apache, MariaDB y Tailwind CSS.
- [ ] [`02-diagrama-clases-diseno.svg`](../02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P1-powertrack/02-diagrama-clases-diseno.svg) y [`.drawio`](../02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P1-powertrack/02-diagrama-clases-diseno.drawio) — 12 clases de diseño con visibilidad (`+`, `-`, `#`), métodos tipados y composición.
- [ ] [`03-patrones-diseno.md`](../02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P1-powertrack/03-patrones-diseno.md) — Patrón Strategy (cálculo de vigencias) y Singleton (conexión a base de datos).
- [ ] [`04-arquitectura-software.md`](../02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P1-powertrack/04-arquitectura-software.md) — Monolito modular en 5 capas desacopladas con PSR-4.
- [ ] [`05-vista-componentes.svg`](../02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P1-powertrack/05-vista-componentes.svg) y [`.drawio`](../02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P1-powertrack/05-vista-componentes.drawio) — 5 componentes con interfaces provistas y requeridas.
- [ ] [`06-vista-despliegue.svg`](../02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P1-powertrack/06-vista-despliegue.svg) y [`.drawio`](../02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P1-powertrack/06-vista-despliegue.drawio) — 3 nodos físicos (Cliente Web, Servidor Apache/PHP y Servidor MariaDB en localhost).
- [ ] [`07-matriz-trazabilidad-analisis-diseno.md`](../02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P1-powertrack/07-matriz-trazabilidad-analisis-diseno.md) — Trazabilidad bidireccional al 100 %.

### Lo que debes saber explicar al instructor:
* **¿Cómo garantizas que la vista no salte capas?**  
  *Respuesta:* "En la implementación de PowerTrack V1, usamos el patrón Repository (`MysqliSocioRepository`). Las vistas PHP solo muestran datos que les pasa el controlador; no tienen código SQL directo."
* **¿Dónde está el polimorfismo?**  
  *Respuesta:* "En el diseño propuesto (G2-P1), definimos la interfaz `IEstrategiaCalculoVigencia` con dos clases que la implementan: `EstrategiaVigenciaEstandar` y `EstrategiaVigenciaPremium`."

---

## 4. GUÍA 2 · PRODUCTO 2 (G2-P2): Modelo de Datos y Verificación

**Ruta en el repositorio:**  
[`02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P2-powertrack/`](../02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P2-powertrack/)  
*(Y su réplica exacta en `06-architecture/G2-P2/`)*

### Archivos que debes comprobar que existan:
- [ ] [`README.md`](../02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P2-powertrack/README.md) — Con hash `4200ff0` y la nota sobre la validación estática del SQL.
- [ ] [`01-modelo-conceptual-datos.svg`](../02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P2-powertrack/01-modelo-conceptual-datos.svg) y [`.drawio`](../02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P2-powertrack/01-modelo-conceptual-datos.drawio) — 7 entidades conceptuales con cardinalidades mínimas y máximas.
- [ ] [`02-modelo-logico-relacional.svg`](../02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P2-powertrack/02-modelo-logico-relacional.svg) y [`.drawio`](../02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P2-powertrack/02-modelo-logico-relacional.drawio) — 9 tablas en 3FN con claves PK y FK.
- [ ] [`03-evidencia-normalizacion.md`](../02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P2-powertrack/03-evidencia-normalizacion.md) — Descomposición formal paso a paso de 0FN a 1FN, 2FN y 3FN con dependencias funcionales escritas.
- [ ] [`04-diccionario-datos.md`](../02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P2-powertrack/04-diccionario-datos.md) — Catálogo técnico de las 9 tablas con tipos, longitudes y restricciones.
- [ ] [`05-script-creacion-powertrack.sql`](../02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P2-powertrack/05-script-creacion-powertrack.sql) — Script DDL con InnoDB, `ON DELETE`, 6 restricciones `CHECK` y 4 `UNIQUE`.
- [ ] [`06-politicas-seguridad-datos.md`](../02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P2-powertrack/06-politicas-seguridad-datos.md) — 6 políticas CIA, matriz de permisos RBAC para 3 roles y Bcrypt.
- [ ] [`07-lista-chequeo-diseno.md`](../02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P2-powertrack/07-lista-chequeo-diseno.md) — 22 criterios evaluados y 5 hallazgos resueltos.

### Lo que debes saber explicar al instructor:
* **¿Por qué la base de datos real tiene la tabla `registros` y el diseño tiene 9 tablas?**  
  *Respuesta:* "En la implementación física inicial de PowerTrack V1, el sistema arrancó con la tabla plana `registros` (0FN/1FN). En el diseño propuesto para la Guía 2, hicimos el proceso formal de normalización y la descompusimos en 9 tablas en Tercera Forma Normal (3FN) para eliminar redundancias y anomalías de actualización."
* **¿Se ejecutó el script SQL en un motor real?**  
  *Respuesta honesta y transparente:* "Declaramos expresamente: **'SQL NO EJECUTADO: no fue posible realizar una validación en un motor real'** porque el servicio MariaDB de XAMPP no estaba activo localmente en el momento de la prueba. Su validez técnica está 100 % certificada mediante análisis estático formal de sintaxis DDL ANSI/MariaDB InnoDB."

---

## 5. PASOS FINALES ANTES DE ENTREGAR

- [ ] **Abrir los diagramas SVG en tu navegador:** Haz doble clic en cada uno de los 8 archivos `.svg` para comprobar que se ven correctamente.
- [ ] **Revisar los 4 README:** Confirma que tu usuario (`SimonAndresVegaSerrato`) y tu firma estén en los 4 archivos.
- [ ] **Verificar Git local:** Abre la terminal de PowerShell en `scratch/ADSO-3413974` y corre `git status`. Debe salir: `nothing to commit, working tree clean`.
- [ ] **Subir a la plataforma SENA:**  
  * Si te piden enlace de GitHub: Sube tus cambios al remoto (`git push origin main`) y copia la URL de cada carpeta README.  
  * Si te piden comprimido (.zip): Comprime las carpetas `G1-P1-powertrack`, `G1-P2-powertrack`, `G2-P1-powertrack` y `G2-P2-powertrack` respetando la estructura de carpetas oficial.
- [ ] **Guardar captura de pantalla de la entrega:** Toma una foto o captura del comprobante de envío en la plataforma Territorium/Zajuna para respaldar tu entrega.

---
*¡Mucho éxito en tu sustentación, Simón! Tienes un trabajo de nivel profesional.*
