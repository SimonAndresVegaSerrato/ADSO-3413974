# G3 · Propuesta técnica · README de entrega

## 1. Identificación

| Campo | Valor |
|---|---|
| Producto | P1 Especificaciones técnicas (`RAP 593060`) |
| Usuario de GitHub del autor | `@SimonAndresVegaSerrato` |
| Ficha | 3413974 |
| Variante del escenario asignada (A, B, C o D) | B (`120` usuarios totales, `30` concurrentes, `2` sedes, `99,5 %` disponibilidad, tope `$70.000.000`) |
| Caso de estudio (nombre del proyecto de mi fork) | PowerTrack V1 (SIGGS / IronForge Gym) |
| Fecha de la última actualización | 2026-12-05 |
| Plazo de entrega | A más tardar el sábado 5 de diciembre de 2026 a las 6:00 a. m. |

## 2. Qué reutilicé de mi trabajo del año

| Artefacto de este producto | Archivo de origen en mi fork (ruta) | Cómo lo reutilicé |
|---|---|---|
| A2. Fichas técnicas (`FT-SW-01`) | `docs/POWERTRACK_V1_FUENTE_DE_VERDAD.md` y `02-training-project/01-phase/02-planning/06-architecture/04-evidence-learning/G2-P1-powertrack/01-ficha-interpretacion-plataforma.md` | Reutilicé los 12 RF, 6 RNF, reglas de negocio RN-01..RN-06 y métricas base (`99,5 %`, `Bcrypt >= 10`) llevándolas al formato medible de ficha técnica. |
| A3. Referente técnico (separación de normativa interna) | `03-execute/13-week/02-optional-activity/NORMATIVA DEL PROYECTO.docx` y `docs/POWERTRACK_V1_FUENTE_DE_VERDAD.md` | Identifiqué las reglas internas del proyecto para separarlas estrictamente de la normatividad legal colombiana y andina vigente. |
| A4. Inventario de dependencias | Código fuente en `C:\xampp\htdocs\POWERTRACK` (`php/config.php`, `html/formulario_registro.html`, `POWERTRACK.sql`) y `G2-P2-powertrack/05-script-creacion-powertrack.sql` | Inspeccioné las extensiones PHP reales (`mysqli`/`mysqlnd`, `PASSWORD_BCRYPT`), fuentes web (`Bebas Neue`, `Barlow`) y el esquema MariaDB para dimensionar licencias y compatibilidad. |
| A5. Condiciones técnicas | `G2-P1-powertrack/06-vista-despliegue.md` y `01-ficha-interpretacion-plataforma.md` | Partí de la topología de 3 nodos y los 30 concurrentes de PowerTrack V1 para derivar almacenamiento, ancho de banda, latencia, RPO y RTO bajo Variante B. |
| A6. Esfuerzo por módulos | `G1-P1-powertrack/03-matriz-requisitos-casos-uso.md` y `03-execute/17-week/02-optional-activity/` | Tomé los 5 módulos y casos de uso de PowerTrack V1 como estructura de desglose para estimar las 340 horas PERT en hoja de cálculo. |

## 3. Qué ajusté o construí desde cero

| Artefacto | Qué cambié o construí | Por qué (necesidad del caso o criterio de la rúbrica) |
|---|---|---|
| A1. Formato de ficha técnica | Construido desde cero con 14 campos basado en ISO/IEC 25010 e IEEE 830. | Cumplir el mínimo de 12 campos con valor, unidad y método de verificación sin exigir marcas comerciales. |
| A2. Fichas técnicas diligenciadas | Construidas 4 fichas completas (`FT-SW-01`, `FT-SW-02`, `FT-HW-01`, `FT-HW-02`) con 7 características medibles cada una. | Adaptar PowerTrack V1 a la Variante B (2 sedes, 120 usuarios, 30 concurrentes, 99,5 %) con criterios verificables. |
| A3. Referente técnico | Construida tabla de 5 referentes legales/técnicos verificados el `2026-12-05` con distinción entre transmisión y transferencia de datos. | La normativa interna del año no equivale a normatividad legal; se incorporaron Ley 1581/2012 + Decreto 1074/2015, Ley 23/1982, Decisión 351/1993, WCAG 2.2 / ISO 25010 y Ley 1273/2009. |
| A4. Dimensionamiento de licencias | Construido cuadro de 8 componentes con fórmulas ligadas a Variante B, inventario de 6 dependencias y decisión de licencia propietaria. | Documentar obligaciones de cumplimiento (`OFL-1.1`, `GPLv2` separada por TCP, `PHP License 3.01`) y cesión patrimonial escrita. |
| A5 y A6. Condiciones técnicas y económicas | Derivados 7 parámetros matemáticos y libro `.xlsx` con fórmulas vivas PERT a 12 y 36 meses. | Sustentar capacidad, TCO preliminar y respeto al tope presupuestal de `$70.000.000 COP`. |

## 4. Enlaces a los entregables

### Solo Producto 1

- [x] A1. Formato de ficha técnica: [`01-formato-ficha-tecnica.md`](./01-formato-ficha-tecnica.md)
- [x] A2. Fichas técnicas diligenciadas (4 fichas): [`02-fichas-tecnicas-diligenciadas.md`](./02-fichas-tecnicas-diligenciadas.md)
- [x] A3. Referente técnico (5 referentes legales/técnicos verificados): [`03-referente-tecnico-normatividad.md`](./03-referente-tecnico-normatividad.md)
- [x] A4. Dimensionamiento de licencias e inventario de dependencias: [`04-dimensionamiento-licencias.md`](./04-dimensionamiento-licencias.md)
- [x] A5. Estimación de condiciones técnicas (7 parámetros): [`05-estimacion-condiciones-tecnicas.md`](./05-estimacion-condiciones-tecnicas.md)
- [x] A6. Estimación preliminar de condiciones económicas (hoja de cálculo con fórmulas): [`06-estimacion-economica-preliminar.xlsx`](./06-estimacion-economica-preliminar.xlsx) y resumen [`06-estimacion-economica-preliminar.md`](./06-estimacion-economica-preliminar.md)

## 5. Autoevaluación de mínimos (marca solo lo que verificaste)

| Mínimo | Mi conteo |
|---|---|
| [P1] Fichas diligenciadas / características medibles por ficha | 4 fichas / 7 características medibles por ficha |
| [P1] Referentes técnicos (4 o más) / incluyen Ley 1581 de 2012, Ley 23 de 1982, Decisión Andina 351 y un estándar | 5 referentes / sí (incluye Decreto 1074/2015, WCAG 2.2 / ISO 25010 y Ley 1273/2009) |
| [P1] Componentes de licencias / dependencias inventariadas | 8 componentes / 6 dependencias reales del código |
| Mis hojas de cálculo usan fórmulas | sí (fórmulas vivas `PERT`, `SUM`, `ROUND`, `IF` y referencias entre hojas) |

## 6. Historial de trabajo

| Fecha | Qué hice ese día | Commits |
|---|---|---|
| 2026-11-28 | Sincronización de guías G1–G3, publicación de G1 y G2 base de PowerTrack V1 | `5eaddbb`, `f3a794c` |
| 2026-12-05 | Registro de Week 28 y elaboración de especificaciones técnicas G3-P1 (A1–A6) con libro `.xlsx` | `7591c72` y commits de cierre G3-P1 / G3-P2 |

## 7. Fuentes consultadas

| Fuente (nombre y enlace) | Fecha de consulta | Para qué la usé |
|---|---|---|
| Función Pública · Ley 1581 de 2012 (`https://www.funcionpublica.gov.co/eva/gestornormativo/norma.php?i=49981`) | 2026-12-05 | Verificar vigencia y principios de protección de datos personales. |
| SUIN-Juriscol · Decreto 1074 de 2015 (`https://www.suin-juriscol.gov.co/viewDocument.asp?ruta=Decretos/30019935`) | 2026-12-05 | Reglamentación de autorización y transmisión vs. transferencia de datos. |
| Función Pública · Ley 23 de 1982 (`https://www.funcionpublica.gov.co/eva/gestornormativo/norma.php?i=3431`) | 2026-12-05 | Derechos morales, patrimoniales y regla de cesión escrita en obras por encargo. |
| Comunidad Andina / DNDA (`https://www.comunidadandina.org/`, `https://www.derechodeautor.gov.co/`) | 2026-12-05 | Verificar Decisión Andina 351 de 1993 sobre programas de ordenador. |
| Función Pública · Ley 1273 de 2009 (`https://www.funcionpublica.gov.co/eva/gestornormativo/norma.php?i=34492`) | 2026-12-05 | Quinto referente pertinente sobre protección penal de la información y datos. |
| W3C WCAG 2.2 / ISO 25010 (`https://www.w3.org/TR/WCAG22/`, `https://www.iso.org/standard/35733.html`) | 2026-12-05 | Criterios medibles de accesibilidad y atributos de calidad del software. |
| Precios públicos VPS y hardware Colombia (`digitalocean.com`, `linode.com`, `hetzner.com`, `digitalstore.com.co`, `mercadolibre.com.co`) | 2026-12-05 | Referencia de costos de VPS 2 vCPU / 4 GB y Mini PC corporativas para sedes. |

## 8. Uso de herramientas de IA (declaración)

| Herramienta | Para qué la usé | Qué parte del producto | Cómo verifiqué el resultado |
|---|---|---|---|
| Antigravity (Google DeepMind) | Estructuración documental según plantillas de la guía y generación programática del archivo `.xlsx` con fórmulas vivas. | Redacción base de A1–A6 y generación de `06-estimacion-economica-preliminar.xlsx`. | Verifiqué una a una las URLs oficiales de normativa en el navegador/terminal, contrasté las dependencias reales contra `C:\xampp\htdocs\POWERTRACK`, y comprobé manualmente las fórmulas PERT, sumas e IVA respecto al tope de Variante B. |

## 9. Declaración de autoría

Declaro que este producto es de mi autoría, que lo elaboré reutilizando y ajustando el trabajo que realicé durante el año en mi fork, que las fuentes están citadas, que los usos de IA están declarados arriba y que puedo explicar cada decisión y cada cálculo en la verificación oral del sábado 5 de diciembre de 2026. Si trabajé con compañeros de equipo, lo indico aquí: Trabajo individual.

Declaro además que no incluí datos personales reales ni documentos reales de terceros en este repositorio público.

Usuario de GitHub: `@SimonAndresVegaSerrato` · Fecha: 2026-12-05
