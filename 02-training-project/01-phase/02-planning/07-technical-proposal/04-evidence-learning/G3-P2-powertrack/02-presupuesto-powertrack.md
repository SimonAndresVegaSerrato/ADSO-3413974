# B2 · Presupuesto de Software y Hardware — PowerTrack V1 (Variante B)

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Guía 3 · Producto 2 (G3-P2):** Propuesta técnica y validación (`RAP 593062`)  
> **Autor:** `@SimonAndresVegaSerrato` · **Variante:** **B** (`Tope Año 1: $70.000.000 COP` · `TRM: $4.000` · `IVA: 19 %`)  
> **Hoja de cálculo con fórmulas vivas:** [`02-presupuesto-powertrack.xlsx`](./02-presupuesto-powertrack.xlsx)

---

## 1. Convenciones Financieras Aplicadas (Anexo D)

1. **Separación Software vs. Hardware:** Cada rubro indica explícitamente si corresponde a `Software`, `Hardware`, `Software / Cloud` o `Infraestructura`.
2. **Clasificación de Costos:** Todos los rubros distinguen `Directo` vs. `Indirecto` y periodicidad (`Único`, `Recurrente mensual`, `Recurrente anual`).
3. **Trazabilidad con Arquitectura:** Cada línea liga su gasto con el nodo correspondiente de [`03-arquitectura-despliegue-powertrack.svg`](./03-arquitectura-despliegue-powertrack.svg) o declara su exclusión justificada.
4. **Contingencia desde Riesgos:** Suma exacta de los valores esperados (`Probabilidad × Impacto`) de los riesgos cubiertos con reserva (`R1` a `R5` = **`$2.540.000 COP`**, equivalente a **`8,58 %`** del subtotal, dentro del rango saludable `5 %–15 %`).
5. **Margen sobre el Precio (15 %):** Se declara **margen sobre el precio de venta** (`= Costo_Total / (1 - 0,15)`), no recargo sobre el costo.
6. **IVA (19 %) al final:** Aplicado sobre el Precio de Venta antes de IVA (que ya incorpora Subtotal + Contingencia + Margen).

---

## 2. Presupuesto Consolidado — Versión 1.0 (Hoja `Presupuesto_Consolidado`)

| Categoría | Ámbito | Rubro / Descripción | Clasif. | Periodicidad | Nodo / Componente Diagrama | Año 1 (COP) | Años 2+3 (24m) | TCO 36m (COP) |
|---|---|---|---|---|---|---:|---:|---:|
| **1. Talento humano** | Software | Desarrollo modular PHP 8.2 + BD 3FN + QA (`340 h PERT`) | Directo | Único | Nodo 2 App y Nodo 3 BD | $15.820.000 | $0 | $15.820.000 |
| **2. Licencias** | Software | Dominio web (`.com`) y SSL Let's Encrypt | Directo | Rec. anual | Nodo 2 App (`mod_ssl` / TLS 1.3) | $60.000 | $120.000 | $180.000 |
| **2. Licencias** | Software | Suite ofimática comercial recepción (`2 sedes × $24k/mes`) | Directo | Rec. mensual | Nodo 1 Cliente (Recepción) | $576.000 | $1.152.000 | $1.728.000 |
| **3. Hardware e infraest.** | Hardware | 2 Mini PC Lenovo ThinkCentre (de `B1` Cat. 2) | Directo | Único | Nodo 1 Cliente (Terminales físicas) | $3.800.000 | $0 | $3.800.000 |
| **3. Hardware e infraest.** | Hardware | 2 UPS 650 VA + 2 Lectores QR/código USB (`FT-HW-02`) | Directo | Único | Nodo 1 Cliente (Protección y captura) | $840.000 | $0 | $840.000 |
| **4. Nube y operación** | Software / Cloud | Setup inicial VPS, UFW firewall, TLS 1.3 y scripts `mysqldump` | Directo | Único | Nodo 2 App + Nodo 3 BD | $400.000 | $0 | $400.000 |
| **4. Nube y operación** | Software / Cloud | VPS DigitalOcean 2 vCPU/4 GB + Backups + Spaces (`33,80 USD/mes`) | Directo | Rec. mensual | Nodo 2 App + Nodo 3 BD + Spaces | $1.622.400 | $3.244.800 | $4.867.200 |
| **4. Nube y operación** | Infraestructura | Energía e internet prorrateado 2 sedes (`20 % uso`) | Indirecto | Rec. mensual | Excluido del diagrama (servicio público) | $1.440.000 | $2.880.000 | $4.320.000 |
| **5. Capacitación y soporte** | SW + HW | Capacitación presencial 2 sedes (`$280k SW + $200k HW`) | Directo | Único | Excluido del diagrama (transferencia) | $480.000 | $0 | $480.000 |
| **5. Capacitación y soporte** | SW + HW | Soporte técnico SW (`$350k/mes`) + Mant. HW (`$30k/mes`) | Directo | Rec. mensual | Nodos 1, 2 y 3 (Operación integral) | $4.560.000 | $9.120.000 | $13.680.000 |
| **SUBTOTAL BASE** | **SW + HW** | **Categorías 1 a 5 (sin contingencia ni IVA)** | **Dir. + Ind.** | — | — | **$29.598.400** | **$16.516.800** | **$46.115.200** |
| **6. Contingencia** | Reserva Riesgos | Suma valores esperados riesgos cubiertos (`R1–R5`, `8,58 %`) | Directo | Única Año 1 | Transversal (`R1`–`R5`) | $2.540.000 | $0 | $2.540.000 |
| **COSTO TOTAL PROYECTO** | **SW + HW** | **Subtotal Base + Contingencia** | — | — | — | **$32.138.400** | **$16.516.800** | **$48.655.200** |
| **PRECIO VENTA ANTES DE IVA** | Comercial | **Margen 15 % sobre precio (`= Costo / (1 - 0,15)`)** | — | — | Utilidad Año 1: `$5.671.482` | **$37.809.882** | **$19.431.529** | **$57.241.411** |
| **IVA (19 %)** | Impuesto | `19 %` sobre Precio de Venta antes de IVA | — | Al cierre | — | $7.183.878 | $3.691.991 | $10.875.869 |
| **PRECIO TOTAL CON IVA** | **SW + HW** | **Valor total oferta comercial al cliente** | — | — | **Cumple Tope `$70M` (`$25.006.240` libre)** | **$44.993.760** | **$23.123.520** | **$68.117.280** |

### Desglose Neto Software vs. Hardware (Costo Base Año 1 sin Contingencia)
- **Software y Nube Directo:** `$22.958.400 COP` (`77,6 %`)
- **Hardware e Infraestructura Física Directa:** `$5.200.000 COP` (`17,6 %`: `$4.640.000` equipos + `$200.000` capacitación HW + `$360.000` mant. HW)
- **Costos Indirectos Operación Sedes:** `$1.440.000 COP` (`4,9 %`)

---

## 3. Flujo de Caja Proyectado a 36 Meses (Hoja `Flujo_Caja_36_Meses`)

| Concepto | Año 1 (Meses 1–12) | Año 2 (Meses 13–24) | Año 3 (Meses 25–36) | Total 36 Meses (COP) |
|---|---:|---:|---:|---:|
| Inversión inicial única (Dev + HW + Setup + Cap.) | $21.340.000 | $0 | $0 | $21.340.000 |
| Costos recurrentes operación (VPS + Lic. + Indir. + Sop.) | $8.258.400 | $8.258.400 | $8.258.400 | $24.775.200 |
| Reserva de contingencia (`R1–R5`) | $2.540.000 | $0 | $0 | $2.540.000 |
| **Costo Total Anual (sin margen ni IVA)** | **$32.138.400** | **$8.258.400** | **$8.258.400** | **$48.655.200** |
| Precio Venta antes de IVA (Margen 15 % s/precio) | $37.809.882 | $9.715.765 | $9.715.765 | $57.241.412 |
| IVA (19 %) | $7.183.878 | $1.845.995 | $1.845.995 | $10.875.868 |
| **Desembolso Total Cliente (con IVA)** | **$44.993.760** | **$11.561.760** | **$11.561.760** | **$68.117.280** |

---

## 4. Resumen de Presupuesto Ajustado v1.1 (Post-Validación `B5` y `B7`)

Tras la reunión de validación con la contraparte (`2026-12-04`), se incorporaron en la hoja `Presupuesto_Ajustado_v1_1` los ajustes acordados (`S1`: RPO `6 h`; `S2`: `+4 h` capacitación nocturna; `S3`: optimización SQL dashboard `<= 1.000 ms`):

| Concepto | Versión 1.0 (Año 1) | Delta Acuerdos (`S1+S2+S3`) | Versión 1.1 (Año 1) |
|---|---:|---:|---:|
| Subtotal Base (Categorías 1 a 5) | $29.598.400 | +$1.080.000 | $30.678.400 |
| Contingencia (`R1–R5`) | $2.540.000 | $0 | $2.540.000 |
| **Costo Total Proyecto** | **$32.138.400** | **+$1.080.000** | **$33.218.400** |
| Precio Venta antes de IVA (Margen 15 %) | $37.809.882 | +$1.270.589 | $39.080.471 |
| IVA (19 %) | $7.183.878 | +$241.411 | $7.425.289 |
| **Precio Total Cliente con IVA** | **$44.993.760** | **+$1.512.000** | **$46.505.760** |

- **Verificación final v1.1 vs. Tope Variante B (`$70.000.000`):** **`$46.505.760 <= $70.000.000`** (holgura disponible de **`$23.494.240 COP`**).
