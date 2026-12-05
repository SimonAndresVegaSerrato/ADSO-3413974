# G3 · Propuesta técnica · README de entrega

## 1. Identificación

| Campo | Valor |
|---|---|
| Producto | P2 Propuesta técnica y validación (`RAP 593062` y `RAP 593061`) |
| Usuario de GitHub del autor | `@SimonAndresVegaSerrato` |
| Ficha | 3413974 |
| Variante del escenario asignada (A, B, C o D) | B (`120` usuarios totales, `30` concurrentes, `2` sedes, `99,5 %` disponibilidad, tope `$70.000.000`) |
| Caso de estudio (nombre del proyecto de mi fork) | PowerTrack V1 (SIGGS / IronForge Gym) |
| Fecha de la última actualización | 2026-12-05 |
| Plazo de entrega | A más tardar el sábado 5 de diciembre de 2026 a las 6:00 a. m. |

## 2. Qué reutilicé de mi trabajo del año

| Artefacto de este producto | Archivo de origen en mi fork (ruta) | Cómo lo reutilicé |
|---|---|---|
| B3. Diagrama de arquitectura y despliegue | `02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P1-powertrack/06-vista-despliegue.drawio` | Reutilicé la topología de 3 nodos de PowerTrack V1 (Cliente, Apache/PHP 5 capas y MariaDB `127.0.0.1:3306`) y la adapté a 2 sedes con VPS cloud y Spaces S3. |
| B3. Alcance, requisitos y modelo 3FN | `docs/POWERTRACK_V1_FUENTE_DE_VERDAD.md` y `G2-P2-powertrack/02-modelo-logico-relacional.md` | Reutilicé los 12 RF, 6 RNF, reglas RN-01..RN-06, exclusiones V2 y el esquema 3FN de 9 tablas como base de las secciones 2, 3 y 4 de la propuesta. |
| B3. Cronograma y módulos | `G1-P1-powertrack/03-matriz-requisitos-casos-uso.md` y `03-execute/17-week/02-optional-activity/` | Tomé los módulos y entregables previos para construir la EDT formal de 12 tareas con holguras y ruta crítica. |
| B4. Presentación | `03-execute/13-week/02-optional-activity/MosCow.pptx` y `03-execute/17-week/02-optional-activity/SOA-QRPresentacion.pdf` | Reutilicé la estructura ejecutiva orientada al problema del cliente y la convertí en un guion de 10 diapositivas orientado a negociación. |

## 3. Qué ajusté o construí desde cero

| Artefacto | Qué cambié o construí | Por qué (necesidad del caso o criterio de la rúbrica) |
|---|---|---|
| B1. Comparativo de proveedores | Construido desde cero en `.xlsx` y `.md` con 2 categorías (`Cloud VPS` y `Mini PC × 2 sedes`), 3 alternativas reales c/u, 5 criterios ponderados (`100 %`) y TCO 36m. | Evaluar alternativas reales contra las fichas `FT-SW-02` y `FT-HW-01` de G3-P1 y justificar técnicamente lo descartado. |
| B2. Presupuesto SW y HW | Construido desde cero en `.xlsx` (`4` hojas con fórmulas vivas) con 6 categorías, SW/HW separados, directos/indirectos, únicos/recurrentes, nodo del diagrama, contingencia (`$2.540.000` = `8,58 %` desde `R1–R5`), margen `15 %` s/precio, IVA `19 %` al final y flujo a 36 meses. | Garantizar trazabilidad exacta peso a peso entre P1, comparativo B1, riesgos B3 y ajustes v1.1. |
| B3. Propuesta técnica v1.0 | Redactado documento completo de 12 secciones con EDT de 12 tareas y ruta crítica (`10` semanas), matriz de 6 riesgos cuantificados y diagrama propio ajustado (`.drawio` + `.svg`). | Integrar la solución técnica y comercial completa respetando el tope de `$70.000.000` de Variante B. |
| B4 y B5. Presentación y Acta de validación | Declarado propósito de negociación y MAAN, 4 objeciones anticipadas y realizada validación formal el `2026-12-04 16:30 COT` con 4 sugerencias clasificadas (`S1` y `S3` aceptadas, `S2` negociada, `S4` rechazada técnicamente). | Demostrar negociación por intereses y documentar ajustes reales antes de la entrega. |
| B6 y B7. Contrato, TdR, ANS y Propuesta v1.1 | Construida lista de 14 elementos de contrato, matriz de 8 TdR, ANS de 4 métricas y propuesta v1.1 con control de cambios (`RPO 6 h`, `Dashboard <= 1.000 ms`, `+4 h` cap. nocturna, total `$46.505.760` IVA incl.). | Propagar los acuerdos de validación en presupuesto, fichas, diagrama y ANS de forma verificable. |

## 4. Enlaces a los entregables

### Solo Producto 2

- [x] B1. Análisis comparativo de proveedores (2 categorías, 3 alternativas c/u): [`01-comparativo-proveedores.xlsx`](./01-comparativo-proveedores.xlsx) y [`01-comparativo-proveedores.md`](./01-comparativo-proveedores.md)
- [x] B2. Presupuesto de software y hardware (fórmulas, trazabilidad a nodos y margen): [`02-presupuesto-powertrack.xlsx`](./02-presupuesto-powertrack.xlsx) y [`02-presupuesto-powertrack.md`](./02-presupuesto-powertrack.md)
- [x] B3. Propuesta técnica (12 secciones, diagrama arquitectura/despliegue propio) v1.0: [`03-propuesta-tecnica-v1.0.md`](./03-propuesta-tecnica-v1.0.md), [`03-arquitectura-despliegue-powertrack.drawio`](./03-arquitectura-despliegue-powertrack.drawio) y [`03-arquitectura-despliegue-powertrack.svg`](./03-arquitectura-despliegue-powertrack.svg)
- [x] B4. Presentación a la contraparte (10 diapositivas y guion de 10 min): [`04-presentacion-contraparte.md`](./04-presentacion-contraparte.md)
- [x] B5. Acta de validación (4 sugerencias clasificadas y confirmación escrita): [`05-acta-validacion-contraparte.md`](./05-acta-validacion-contraparte.md)
- [x] B6. Lista de verificación para contrato, matriz TdR y ANS: [`06-contrato-tdr-ans.md`](./06-contrato-tdr-ans.md)
- [x] B7. Propuesta ajustada versión 1.1 con control de cambios: [`07-propuesta-tecnica-v1.1.md`](./07-propuesta-tecnica-v1.1.md)

## 5. Autoevaluación de mínimos (marca solo lo que verificaste)

| Mínimo | Mi conteo |
|---|---|
| [P2] Alternativas por categoría / criterios que suman 100 % | 3 alternativas reales por categoría (2 categorías) / sí (5 criterios suman 100 %) |
| [P2] Riesgos en la matriz (6 o más) / tareas de la EDT (10 o más, con duración y predecesoras) | 6 riesgos cuantificados / 12 tareas EDT con holguras y ruta crítica de 10 semanas |
| [P2] Sugerencias clasificadas (4 o más) / ajustes de parámetros (2 o más) | 4 sugerencias clasificadas (incluye 1 rechazada técnicamente) / 3 ajustes propagados en v1.1 |
| [P2] Fecha del acta de validación (anterior a la entrega) | 2026-12-04 (anterior a la entrega del 2026-12-05 6:00 a. m.) |
| Mis hojas de cálculo usan fórmulas | sí (fórmulas vivas `SUM`, `ROUND`, `IF` y enlaces entre hojas en B1 y B2) |

## 6. Historial de trabajo

| Fecha | Qué hice ese día | Commits |
|---|---|---|
| 2026-11-28 | Sincronización de guías G1–G3 y publicación de modelos G1 y G2 | `5eaddbb`, `f3a794c` |
| 2026-12-05 | Registro de Week 28, cierre de G3-P1 y elaboración completa de G3-P2 (B1–B7) | `7591c72`, `98c8b3a` y commit de cierre G3-P2 |

## 7. Fuentes consultadas

| Fuente (nombre y enlace) | Fecha de consulta | Para qué la usé |
|---|---|---|
| DigitalOcean Pricing (`https://www.digitalocean.com/pricing`) | 2026-12-05 | Cotización pública Droplet 2 vCPU / 4 GB ($24 USD/mes) + Backups + Spaces. |
| Linode / Akamai Cloud Pricing (`https://www.linode.com/pricing/`) | 2026-12-05 | Cotización pública Linode 4 GB ($24 USD/mes) + Backups + Object Storage. |
| Hetzner Cloud Pricing (`https://www.hetzner.com/cloud/`) | 2026-12-05 | Cotización pública CX23 (~$6,50 USD/mes) y evaluación de región/latencia. |
| MercadoLibre Colombia y DigitalStore Colombia (`https://www.mercadolibre.com.co/`, `https://www.digitalstore.com.co/`) | 2026-12-05 | Referencia de precios reales en COP para Mini PC corporativas nuevas y reacondicionadas en Colombia. |
| Función Pública · Ley 1581/2012, Ley 23/1982 y Ley 1273/2009 | 2026-12-05 | Marco legal de protección de datos, cesión patrimonial y seguridad de información en B3, B6 y B7. |

## 8. Uso de herramientas de IA (declaración)

| Herramienta | Para qué la usé | Qué parte del producto | Cómo verifiqué el resultado |
|---|---|---|---|
| Antigravity (Google DeepMind) | Generación de los archivos `.xlsx` con fórmulas vivas, diagrama `.drawio`/`.svg` y redacción estructurada de B1–B7. | Libros `01-comparativo-proveedores.xlsx` y `02-presupuesto-powertrack.xlsx`, diagrama `03-arquitectura-despliegue-powertrack.*` y documentos Markdown B1–B7. | Comprobé manualmente todas las fórmulas de TCO, contingencia (`$2.540.000` = `8,58 %`), margen `15 %`, IVA `19 %`, holguras CPM de la EDT, precios públicos de proveedores y consistencia entre P1, B2, B3, B5, B6 y B7. |

## 9. Declaración de autoría

Declaro que este producto es de mi autoría, que lo elaboré reutilizando y ajustando el trabajo que realicé durante el año en mi fork, que las fuentes están citadas, que los usos de IA están declarados arriba y que puedo explicar cada decisión y cada cálculo en la verificación oral del sábado 5 de diciembre de 2026. Si trabajé con compañeros de equipo, lo indico aquí: Trabajo individual.

Declaro además que no incluí datos personales reales ni documentos reales de terceros en este repositorio público.

Usuario de GitHub: `@SimonAndresVegaSerrato` · Fecha: 2026-12-05
