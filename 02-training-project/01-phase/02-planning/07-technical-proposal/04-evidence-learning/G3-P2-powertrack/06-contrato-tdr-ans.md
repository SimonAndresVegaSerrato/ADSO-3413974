# B6 · Lista de Verificación Contractual, Matriz de Términos de Referencia y ANS — PowerTrack V1

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Guía 3 · Producto 2 (G3-P2):** Validación contractual y acuerdos de niveles de servicio (`RAP 593061`)  
> **Autor:** `@SimonAndresVegaSerrato` · **Alineado con:** Propuesta Técnica **v1.1** (`07-propuesta-tecnica-v1.1.md`) y Acta de Validación (`05-acta-validacion-contraparte.md`)

---

## 1. Lista de Verificación de Información para el Contrato (14 Elementos)

Se verifica que la Propuesta Técnica **v1.1** y sus anexos contienen la totalidad de los **14 elementos jurídicos y técnicos** exigidos para redactar el contrato de prestación de servicios y suministro:

| # | Elemento Contractual Requerido | Estado | Sección donde se Cumple en la Propuesta / Anexos | Detalle Verificado |
|:---:|---|:---:|---|---|
| **1** | **Identificación de las partes** | Cumple | Encabezado y Sección 7 (`B3`/`B7`); Acta `B5` | Proponente (`@SimonAndresVegaSerrato`, proveedor de software/implantación) y Contratante (*IronForge Gym*, rol contraparte `@ironforge-contraparte-sim`). |
| **2** | **Objeto del contrato** | Cumple | Sección 1 (`B3` Resumen Ejecutivo) y `B7` | Desarrollo, suministro de hardware de recepción, despliegue en nube e implantación multi-sede de PowerTrack V1 (SIGGS) con soporte por 12 meses. |
| **3** | **Alcance (inclusiones y exclusiones)** | Cumple | Sección 3 (`B3`) y Control de Cambios (`B7`) | 5 módulos (12 RF), 2 estaciones físicas, VPS + Spaces; excluye expresamente pasarela Stripe/MercadoPago y biometría (reservados para V2). |
| **4** | **Valor total y desglose** | Cumple | Sección 8 (`B3`), Hoja `Presupuesto_Ajustado_v1_1` (`B2`) y `B7` | Valor Año 1 v1.1: **`$46.505.760 COP`** (incluye subtotal `$30.678.400`, contingencia `$2.540.000`, margen 15 % e IVA 19 %); TCO 36m base documentado. |
| **5** | **Forma e hitos de pago** | Cumple | Sección 11.1 (`B3`) y Sección 4 (`B7`) | 40 % al inicio (`$18.602.304`), 30 % en Hito H3 (`$13.951.728`) y 30 % contra entrega y UAT en Hito H5 (`$13.951.728`). |
| **6** | **Plazos de ejecución e hitos** | Cumple | Sección 6 (`B3` EDT y Ruta Crítica) y `B7` | **10 semanas calendario** totales, 12 tareas EDT, 5 hitos (`H1`–`H5`) con ruta crítica única calculada (`T1→T2→T5→T6→T7→T9→T11→T12`). |
| **7** | **Entregables verificables** | Cumple | Secciones 3.1, 4 y 5 (`B3`) + Carpeta `G3-P1` | Código fuente modular PHP 8.2+, script DDL 3FN (`9` tablas), 2 Mini PC + 2 UPS + 2 lectores QR instalados, VPS TLS 1.3 activo y manuales/actas. |
| **8** | **Criterios de aceptación** | Cumple | Sección 3.1 (`B3`), Fichas `A2` (Campo 14) y Sección 2 (`B6`) | Aprobación del 100 % de pruebas UAT de 12 RF, pruebas de seguridad (Bcrypt/CSRF/SQLi), carga `30` concurrentes y verificación de backups RPO `6 h`. |
| **9** | **Garantías (software y hardware)** | Cumple | Sección 10 (`B3`) y Fichas `A2` (Campo 11) | 6 meses de garantía correctiva de software post-entrega; 12 meses de garantía local en Colombia para Mini PCs, UPS y lectores USB. |
| **10** | **Propiedad intelectual y titularidad** | Cumple | Sección 11.2 (`B3`) y `A3`/`A4` (`G3-P1`) | Cesión escrita de derechos patrimoniales sobre el código a la medida a favor del cliente contra pago 100 % (Ley 23/1982 art. 20); respeto de derechos morales y licencias OSS (`PHP 3.01`, `OFL-1.1`). |
| **11** | **Confidencialidad y protección de datos personales** | Cumple | Sección 11.3 (`B3`) y `A3` (`G3-P1`) | Cumplimiento obligatorio de Ley 1581 de 2012 y Decreto 1074 de 2015, cláusula de reserva y contrato de transmisión de respaldos cifrados con el encargado de nube. |
| **12** | **Acuerdos de Niveles de Servicio (ANS)** | Cumple | Sección 3 de este documento (`B6`) y `B7` | 4 métricas medibles (`99,5 %` disponibilidad, `<= 200 ms` / `<= 1.000 ms` respuesta, `RPO <= 6 h`, `RTO <= 4 h`) con fuente de medición y compensaciones. |
| **13** | **Causales y proceso de terminación** | Cumple | Sección 11 (`B3`) y Condiciones Generales | Terminación por mutuo acuerdo, incumplimiento grave no subsanado en 15 días hábiles tras requerimiento escrito, o liquidación proporcional de hitos entregados. |
| **14** | **Vigencia de la oferta y duración contractual** | Cumple | Sección 12 (`B3`) y `B7` | Oferta vigente por 30 días calendario (`2026-12-03` a `2027-01-02`); contrato de implementación por 10 semanas + 12 meses de soporte y operación renovables. |

---

## 2. Matriz de Cumplimiento contra Términos de Referencia (TdR) (8 Requisitos)

Se evalúa el cumplimiento de **PowerTrack V1 (v1.1)** frente a los **8 requisitos clave** establecidos en los Términos de Referencia simulados por la contraparte (*IronForge Gym* — Variante B):

| ID TdR | Requisito de los Términos de Referencia (Contraparte) | Estado de Cumplimiento | Evidencia Concreta en la Propuesta y Anexos |
|:---:|---|:---:|---|
| **TdR-01** | Soportar operación simultánea de `2` sedes con `120` usuarios totales y `30` usuarios concurrentes en hora pico con disponibilidad `>= 99,5 %`. | **Cumple** | Arquitectura centralizada en VPS DigitalOcean (`99,99 %` SLA), parametrización `A5` y diagrama `03-arquitectura-despliegue-powertrack.svg`. |
| **TdR-02** | Presupuesto integral Año 1 (software, hardware, nube y soporte con IVA) igual o inferior al tope de **`$70.000.000 COP`**. | **Cumple** | Presupuesto `02-presupuesto-powertrack.xlsx` (hoja `Presupuesto_Ajustado_v1_1`): **`$46.505.760 COP`**, `$23.494.240 COP` debajo del tope. |
| **TdR-03** | Cumplimiento legal de protección de datos personales (Ley 1581/2012 y Decreto 1074/2015) y seguridad criptográfica de contraseñas. | **Cumple** | Referente `A3`, hash `Bcrypt >= 10`, tokens anti-CSRF, sentencias preparadas, TLS 1.3 y autorización explícita en registro. |
| **TdR-04** | Hardware de recepción en ambas sedes sin atar la compra a marcas monopólicas, con garantía local `>= 12` meses y protección eléctrica. | **Cumple** | Fichas neutras `FT-HW-01` / `FT-HW-02` (`A2`), comparativo TCO `36m` (`B1` Cat. 2) y suministro de 2 Mini PC + 2 UPS 650 VA + 2 lectores USB. |
| **TdR-05** | Copias de seguridad automatizadas fuera del servidor principal con pérdida máxima tolerable (**RPO**) `<= 6 horas` y recuperación `<= 4 horas`. | **Cumple** *(tras ajuste v1.1)* | Ajuste `S1` en Acta `B5`, propagado en `B7` y hoja `Presupuesto_Ajustado_v1_1` (`mysqldump` cifrado cada 6 h a Spaces 250 GB). |
| **TdR-06** | Tiempo de respuesta P95 del tablero administrativo `<= 1.000 ms` y de consultas operativas `<= 200 ms`. | **Cumple** *(tras ajuste v1.1)* | Ajuste `S3` en Acta `B5`, índices compuestos `(estado, fecha_vencimiento)` en MariaDB InnoDB y verificación en pruebas `T11`. |
| **TdR-07** | Capacitación presencial en ambas sedes cubriendo tanto turno diurno como turno nocturno dentro del plazo de 10 semanas. | **Cumple** *(tras ajuste v1.1)* | Ajuste negociado `S2` en Acta `B5`: `+4 h` de capacitación nocturna en semana 10 (`T12`) sin extender la fecha de cierre. |
| **TdR-08** | Integración de pasarela automática de pagos con tarjetas y torniquetes biométricos físicos en la entrega inicial. | **No cumple** *(Excluido justificadamente en V1)* | Sugerencia `S4` rechazada técnicamente en `B5` por superar alcance V1, requerir certificación PCI-DSS/hardware biométrico (`+$18,5M`, `+6 sem`) y quedar documentada para Fase V2. |

---

## 3. Acuerdos de Niveles de Servicio (ANS / SLA) — Versión 1.1 (4 Métricas Medibles)

Las siguientes **4 métricas contractuales** rigen durante los 12 meses de soporte y operación posteriores a la puesta en producción (`H5`), incorporando ya los ajustes de la reunión de validación (`v1.1`):

| # | Métrica ANS | Valor Objetivo Comprometido | Ventana de Medición | Fuente / Instrumento de Medición | Consecuencia / Compensación por Incumplimiento |
|:---:|---|---|---|---|---|
| **1** | **Disponibilidad Mensual del Servicio Web** | **`>= 99,5 %`** mensual (máx. `219 min` = `3 h 39 min` de indisponibilidad no programada al mes) | Mensual (calendario 24/7, excluyendo mantenimientos programados entre 11:00 p. m. y 4:30 a. m. avisados con 48 h) | Monitor HTTP/HTTPS externo (ej. UptimeRobot / sonda cada 60 s sobre endpoint de salud) + registros Apache | **Crédito de servicio sobre la cuota mensual de soporte/nube:**<br>- `99,0 % – 99,49 %`: **10 %** de descuento en la mensualidad.<br>- `< 99,0 %`: **20 %** de descuento en la mensualidad + plan de acción correctivo en 48 h. |
| **2** | **Tiempo de Respuesta Operativo (P95)** | **`<= 200 ms`** en validación de vigencia, login y perfil | Medición continua por muestreo semanal bajo carga nominal (`<= 30` concurrentes) | Logs de tiempo de ejecución Apache/PHP (`%D`) y pruebas de monitoreo sintético | Si el P95 supera `200 ms` durante 3 días consecutivos por causa atribuible al software/BD, corrección de consultas o índices sin costo adicional en <= 5 días hábiles. |
| **3** | **Tiempo de Respuesta Tablero Administrativo (P95)** *(Ajustado v1.1)* | **`<= 1.000 ms`** (`1,0 s`) en reportes y filtros multi-sede | Medición semanal sobre consultas agregadas del dashboard (`admin.php`) | Profiling de SQL MariaDB (*slow query log* umbral `1 s`) y métricas de controlador | Optimización obligatoria de consultas/índices en <= 5 días hábiles sin cargo; si persiste > 15 días, **10 %** de crédito sobre soporte mensual. |
| **4** | **Recuperación ante Fallas (RPO y RTO)** *(RPO ajustado v1.1)* | - **RPO:** **`<= 6 horas`**<br>- **RTO:** **`<= 4 horas`** | Auditoría diaria automática del job `cron` y prueba trimestral de restauración en ambiente aislado | Logs de subida exitosa a DigitalOcean Spaces (`timestamp` cada 6 h) y acta de simulacro de restauración | Incumplimiento de `RPO > 6 h` por falla del script obliga a corrección inmediata (< 4 h); si ocurre pérdida de datos > 6 h o `RTO > 4 h` en incidente crítico, **25 %** de descuento en la mensualidad de soporte y entrega de informe causa raíz. |
