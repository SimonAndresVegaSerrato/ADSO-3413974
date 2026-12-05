# A6 · Estimación Preliminar de Condiciones Económicas — PowerTrack V1 (Variante B)

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Guía 3 · Producto 1 (G3-P1):** Especificaciones técnicas (`RAP 593060`)  
> **Autor:** `@SimonAndresVegaSerrato` · **Variante aplicada:** **B** (`Tope Año 1: $70.000.000 COP`)  
> **Archivo de hoja de cálculo con fórmulas vivas:** [`06-estimacion-economica-preliminar.xlsx`](./06-estimacion-economica-preliminar.xlsx)

---

## 1. Método de Estimación Declarado

Para dimensionar el esfuerzo humano y los costos preliminares a **12 y 36 meses** se declaró un método híbrido:
1. **Estimación Bottom-Up por módulos (horas por módulo / EDT):** descomposición completa de PowerTrack V1 en **10 ítems** cubriendo análisis, diseño 3FN, los 5 módulos funcionales, interfaz web, pruebas de seguridad/QA y despliegue en VPS.
2. **Validación por Tres Puntos (PERT):** para cada ítem se estimó escenario Optimista ($O$), Más Probable ($M$) y Pesimista ($P$), calculando las horas esperadas en Excel mediante la fórmula viva `=(O + 4*M + P)/6`.

---

## 2. Resumen de Esfuerzo y Talento Humano (Hoja `Esfuerzo_Talento`)

| Código | Ítem / Módulo | Rol | Horas PERT | Tarifa (COP/h) | Costo (COP) |
|:---:|---|---|---:|---:|---:|
| M01 | Análisis y ajuste documental 2 sedes | Analista / Dev PHP | 24,0 | $45.000 | $1.080.000 |
| M02 | Diseño arquitectura 5 capas y BD 3FN (9 tablas) | Arquitecto / DBA | 32,0 | $55.000 | $1.760.000 |
| M03 | Módulo 1: Autenticación, RBAC, Bcrypt y Anti-CSRF | Dev Backend PHP | 36,0 | $45.000 | $1.620.000 |
| M04 | Módulo 2: Socios, membresías y semáforo | Dev Backend PHP | 48,0 | $45.000 | $2.160.000 |
| M05 | Módulo 3: Entrenadores, cupos e invariante RN-02 | Dev Backend PHP | 32,0 | $45.000 | $1.440.000 |
| M06 | Módulo 4: Historias de transformación y XSS | Dev Frontend / JS | 24,0 | $40.000 | $960.000 |
| M07 | Módulo 5: Dashboard gerencial multi-sede y SQL | Dev Backend PHP | 40,0 | $45.000 | $1.800.000 |
| M08 | Interfaz web responsiva (HTML5/CSS3/JS Vanilla) | Dev Frontend / JS | 48,0 | $40.000 | $1.920.000 |
| M09 | Pruebas unitarias, seguridad y QA funcional | Arquitecto / QA | 32,0 | $55.000 | $1.760.000 |
| M10 | Despliegue VPS, TLS 1.3, backups y entrega | Arquitecto / DevOps | 24,0 | $55.000 | $1.320.000 |
| **TOTAL** | **10 ítems de esfuerzo** | **Equipo Proyecto** | **340,0 h** | — | **$15.820.000** |

---

## 3. Consolidado Preliminar a 12 y 36 Meses (Hoja `Resumen_12_y_36_Meses`)

| Rubro | Categoría | Clasificación | Frecuencia | Total 12 Meses (COP) | Total 36 Meses (COP) |
|---|---|---|---|---:|---:|
| Desarrollo e implantación PowerTrack V1 | Talento humano | Directo | Único | $15.820.000 | $15.820.000 |
| Dominio institucional (`.com`) | Licencias | Directo | Recurrente anual | $60.000 | $180.000 |
| Suite ofimática comercial (2 sedes) | Licencias | Directo | Recurrente mensual | $576.000 | $1.728.000 |
| Equipos recepción (2 Mini PC + 2 UPS + 2 lectores) | Infraestructura / HW | Directo | Único | $4.640.000 | $4.640.000 |
| Aprovisionamiento VPS, TLS y scripts backup | Infraestructura / Nube | Directo | Único | $400.000 | $400.000 |
| Hosting VPS Cloud + Backups + Spaces (33,80 USD/mes) | Operación / Nube | Directo | Recurrente mensual | $1.622.400 | $4.867.200 |
| Energía y conectividad prorrateada (20 % recepción) | Operación | Indirecto | Recurrente mensual | $1.440.000 | $4.320.000 |
| Capacitación presencial 2 sedes y manuales | Capacitación | Directo | Único | $480.000 | $480.000 |
| Soporte técnico y mantenimiento preventivo SW+HW | Soporte | Directo | Recurrente mensual | $4.560.000 | $13.680.000 |
| **SUBTOTAL BASE (SIN CONTINGENCIA NI IVA)** | — | **Directo + Indirecto** | — | **$29.598.400** | **$46.115.200** |
| Reserva preliminar de contingencia (10 % ref. P1) | Contingencia prel. | Directo | Reserva | $2.959.840 | $4.611.520 |
| **TOTAL ESTIMADO ANTES DE IVA** | — | — | — | **$32.558.240** | **$50.726.720** |
| IVA estimado (19 % sobre total con contingencia) | Impuesto | Directo | Al cierre | $6.186.066 | $9.638.077 |
| **TOTAL PRELIMINAR CON IVA** | — | — | — | **$38.744.306** | **$60.364.797** |

- **Rango de error preliminar declarado (`-10 % / +20 %`):** Año 1 entre **$34.869.875** y **$46.493.167 COP** (con IVA); 36 meses entre **$54.328.317** y **$72.437.756 COP**.
- **Validación contra tope Variante B ($70.000.000 Año 1):** Incluso en el extremo superior de `+20 %` (`$46.493.167`), la estimación preliminar Año 1 permanece **$23.506.833 COP por debajo del tope**.

---

## 4. Supuestos y Exclusiones de la Estimación Preliminar

### Supuestos
1. TRM fija de referencia de `$4.000 COP/USD` (Anexo A) para el servicio VPS y Spaces.
2. Las 2 sedes ya cuentan con servicio de internet banda ancha comercial, mobiliario y monitores/cableado eléctrico certificado; se prorratea el 20 % del gasto de energía/internet como costo indirecto.
3. Esta estimación preliminar aplica reserva referencial del 10 %; en el Producto 2 (`B2`) la contingencia se sustituye por el valor exacto calculado desde la matriz de riesgos (`$2.540.000` = `8,58 %`) y se adiciona el margen comercial del proveedor (`15 %` sobre precio).

### Exclusiones
1. Pasarela de pagos automatizada (Stripe/MercadoPago) y torniquetes biométricos físicos (fase V2).
2. Monitores de escritorio nuevos y cableado estructurado de red en sedes.
3. Pauta publicitaria o licencias de software de diseño gráfico comercial no utilizadas en operación.
