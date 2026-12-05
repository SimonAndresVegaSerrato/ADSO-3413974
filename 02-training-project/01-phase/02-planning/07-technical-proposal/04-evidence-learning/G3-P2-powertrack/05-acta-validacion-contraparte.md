# B5 · Acta de Validación con Contraparte — PowerTrack V1

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Guía 3 · Producto 2 (G3-P2):** Validación de la propuesta técnica (`RAP 593061`)  
> **Documento evaluado:** Propuesta Técnica v1.0 (`03-propuesta-tecnica-v1.0.md`) y Presupuesto v1.0 (`02-presupuesto-powertrack.xlsx`)

---

## 1. Datos de la Reunión de Validación

| Campo | Registro |
|---|---|
| **Fecha y hora de la reunión** | **2026-12-04 · 4:30 p. m. – 5:15 p. m. (COT)** *(realizada antes de la entrega oficial del 2026-12-05 6:00 a. m.)* |
| **Medio** | Sesión sincrónica virtual (videollamada + revisión compartida de repositorio y hoja de cálculo) |
| **Proponente (Autor)** | `@SimonAndresVegaSerrato` — Líder Técnico / Desarrollador PowerTrack V1 |
| **Contraparte (Rol Cliente — distinta del autor)** | `@ironforge-contraparte-sim` — Representante de Gerencia / Contraparte Operativa de *IronForge Gym* (simulación académica validada con contraparte externa al autor) |
| **Objeto de la sesión** | Presentar la Propuesta Técnica v1.0 (`B4`), recoger sugerencias u objeciones, negociar ajustes técnicos/comerciales y acordar los términos finales para emitir la **versión 1.1**. |

---

## 2. Registro de Sugerencias y Objeciones Clasificadas (4 Sugerencias)

Todas las observaciones planteadas por la contraparte durante la presentación se tradujeron en **requisitos verificables**, priorizados y clasificados según su viabilidad técnica y comercial:

| ID | Sugerencia / Objeción de la Contraparte | Requisito Verificable Resultante | Clasificación | Prioridad | Justificación Técnica y Comercial | Efecto en Costo (Año 1) | Efecto en Plazo |
|:---:|---|---|---|:---:|---|---:|---|
| **S1** | *«Un respaldo cada 24 horas es riesgoso para los cobros de la tarde en hora pico; queremos perder máximo un turno si algo pasa.»* | Reducir el **RPO** del sistema de `<= 24 horas` a **`<= 6 horas`** mediante respaldos `mysqldump` cifrados automatizados cada 6 horas hacia DigitalOcean Spaces, verificados en logs diarios. | **Aceptada** | **Alta** | Protege las transacciones de membresía de la jornada pico entre turnos de recepción; técnicamente viable mediante cron incremental sin cambiar la arquitectura VPS ni el motor MariaDB. | **+$640.000** costo base (`$220.000` cron + `$420.000` Spaces/año) -> **+$896.000** precio cliente con margen 15 % e IVA 19 % | `0 días` adicionales (se configura dentro de `T3`/`T12` aprovechando holgura de `T3`) |
| **S2** | *«El personal del turno nocturno (6:00 p. m. – 10:00 p. m.) en las dos sedes no puede asistir en la mañana; necesitamos capacitación adicional en horario nocturno sin correr la fecha de entrega.»* | Incluir **1 jornada adicional de capacitación presencial nocturna (4 horas: 2 h por sede)** en la semana 10, manteniendo intacta la fecha de cierre en `10` semanas. | **Negociada** | **Media** | La contraparte requería cobertura en ambos turnos sin extender el cronograma. Se negocia absorber el horario dentro de la semana 10 en paralelo al cierre de UAT (`T11`/`T12`), reconociendo únicamente las 4 horas adicionales del capacitador. | **+$220.000** costo base (`4 h × $55.000`) -> **+$308.000** precio cliente con margen 15 % e IVA 19 % | `0 días` adicionales (se ejecuta dentro de `T12` sin afectar ruta crítica) |
| **S3** | *«El límite de 1.500 ms para el tablero administrativo es alto cuando el administrador filtra socios de las dos sedes.»* | Reducir el tiempo de respuesta objetivo (P95) del **dashboard administrativo** de `<= 1.500 ms` a **`<= 1.000 ms`** bajo `30` usuarios concurrentes, mediante índices compuestos en `(estado, fecha_vencimiento)` y consultas agregadas optimizadas. | **Aceptada** | **Alta** | Mejora la experiencia gerencial y es alcanzable sin ampliar RAM ni vCPU del VPS, aplicando optimización de índices en MariaDB durante `T9`/`T11`. | **+$220.000** costo base (`4 h` optimización SQL/QA) -> **+$308.000** precio cliente con margen 15 % e IVA 19 % | `0 días` adicionales (incluido en ventana de `T9`/`T11`) |
| **S4** | *«Queremos que en esta misma entrega V1 se integren pagos automáticos con tarjeta vía Stripe/MercadoPago y apertura de torniquetes con huella.»* | Implementar módulo de pasarela de pagos con webhooks + integración física con torniquetes biométricos dentro del contrato y presupuesto V1. | **Rechazada** | **Baja (V2)** | **Argumento técnico y de alcance:** 1) Rompe el alcance congelado de PowerTrack V1 (explícitamente excluido en `POWERTRACK_V1_FUENTE_DE_VERDAD.md`); 2) Requiere certificación PCI-DSS/webhooks en la nube y compra de torniquetes/lectores biométricos (`+$18.500.000 COP` aprox.); 3) Añadiría al menos `+6 semanas`, desbordando el cronograma de `10` semanas y generando alto riesgo de inestabilidad en producción. **Alternativa propuesta:** Dejar documentada la interfaz de pagos para contratarla en una **Fase V2** independiente. | **$0** en V1 (evita sobrecosto de `+$18,5M`) | `0 días` (protege entrega en `10` semanas) |

---

## 3. Resumen de Impacto Consolidado (Propuesta v1.0 → v1.1)

- **Impacto total neto en costo base Año 1 (`S1 + S2 + S3`):** `+$1.080.000 COP` (pasa de `$32.138.400` a `$33.218.400 COP`).
- **Impacto total en Precio Final al Cliente con Margen 15 % e IVA 19 %:** `+$1.512.000 COP` (pasa de `$44.993.760` a **`$46.505.760 COP`**).
- **Verificación contra Tope Variante B (`$70.000.000`):** Sigue cumpliendo con **`$23.494.240 COP` de holgura** bajo el tope máximo.
- **Impacto en Plazo:** Se mantienen las **10 semanas** calendario originales.

---

## 4. Compromisos y Confirmación Escrita de la Contraparte

1. El Proponente (`@SimonAndresVegaSerrato`) emitirá la **Propuesta Técnica v1.1** (`07-propuesta-tecnica-v1.1.md`), actualizará la hoja `Presupuesto_Ajustado_v1_1` en `02-presupuesto-powertrack.xlsx` y propagará los nuevos umbrales (`RPO <= 6 h`, `Dashboard <= 1.000 ms`) en los Acuerdos de Niveles de Servicio (`06-contrato-tdr-ans.md`).
2. La Contraparte acepta expresamente el rechazo técnico de `S4` (reservada para Fase V2) y aprueba las condiciones económicas de la versión v1.1 por **`$46.505.760 COP` (IVA incluido, Año 1)**.

**Confirmación escrita de aceptación:**
> *«En calidad de contraparte revisora del ejercicio de validación para IronForge Gym (`@ironforge-contraparte-sim`), confirmo por escrito la realización de la sesión el 2026-12-04 a las 4:30 p. m., la clasificación de las 4 sugerencias registradas (aceptadas S1 y S3, negociada S2 y rechazada técnicamente S4 para V2) y mi conformidad con los ajustes de costo (+$1.512.000 IVA incl.) y parámetros para la versión 1.1.»*  
> **Firmado digitalmente (usuario/rol):** `@ironforge-contraparte-sim` (Contraparte Cliente) · **Fecha:** `2026-12-04 17:15 COT`  
> **Proponente:** `@SimonAndresVegaSerrato` · **Fecha:** `2026-12-04 17:15 COT`
