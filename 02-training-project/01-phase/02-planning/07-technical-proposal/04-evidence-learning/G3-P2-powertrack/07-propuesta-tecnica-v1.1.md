# B7 · Propuesta Técnica y Comercial Ajustada — PowerTrack V1 (Versión 1.1)

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Guía 3 · Producto 2 (G3-P2):** Propuesta ajustada con control de cambios (`RAP 593061`)  
> **Proponente:** `@SimonAndresVegaSerrato` · **Contraparte:** `@ironforge-contraparte-sim` (*IronForge Gym*)  
> **Versión:** **`v1.1`** · **Fecha de actualización:** `2026-12-04` *(emitida tras el Acta de Validación `B5`)*  
> **Documento base:** [`03-propuesta-tecnica-v1.0.md`](./03-propuesta-tecnica-v1.0.md)

---

## 1. Control de Cambios (v1.0 → v1.1)

| Versión | Fecha | Autor | Descripción del Cambio Realizado | Documento Origen |
|:---:|:---:|---|---|---|
| **v1.0** | `2026-12-03` | `@SimonAndresVegaSerrato` | Emisión inicial de la Propuesta Técnica (12 secciones), Presupuesto `$44.993.760 COP` (IVA incl., Año 1) y ANS base (`RPO <= 24 h`, `Dashboard <= 1.500 ms`). | `03-propuesta-tecnica-v1.0.md` |
| **v1.1** | `2026-12-04` | `@SimonAndresVegaSerrato` | Incorporación de los acuerdos del Acta de Validación (`S1` aceptada, `S2` negociada, `S3` aceptada y `S4` rechazada técnicamente): ajuste de **RPO a `<= 6 h`**, ajuste de **tiempo de respuesta del dashboard a `<= 1.000 ms`**, inclusión de **`+4 h` de capacitación nocturna** en ambas sedes sin variar plazo de 10 semanas, y actualización del presupuesto Año 1 a **`$46.505.760 COP` (IVA incl.)**. | `05-acta-validacion-contraparte.md` (`B5`) y `Presupuesto_Ajustado_v1_1` (`B2`) |

---

## 2. Tabla de Parámetros Técnicos Ajustados (Antes vs. Después)

| ID Ajuste | Parámetro Modificado | Valor Antes (`v1.0`) | Valor Después (`v1.1`) | Motivo del Ajuste (Origen `B5`) | Impacto en Costo (Año 1) | Impacto en Plazo | Impacto en Riesgo |
|:---:|---|---|---|---|---:|---|---|
| **AJ-01** (`S1`) | **Punto Objetivo de Recuperación (RPO)** en respaldos de base de datos | `<= 24 horas` (1 backup diario a las 11:30 p. m.) | **`<= 6 horas`** (4 respaldos incrementales cifrados/día hacia Spaces S3) | Proteger las transacciones de cobro y renovaciones de las 2 sedes ocurridas en horario diurno y pico vespertino. | **+$640.000** costo base (`$220.000` cron + `$420.000` Spaces/año) -> **+$896.000** precio cliente con margen e IVA | `0` días adicionales (configuración dentro de holgura de `T3` / `T12`) | **Positivo (reduce riesgo):** disminuye en 75 % la ventana máxima de pérdida de datos ante falla crítica del nodo BD. |
| **AJ-02** (`S3`) | **Tiempo de respuesta P95 del Dashboard Administrativo** (`ANS`) | `<= 1.500 ms` (`1,5 s`) | **`<= 1.000 ms`** (`1,0 s`) bajo `30` usuarios concurrentes | Agilizar la consulta gerencial multi-sede y los filtros de socios vencidos en hora pico sin cambiar hardware VPS. | **+$220.000** costo base (`4 h` optimización SQL / índices compuestos) -> **+$308.000** precio cliente con margen e IVA | `0` días adicionales (absorbido en `T9` y pruebas `T11`) | **Neutro/Controlado:** requiere verificación obligatoria de índices en `T11` antes del paso a producción. |
| **AJ-03** (`S2`) | **Cobertura de Capacitación Presencial en Sedes** | `1` jornada diurna general (`$480.000` en Cat. 5) | **Jornada diurna + `4 horas` adicionales en turno nocturno** (`2 h` por sede, `$700.000` total cap.) | El personal operativo de cierre (6:00 p. m.–10:00 p. m.) de ambas sedes no puede asistir en horario de la mañana. | **+$220.000** costo base (`4 h × $55.000`) -> **+$308.000** precio cliente con margen e IVA | `0` días adicionales (ejecutado en paralelo durante Semana 10 `T12`) | **Positivo (reduce riesgo R6):** mitiga aún más la baja adopción inicial en ambos turnos de recepción. |

- **Sugerencia rechazada con fundamento técnico (`S4`):** Se mantiene **fuera del alcance v1.1** la integración con pasarela de pagos automática (Stripe/MercadoPago) y torniquetes biométricos físicos, debido a incompatibilidad con el alcance congelado V1, necesidad de certificación PCI-DSS/hardware (`+$18.500.000 COP`) y extensión de `+6 semanas` de cronograma. Queda documentada como **propuesta futura Fase V2**.

---

## 3. Propagación en Especificaciones, Arquitectura y ANS

1. **Propagación en Fichas Técnicas (`G3-P1 A2` y `A5`):**
   - Ficha `FT-SW-01` (característica #4): tiempo de respuesta P95 tablero administrativo fijado en **`<= 1.000 ms`**.
   - Ficha `FT-SW-02` (característica #7): capacidad de respaldo configurada para **`RPO <= 6 horas`**.
2. **Propagación en Arquitectura (`03-arquitectura-despliegue-powertrack.svg`):**
   - El artefacto `Cron mysqldump cifrado` en el Nodo 3 (`MariaDB`) opera con frecuencia cada `6` horas hacia `DigitalOcean Spaces S3 (250 GB)`.
3. **Propagación en ANS Contractual (`06-contrato-tdr-ans.md`):**
   - Métrica #3 del ANS actualizada a `<= 1.000 ms` con monitoreo en *slow query log* `1 s`.
   - Métrica #4 del ANS actualizada a `RPO <= 6 horas` y `RTO <= 4 horas`, con crédito de `25 %` ante pérdida superior a `6 horas`.

---

## 4. Resumen Económico y Condiciones Comerciales Vigentes (Versión 1.1)

Propagación exacta desde la hoja `Presupuesto_Ajustado_v1_1` de [`02-presupuesto-powertrack.xlsx`](./02-presupuesto-powertrack.xlsx):

| Concepto Financiero (Año 1) | Versión 1.0 | Ajuste Neto (`AJ-01 + AJ-02 + AJ-03`) | Versión 1.1 (Vigente) |
|---|---:|---:|---:|
| 1. Talento humano (incl. `+4 h` cron RPO + `4 h` opt. SQL) | $15.820.000 | +$440.000 | **$16.260.000** |
| 2. Licencias (Dominio + Ofimática 2 sedes) | $636.000 | $0 | **$636.000** |
| 3. Hardware e infraestructura física (2 Mini PC + 2 UPS + 2 lectores) | $4.640.000 | $0 | **$4.640.000** |
| 4. Nube y operación (Setup + VPS + Spaces RPO 6h + Indirecto sedes) | $3.462.400 | +$420.000 | **$3.882.400** |
| 5. Capacitación y soporte (incl. `+4 h` cap. nocturna + 12m soporte) | $5.040.000 | +$220.000 | **$5.260.000** |
| **Subtotal Base (Categorías 1 a 5)** | **$29.598.400** | **+$1.080.000** | **$30.678.400** |
| 6. Reserva de Contingencia (`R1–R5`) | $2.540.000 | $0 | **$2.540.000** |
| **Costo Total del Proyecto** | **$32.138.400** | **+$1.080.000** | **$33.218.400** |
| Precio de Venta antes de IVA (Margen 15 % s/precio `= Costo / 0,85`) | $37.809.882 | +$1.270.589 | **$39.080.471** |
| IVA (19 %) | $7.183.878 | +$241.411 | **$7.425.289** |
| **PRECIO TOTAL AL CLIENTE (CON IVA) v1.1** | **$44.993.760** | **+$1.512.000** | **$46.505.760** |

### Hitos de Pago Actualizados (v1.1) y Verificación de Tope
- **Desembolso 1 (40 % a la firma):** `$18.602.304 COP`
- **Desembolso 2 (30 % en Hito H3):** `$13.951.728 COP`
- **Desembolso 3 (30 % en Hito H5 / UAT):** `$13.951.728 COP`
- **Cumplimiento Tope Variante B (`$70.000.000 COP`):** **`$46.505.760 <= $70.000.000`** (**`$23.494.240 COP` de holgura** bajo el tope máximo).
- **Plazo final de entrega:** Se conservan intactas las **10 semanas calendario** (`T1` a `T12`).
