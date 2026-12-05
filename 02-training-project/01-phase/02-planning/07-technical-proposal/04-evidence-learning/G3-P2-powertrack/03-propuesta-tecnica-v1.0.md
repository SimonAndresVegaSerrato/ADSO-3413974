# B3 · Propuesta Técnica y Comercial — PowerTrack V1 (Versión 1.0)

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Guía 3 · Producto 2 (G3-P2):** Propuesta técnica documentada (`RAP 593062`)  
> **Proponente (GitHub):** `@SimonAndresVegaSerrato` · **Cliente / Caso:** *IronForge Gym* (PowerTrack V1 — SIGGS)  
> **Versión:** `v1.0` · **Fecha de emisión:** `2026-12-03` *(base previa a la validación de contraparte)*  
> **Variante del escenario:** **B** (`120` usuarios totales, `30` concurrentes pico, `2` sedes, `99,5 %` disponibilidad mensual, tope `$70.000.000 COP` Año 1)

---

## 1. Resumen Ejecutivo

La presente propuesta técnica y comercial define el alcance, la arquitectura, las especificaciones verificables, el plan de ejecución, el presupuesto integral y las condiciones de servicio para el despliegue multi-sede del sistema **PowerTrack V1 (Sistema Integral de Gestión de Gimnasio — SIGGS)** en las dos sedes operativas de *IronForge Gym* (**Sede Principal** y **Sede Norte**).

PowerTrack V1 sustituye los controles manuales y dispersos en hojas de cálculo por una aplicación web centralizada bajo arquitectura de **Monolito Modular en 5 capas** (PHP 8.2+ PSR-4, MariaDB 10.4+ InnoDB normalizada en Tercera Forma Normal y frontend responsivo accesible bajo tema oscuro WCAG 2.2 AA), desplegada sobre un servidor cloud VPS con cifrado **HTTPS (TLS 1.3)** y estaciones físicas protegidas en cada recepción.

- **Inversión Año 1 (Llave en mano + 12 meses operación/soporte):** **$44.993.760 COP** (IVA incluido), cifra ubicada **`$25.006.240 COP` por debajo del tope presupuestal de `$70.000.000 COP`**.
- **Costo Total de Propiedad (TCO) a 36 meses con IVA:** **$68.117.280 COP** (incluye desarrollo, 2 Mini PCs corporativas + UPS + lectores QR, 36 meses de VPS + Spaces, licencias de oficina en sede, capacitación y soporte continuo).
- **Plazo de implementación:** **10 semanas calendario** (`340` horas de esfuerzo PERT) con ruta crítica controlada y puesta en marcha progresiva en ambas sedes.

---

## 2. Entendimiento de la Necesidad

La operación actual de un gimnasio en crecimiento hacia **dos sedes** (`120` usuarios totales y picos de `30` usuarios concurrentes en franja de 6:00 p. m. a 8:00 p. m.) enfrenta cuatro problemáticas críticas identificadas desde la fase de análisis (`G1`):

1. **Pérdida de ingresos por vencimientos no controlados:** Sin cálculo automatizado de días restantes (`Basic`, `Pro`, `Elite`, `Day Pass`, `15 Días`), recepción admite ingresos con membresías caducadas o cobra renovaciones sin trazabilidad.
2. **Desalineación en asignación de entrenadores (Regla RN-02):** Los planes `Basic`, `Day Pass` y `15 Días` no incluyen entrenador personal, mientras que `Pro` y `Elite` sí. Gestionar esto manualmente genera conflictos de cupo y asignaciones huérfanas tras cambios de plan.
3. **Riesgo de seguridad y cumplimiento legal (Ley 1581 de 2012):** El almacenamiento sin cifrado de contraseñas, la ausencia de autorización expresa de tratamiento de datos personales y la falta de copias de seguridad externas exponen información sensible de socios y métricas financieras.
4. **Visibilidad gerencial fragmentada:** Al operar con dos sedes sin un tablero unificado en tiempo real, la administración carece de consolidados inmediatos de socios activos, alertas de vencimiento y proyección de ingresos.

---

## 3. Alcance (Inclusiones, Exclusiones y Supuestos)

### 3.1 Inclusiones dentro del Alcance V1
1. **Módulo 1 · Autenticación y Seguridad:** Registro de socios con consentimiento Ley 1581/2012, login multirrol (`admin`, `entrenador`, `miembro`), hash `Bcrypt` (costo `>= 10`), RBAC (`AuthGuard`) y protección anti-CSRF (`CsrfManager`).
2. **Módulo 2 · Socios y Membresías:** Perfil del socio, carga validada de foto, renovación/cambio de plan y semaforización automática (`Verde > 5 días`, `Amarillo 0..5 días`, `Rojo < 0 días`).
3. **Módulo 3 · Entrenadores e Invariante RN-02:** Panel del coach, control de cupo máximo, asignación exclusiva en `Pro`/`Elite` y desasignación automática transaccional (ACID) al bajar de plan.
4. **Módulo 4 · Historias de Transformación:** Publicación y moderación de testimonios (`20` a `1.000` caracteres) con sanitización anti-XSS (`htmlspecialchars`).
5. **Módulo 5 · Dashboard Administrativo Multi-Sede:** Métricas en vivo (activos, históricos, coaches, ingresos proyectados) y gestión rápida de socios/planes con soporte de lectura QR/código en recepción.
6. **Infraestructura Física y Cloud:** Suministro e instalación de **2 estaciones de trabajo Mini PC** + **2 UPS 650 VA** + **2 lectores USB**, aprovisionamiento de **1 VPS DigitalOcean + Spaces 250 GB**, certificado TLS 1.3, capacitación presencial en ambas sedes y **12 meses** de soporte técnico.

### 3.2 Exclusiones Explícitas (Fuera de V1)
- **Pasarela de pagos en línea con webhooks (Stripe / MercadoPago):** El registro de pago y activación se realiza en mostrador/recepción o administración.
- **Torniquetes biométricos o control de acceso físico electromecánico.**
- **Aplicación móvil nativa (Android/iOS):** Se provee interfaz web responsiva adaptable a móviles.
- **Prescripción detallada de dietas y rutinas ejercicio por ejercicio con cronómetro.**
- **Monitores de escritorio nuevos y obra civil/cableado eléctrico estructural en sedes.**

### 3.3 Supuestos del Proyecto
- Las dos sedes cuentan con enlace de internet banda ancha de al menos `20 Mbps` estables, puntos eléctricos regulados y monitores HDMI/DisplayPort operativos.
- La **TRM de referencia** para servicios en dólares es de **`$4.000 COP/USD`** y el **IVA vigente es del `19 %`**, aplicado al final sobre el precio de venta.
- Los parámetros de capacidad (`120` usuarios totales, `30` concurrentes, `2` sedes, `99,5 %` disponibilidad) corresponden a la **Variante B** asignada.

---

## 4. Solución y Arquitectura del Sistema

PowerTrack V1 adopta un **Monolito Modular en 5 Capas** (`Presentation`, `Controllers HTTP`, `Application UseCases`, `Domain` e `Infrastructure Repositories`) bajo PHP 8.2+ con autocarga **PSR-4** y persistencia relacional **MariaDB 10.4+ (InnoDB)** normalizada a **3FN** (9 tablas: `roles`, `usuarios`, `socios`, `telefonos_contacto`, `planes`, `membresias`, `entrenadores`, `asignaciones_entrenador`, `historias_transformacion`).

### 4.1 Diagrama de Arquitectura y Despliegue (Ajustado a 2 Sedes y Variante B)

Este diagrama reutiliza y adapta la vista de despliegue de la Guía 2 (`G2-P1-powertrack/06-vista-despliegue.drawio`) incorporando la topología multi-sede (2 terminales físicas), el nodo VPS en la nube, el almacenamiento externo S3 Spaces para respaldos y los enlaces cifrados:

![Arquitectura y Despliegue PowerTrack V1](./03-arquitectura-despliegue-powertrack.svg)

- **Fuente editable Draw.io:** [`03-arquitectura-despliegue-powertrack.drawio`](./03-arquitectura-despliegue-powertrack.drawio)
- **Imagen vectorial SVG:** [`03-arquitectura-despliegue-powertrack.svg`](./03-arquitectura-despliegue-powertrack.svg)

### 4.2 Nodos, Componentes y Protocolos

| Nodo / Entorno | Componentes Alojados | Protocolos y Puertos | Decisiones de Seguridad y RNF |
|---|---|---|---|
| **Nodo 1: Terminales de Sedes y Usuarios** (2 Mini PCs + móviles) | Navegador web moderno, vistas HTML5/CSS3/JS, suite ofimática comercial recepción, lector QR USB-HID. | Saliente **HTTPS (TLS 1.3)** por puerto **TCP 443**. | Cookies `HttpOnly`, `Secure`, `SameSite=Lax`; validación client-side + WCAG 2.2 AA; UPS 650 VA ante microcortes. |
| **Nodo 2: App Server (VPS DigitalOcean)** (2 vCPU, 4 GB RAM, Ubuntu 24.04) | Apache 2.4 (`mod_ssl`), PHP 8.2+ Opcache, Monolito Modular 5 capas (`AuthGuard`, `CsrfManager`, `DatabaseConnection`). | Entrante **TCP 443 (HTTPS)**; SSH administrativo **TCP 22** restringido por llave; salida a BD por **loopback `127.0.0.1:3306`**. | Cifrado en tránsito obligatorio, firewall UFW cerrando puertos innecesarios, separación estricta sin salto de capas. |
| **Nodo 3: Base de Datos (VPS Local Loopback)** | MariaDB 10.4+ InnoDB (`ironforge_gym` 9 tablas 3FN) + cron `mysqldump` cifrado. | Escucha exclusiva **`127.0.0.1:3306`** (sin exposición a Internet). | Garantía ACID para invariante RN-02; sentencias preparadas `bind_param`; aislamiento perimetral total. |
| **Nodo 4: Respaldo Externo (`DigitalOcean Spaces S3`)** | Repositorio de copias de seguridad comprimidas y cifradas (`250 GB`). | Envío saliente **HTTPS / S3 API (TCP 443)**. | Cumple RPO `<= 24 h` (v1.0) y `<= 6 h` (v1.1) y RTO `<= 4 h` ante falla crítica del nodo principal. |

---

## 5. Especificaciones Técnicas y Marco Normativo

El detalle completo de especificaciones técnicas medibles, marco normativo y licenciamiento reposa en los artefactos del **Producto 1 (`G3-P1-powertrack`)**, los cuales forman parte integral de esta propuesta:

- **Formato y 4 Fichas Técnicas Medibles (7 parámetros por ficha, sin marcas atadas):** [`../G3-P1-powertrack/01-formato-ficha-tecnica.md`](../G3-P1-powertrack/01-formato-ficha-tecnica.md) y [`../G3-P1-powertrack/02-fichas-tecnicas-diligenciadas.md`](../G3-P1-powertrack/02-fichas-tecnicas-diligenciadas.md).
- **Referente Técnico y Normatividad Legal Vigente (Ley 1581/2012, Decreto 1074/2015, Ley 23/1982, Decisión Andina 351/1993, WCAG 2.2 / ISO 25010 y Ley 1273/2009):** [`../G3-P1-powertrack/03-referente-tecnico-normatividad.md`](../G3-P1-powertrack/03-referente-tecnico-normatividad.md).
- **Dimensionamiento de 8 Licencias e Inventario de 6 Dependencias:** [`../G3-P1-powertrack/04-dimensionamiento-licencias.md`](../G3-P1-powertrack/04-dimensionamiento-licencias.md).
- **Estimación de 7 Parámetros de Capacidad y Servicio:** [`../G3-P1-powertrack/05-estimacion-condiciones-tecnicas.md`](../G3-P1-powertrack/05-estimacion-condiciones-tecnicas.md).

---

## 6. Metodología y Cronograma (EDT de 12 Tareas y Ruta Crítica Calculada)

La ejecución sigue **Scrum iterativo** en Sprints cortos con control por hitos y tablero Kanban, organizado en una **Estructura de Desglose del Trabajo (EDT) de 12 tareas** con duración total de **10 semanas calendario** (`340` horas PERT):

| ID | Tarea EDT (Paquete de Trabajo) | Módulo A6 | Duración (sem) | Predecesoras | ES | EF | LS | LF | Holgura (sem) | ¿Crítica? |
|:---:|---|---|---:|:---:|---:|---:|---:|---:|---:|:---:|
| **T1** | Análisis, levantamiento y ajuste multi-sede (2 sedes) | M01 | 1 | — | 0 | 1 | 0 | 1 | **0** | **Sí** |
| **T2** | Diseño arquitectura 5 capas y BD 3FN (9 tablas) | M02 | 1 | T1 | 1 | 2 | 1 | 2 | **0** | **Sí** |
| **T3** | Aprovisionamiento VPS DigitalOcean, TLS 1.3 y MariaDB | Infra | 1 | T2 | 2 | 3 | 6 | 7 | 4 | No |
| **T4** | Adquisición e instalación Mini PC, UPS y lectores en 2 sedes | HW | 2 | T1 | 1 | 3 | 5 | 7 | 4 | No |
| **T5** | Módulo 1: Autenticación, RBAC, Bcrypt y Anti-CSRF | M03 | 1 | T2 | 2 | 3 | 2 | 3 | **0** | **Sí** |
| **T6** | Módulo 2: Socios, membresías y semáforo de vigencia | M04 | 2 | T5 | 3 | 5 | 3 | 5 | **0** | **Sí** |
| **T7** | Módulo 3: Entrenadores, cupos e invariante RN-02 | M05 | 1 | T6 | 5 | 6 | 5 | 6 | **0** | **Sí** |
| **T8** | Módulo 4: Historias de transformación y sanitización XSS | M06 | 1 | T5 | 3 | 4 | 5 | 6 | 2 | No |
| **T9** | Módulo 5: Dashboard gerencial multi-sede y reportes SQL | M07 | 1 | T7, T8 | 6 | 7 | 6 | 7 | **0** | **Sí** |
| **T10** | Interfaz web responsiva Dark Theme y WCAG 2.2 AA | M08 | 1 | T6 | 5 | 6 | 6 | 7 | 1 | No |
| **T11** | Pruebas integrales, seguridad (SQLi/XSS/CSRF), carga 30 conc. y UAT | M09 | 2 | T3, T4, T9, T10 | 7 | 9 | 7 | 9 | **0** | **Sí** |
| **T12** | Despliegue producción, backups Spaces, capacitación 2 sedes y cierre | M10 | 1 | T11 | 9 | 10 | 9 | 10 | **0** | **Sí** |

- **Ruta Crítica Única (`Holgura = 0`):** **`T1 → T2 → T5 → T6 → T7 → T9 → T11 → T12`** = `1 + 1 + 1 + 2 + 1 + 1 + 2 + 1` = **10 semanas**.
- **Hitos Principales:**
  - **H1 (Fin Semana 2):** Aprobación de arquitectura 5 capas y esquema 3FN (`T2`).
  - **H2 (Fin Semana 3):** Infraestructura VPS y terminales de sede listas (`T3`, `T4`).
  - **H3 (Fin Semana 7):** Cierre de desarrollo funcional completo (`T9`, `T10`).
  - **H4 (Fin Semana 9):** Acta de pruebas UAT y seguridad aprobadas (`T11`).
  - **H5 (Fin Semana 10):** Puesta en producción, capacitación y acta de entrega final (`T12`).

---

## 7. Equipo de Trabajo y Roles

| Rol en el Proyecto | Responsabilidades Clave | Dedicación Estimada | Tarifa Ref. |
|---|---|---:|---:|
| **Arquitecto / Líder Técnico / DBA & DevOps** | Arquitectura 5 capas, modelo 3FN, seguridad, aprovisionamiento VPS, pruebas QA y despliegue. | 88 h | $55.000/h |
| **Desarrollador Backend PHP 8** | Implementación de casos de uso, dominio (RN-01..RN-06), repositorios `mysqli` y controladores HTTP. | 180 h | $45.000/h |
| **Desarrollador Frontend Web & UI** | Vistas HTML5, CSS3 Dark Theme, accesibilidad WCAG 2.2 AA, JS Vanilla y soporte de escaneo QR. | 72 h | $40.000/h |
| **Contraparte del Cliente (IronForge Gym)** | Validación funcional en Sprint Reviews, pruebas UAT, confirmación de requisitos y acta de recepción. | Contraparte | — |

---

## 8. Costos y Presupuesto de la Solución

El presupuesto completo, separado en Software y Hardware, directos e indirectos, únicos y recurrentes, con trazabilidad a los nodos del diagrama y flujo proyectado a 36 meses, se detalla en [`02-presupuesto-powertrack.xlsx`](./02-presupuesto-powertrack.xlsx) y [`02-presupuesto-powertrack.md`](./02-presupuesto-powertrack.md):

| Resumen Financiero (Versión 1.0) | Año 1 (COP) | Años 2 y 3 (24m) | Total 36 Meses (COP) |
|---|---:|---:|---:|
| Subtotal Base (Categorías 1 a 5: Talento, Licencias, HW, Nube/Op., Cap./Sop.) | $29.598.400 | $16.516.800 | $46.115.200 |
| Reserva de Contingencia (`8,58 %` — Riesgos cubiertos `R1` a `R5`) | $2.540.000 | $0 | $2.540.000 |
| **Costo Total del Proyecto** | **$32.138.400** | **$16.516.800** | **$48.655.200** |
| Margen de Utilidad (15 % sobre precio de venta) | $5.671.482 | $2.914.729 | $8.586.211 |
| **Precio de Venta Antes de IVA** | **$37.809.882** | **$19.431.529** | **$57.241.411** |
| IVA (19 %) | $7.183.878 | $3.691.991 | $10.875.869 |
| **PRECIO TOTAL AL CLIENTE (CON IVA)** | **$44.993.760** | **$23.123.520** | **$68.117.280** |

---

## 9. Matriz de Riesgos (Anexo B — 6 Riesgos Cuantificados)

| N.º | Riesgo | Causa | Prob. (%) | Impacto ($) | Valor Esperado ($) | Respuesta (Tipo y Acción) | Responsable | ¿Cubierto con Reserva? |
|:---:|---|---|---:|---:|---:|---|---|:---:|
| **R1** | Retraso en migración de tabla plana `registros` a esquema 3FN | Datos históricos inconsistentes o correos/documentos duplicados en registros legados | 25 % | $2.400.000 | **$600.000** | **Mitigar:** Script de depuración previa y validación de integridad antes del corte (`T2`/`T11`). | Arquitecto / DBA | **Sí** |
| **R2** | Caída de conectividad o indisponibilidad VPS en hora pico | Falla de hipervisor o saturación de red en sede | 15 % | $3.000.000 | **$450.000** | **Mitigar / Transferir:** Elegir proveedor con SLA `99,99 %` (`DigitalOcean`), backups en `Spaces` y enlace Wi-Fi respaldo en sede. | DevOps / Proveedor | **Sí** |
| **R3** | Cambios de tarifas o reglas comerciales de planes en ejecución | Ajustes de mercadeo de *IronForge Gym* durante el desarrollo | 30 % | $2.500.000 | **$750.000** | **Mitigar:** Parametrizar catálogo `planes` en BD (`RN-01`) y controlar cambios formales vía acta. | Líder Técnico | **Sí** |
| **R4** | Hallazgo de vulnerabilidad web (XSS/CSRF/sesión) en pruebas QA | Escape incompleto o endpoint legado sin `AuthGuard` | 20 % | $2.200.000 | **$440.000** | **Evitar / Mitigar:** Lista de verificación OWASP, tokens CSRF globales, `bind_param` obligatorio y pruebas previas (`T11`). | Arquitecto / QA | **Sí** |
| **R5** | Demora en entrega o garantía de Mini PC / UPS para las 2 sedes | Desabastecimiento temporal del proveedor local de hardware | 20 % | $1.500.000 | **$300.000** | **Mitigar:** Compra temprana en semana 2 (`T4` tiene `4` semanas de holgura) con proveedor corporativo alternativo (`B1`). | Proponente | **Sí** |
| **R6** | Curva de adopción lenta del personal de recepción en Sede Norte | Rotación de personal o desconocimiento del flujo nuevo | 25 % | $1.200.000 | $300.000 | **Mitigar:** Capacitación presencial práctica + manuales rápidos incluidos en Categoría 5. | Líder / Contraparte | No (ya mitigado en Cat. 5) |
| **TOTAL** | **6 riesgos analizados** | — | — | **$12.800.000** | **$2.840.000** | **Reserva de Contingencia = Suma R1 a R5** | — | **`$2.540.000` (`8,58 %`)** |

---

## 10. Garantías y Soporte Técnico

- **Garantía de Software (6 meses):** Corrección sin costo adicional de cualquier defecto de programación o discrepancia frente a los 12 RF aceptados en el acta UAT, contada desde la puesta en producción (`H5`).
- **Garantía de Hardware (12 meses):** Garantía directa del fabricante/distribuidor autorizado en Colombia para las 2 Mini PCs (`FT-HW-01`), 2 UPS y 2 lectores (`FT-HW-02`), con gestión de reemplazo en <= 48 h hábiles.
- **Plan de Soporte y Mantenimiento (12 meses incluidos, renovable):** Atención de incidentes de lunes a sábado (5:00 a. m. – 10:00 p. m.), monitoreo de disponibilidad, revisión mensual de respaldos y mantenimiento preventivo semestral de equipos en ambas sedes (detalle de métricas y compensaciones en `B6`).

---

## 11. Condiciones Comerciales y Propiedad Intelectual

1. **Forma de pago sugerida:**
   - **40 %** a la firma del contrato y entrega de orden de compra de hardware/VPS (`$17.997.504 COP`).
   - **30 %** contra entrega de avances funcionales en ambiente de pruebas y hardware instalado en sedes (`H3`, `$13.498.128 COP`).
   - **30 %** contra aprobación de pruebas UAT, puesta en producción y capacitación (`H5`, `$13.498.128 COP`).
   *(Los rubros recurrentes mensuales de soporte/nube pueden facturarse en esquema mensual tras la salida a producción si las partes lo acuerdan).*
2. **Propiedad Intelectual (Ley 23 de 1982, Ley 1450 de 2011 art. 28 y Decisión Andina 351 de 1993):**
   - Una vez pagado el 100 % del valor pactado, el Proponente cede por escrito a *IronForge Gym* los **derechos patrimoniales** sobre el código fuente específico de PowerTrack V1 y sus esquemas de base de datos, para su uso y modificación exclusiva en sus sedes.
   - El autor conserva los **derechos morales** de paternidad e integridad de la obra.
   - Las dependencias de código abierto y fuentes tipográficas (`PHP License 3.01`, `SIL OFL-1.1`, `MariaDB GPLv2` como proceso independiente) conservan sus respectivas licencias originales conforme al inventario `A4`.
3. **Confidencialidad y Protección de Datos:** Ambas partes suscriben compromiso de reserva y cumplimiento estricto de la **Ley 1581 de 2012** y el **Decreto 1074 de 2015** respecto de los datos personales tratados en el sistema.

---

## 12. Vigencia de la Oferta y Anexos

- **Vigencia de la oferta:** **30 días calendario** contados a partir de la fecha de emisión (`2026-12-03` hasta `2027-01-02`), sujeta a variaciones de TRM superiores al +/-5 % respecto a `$4.000 COP/USD`.
- **Anexos que integran la propuesta:**
  - **Anexo 1 (`G3-P1`):** Especificaciones Técnicas (`A1` a `A6` en `../G3-P1-powertrack/`).
  - **Anexo 2 (`B1`):** Comparativo de Proveedores [`01-comparativo-proveedores.xlsx`](./01-comparativo-proveedores.xlsx).
  - **Anexo 3 (`B2`):** Presupuesto de Software y Hardware [`02-presupuesto-powertrack.xlsx`](./02-presupuesto-powertrack.xlsx).
  - **Anexo 4 (`B3`):** Diagrama editable [`03-arquitectura-despliegue-powertrack.drawio`](./03-arquitectura-despliegue-powertrack.drawio) y [`03-arquitectura-despliegue-powertrack.svg`](./03-arquitectura-despliegue-powertrack.svg).
  - **Anexo 5 (`B6`):** Lista de verificación contractual, matriz TdR y ANS [`06-contrato-tdr-ans.md`](./06-contrato-tdr-ans.md).
