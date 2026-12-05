# B1 · Análisis Comparativo de Proveedores — PowerTrack V1 (Variante B)

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Guía 3 · Producto 2 (G3-P2):** Propuesta técnica y validación (`RAP 593062`)  
> **Autor:** `@SimonAndresVegaSerrato` · **Variante:** **B** (`120` usuarios, `30` concurrentes, `2` sedes, `99,5 %` disp.)  
> **Hoja de cálculo con fórmulas vivas:** [`01-comparativo-proveedores.xlsx`](./01-comparativo-proveedores.xlsx)  
> **Fecha de consulta de precios y fichas de mercado:** `2026-12-05` · **TRM:** `$4.000 COP / USD`

---

## 1. Categoría 1: Infraestructura Cloud (VPS + Backups + Almacenamiento S3)

**Especificación normalizada obligatoria (de Ficha `FT-SW-02` en G3-P1):** `>= 2` vCPU, `>= 4` GB RAM, `>= 40` GB SSD/NVMe, `>= 4` TB transferencia/mes, IPv4 dedicada, snapshots automáticos + almacenamiento externo para respaldos (`>= 100` GB), latencia desde Colombia `<= 90` ms y SLA `>= 99,5 %`.

### 1.1 Cuadro Comparativo y TCO a 36 Meses (Hoja `Cat1_Cloud_VPS`)

| Alternativa Real | Estado | Especificación Normalizada | Costo Base (USD/mes) | Backups + Obj. Storage (USD/mes) | Total Mensual (COP) | Setup Único (COP) | TCO 36 Meses (COP sin IVA) | Evidencia y Fecha de Consulta |
|---|---|---|---:|---:|---:|---:|---:|---|
| **DigitalOcean Basic Droplet + Spaces** | **RECOMENDADA** | 2 vCPU, 4 GB RAM, 80 GB SSD, 4 TB + Backups 20 % + Spaces 250 GB | USD 24,00 | USD 9,80 | $135.200 | $400.000 | **$5.267.200** | `2026-12-05` · https://www.digitalocean.com/pricing |
| **Linode (Akamai) 4 GB + Object Storage** | **Mejor descartada** | 2 vCPU, 4 GB RAM, 80 GB SSD, 4 TB + Backups ($5) + Obj. 250 GB ($5) | USD 24,00 | USD 10,00 | $136.000 | $400.000 | **$5.296.000** | `2026-12-05` · https://www.linode.com/pricing/ |
| **Hetzner Cloud CX23 + Storage Box** | Descartada | 2 vCPU, 4 GB RAM, 40 GB NVMe, 20 TB + Backups 20 % + Storage Box 100 GB | USD 6,50 | USD 5,30 | $47.200 | $400.000 | $2.099.200 | `2026-12-05` · https://www.hetzner.com/cloud/ |

### 1.2 Matriz Ponderada de Criterios (Pesos suman 100 %)

| Criterio de Evaluación | Peso | DigitalOcean (1–5) | Pond. DO | Linode (1–5) | Pond. Linode | Hetzner (1–5) | Pond. Hetzner | Justificación Objetiva |
|---|---:|---:|---:|---:|---:|---:|---:|---|
| 1. Latencia desde Colombia (`<= 90 ms`) | 25 % | 5 | 1,25 | 4 | 1,00 | 2 | 0,50 | Datacenters US-East (NYC/MIA ~70 ms) vs Europa (~175 ms en CX23). |
| 2. TCO a 36 meses y predictibilidad | 25 % | 4 | 1,00 | 4 | 1,00 | 5 | 1,25 | Hetzner es el más económico; DO y Linode son prácticamente equivalentes. |
| 3. SLA de disponibilidad (`>= 99,5 %`) | 20 % | 5 | 1,00 | 5 | 1,00 | 4 | 0,80 | DO y Linode respaldan `99,99 %` de disponibilidad mensual contractual. |
| 4. Integración de backups y Spaces S3 | 15 % | 5 | 0,75 | 4 | 0,60 | 3 | 0,45 | Backups automáticos + Spaces S3 gestionables desde una sola consola. |
| 5. Documentación LAMP/PHP y soporte | 15 % | 5 | 0,75 | 4 | 0,60 | 3 | 0,45 | Amplia documentación técnica para PHP 8.2/MariaDB y soporte ágil. |
| **TOTAL PONDERADO** | **100 %** | — | **4,75** | — | **4,20** | — | **3,45** | **Recomendada: DigitalOcean (4,75 / 5,00)** |

### 1.3 Decisión y Justificación de Descarte (Categoría 1)
- **Se recomienda DigitalOcean (`4,75 / 5,00`, TCO 36m = `$5.267.200 COP`):** Cumple holgadamente la ficha `FT-SW-02` (`80 GB SSD` >= `40 GB`), ofrece `99,99 %` SLA superior al `99,5 %` de Variante B, mantiene latencia baja hacia ambas sedes en Colombia y simplifica los respaldos RPO `<= 24 h / 6 h`.
- **Por qué se descarta la mejor descartada (Linode / Akamai, `4,20 / 5,00`, TCO 36m = `$5.296.000 COP`):** Aunque tiene especificaciones idénticas y TCO apenas `$28.800 COP` superior en 3 años, DigitalOcean supera en facilidad de integración Spaces S3 para backups automáticos y ecosistema de soporte para despliegues LAMP.
- **Por qué se descarta Hetzner (`3,45 / 5,00`):** Su línea CX costo-optimizada reside principalmente en Europa (Alemania/Finlandia), duplicando la latencia de red desde Colombia (`~175 ms` RTT), lo que compromete la meta de `<= 200 ms` en consultas operativas de `FT-SW-01`.

---

## 2. Categoría 2: Estaciones de Trabajo / Terminales de Recepción × 2 Sedes

**Especificación normalizada obligatoria (de Ficha `FT-HW-01` en G3-P1):** `2` unidades (1 por sede, Variante B), procesador `>= 4` núcleos (`>= 3,3 GHz`), `>= 16` GB RAM, `>= 512` GB SSD NVMe, puerto `1 Gbps` Ethernet + Wi-Fi, garantía local mínima `12` meses.

### 2.1 Cuadro Comparativo y TCO a 36 Meses (Hoja `Cat2_Equipos_Sedes`)

| Alternativa Real | Estado | Especificación Normalizada | Valor Unit. (COP) | Unidades | Adquisición (COP) | Mant. Prev. 36m (COP) | Capacit. HW (COP) | TCO 36 Meses (COP sin IVA) | Evidencia y Fecha de Consulta |
|---|---|---|---:|---:|---:|---:|---:|---:|---|
| **Lenovo ThinkCentre Neo / Tiny Corporativo Nuevo** | **RECOMENDADA** | Core i5 12ª/13ª gen, 16 GB RAM, 512 GB NVMe, GbE LAN, 12m gar. | $1.900.000 | 2 | $3.800.000 | $1.080.000 | $200.000 | **$5.080.000** | `2026-12-05` · https://www.digitalstore.com.co/ y https://www.mercadolibre.com.co/ |
| **Equipo Corporativo Reacondicionado Grado A** | **Mejor descartada** | Core i5 8ª gen, 16 GB RAM, 512 GB SSD, GbE LAN, 3–6m gar. | $1.350.000 | 2 | $2.700.000 | $2.520.000 | $200.000 | **$5.420.000** | `2026-12-05` · https://www.mercadolibre.com.co/ |
| **MSI Cubi / ASUS NUC Corporativo Nuevo** | Descartada | Core i5 12ª/13ª gen, 16 GB RAM, 512 GB NVMe, GbE LAN, 12m gar. | $2.150.000 | 2 | $4.300.000 | $1.080.000 | $200.000 | $5.580.000 | `2026-12-05` · https://www.digitalstore.com.co/ |

### 2.2 Matriz Ponderada de Criterios (Pesos suman 100 %)

| Criterio de Evaluación | Peso | Lenovo (1–5) | Pond. Lenovo | Reacond. (1–5) | Pond. Reac. | MSI/NUC (1–5) | Pond. MSI | Justificación Objetiva |
|---|---:|---:|---:|---:|---:|---:|---:|---|
| 1. Garantía local y confiabilidad 17h/día | 25 % | 5 | 1,25 | 2 | 0,50 | 4 | 1,00 | Equipo nuevo 12m garantía oficial vs 3–6m en reacondicionado. |
| 2. TCO a 36 meses (incl. mantenimiento) | 25 % | 5 | 1,25 | 4 | 1,00 | 3 | 0,75 | Menor TCO total a 36 meses (`$5.080.000`) gracias a menor tasa de falla. |
| 3. Desempeño y eficiencia energética | 20 % | 5 | 1,00 | 3 | 0,60 | 5 | 1,00 | Procesadores recientes consumen menos energía en jornada continua. |
| 4. Red Gigabit estable y compatibilidad SO | 15 % | 5 | 0,75 | 4 | 0,60 | 4 | 0,60 | Controlador Intel Gigabit estable para sesiones persistentes. |
| 5. Disponibilidad de repuestos en Colombia | 15 % | 5 | 0,75 | 3 | 0,45 | 3 | 0,45 | Alta disponibilidad de partes corporativas ThinkCentre en el país. |
| **TOTAL PONDERADO** | **100 %** | — | **5,00** | — | **3,15** | — | **3,80** | **Recomendada: Lenovo ThinkCentre (5,00 / 5,00)** |

### 2.3 Decisión y Justificación de Descarte (Categoría 2)
- **Se recomienda Lenovo ThinkCentre Neo/Tiny Corporativo (`5,00 / 5,00`, TCO 36m = `$5.080.000 COP`):** Ofrece la mejor relación costo-beneficio a 36 meses, garantía completa de 12 meses exigida por `FT-HW-01` y menor consumo eléctrico en jornadas de 5:00 a. m. a 10:00 p. m.
- **Por qué se descarta la mejor descartada (Reacondicionado Grado A, `3,15 / 5,00`, TCO 36m = `$5.420.000 COP`):** Aunque su precio inicial es `$1.100.000 COP` menor en las 2 unidades, solo ofrece garantía de 3 a 6 meses y al proyectar mantenimiento correctivo y reemplazo preventivo de SSD/fuente en 36 meses (`$2.520.000 COP`), su **TCO a 36 meses resulta `$340.000 COP` más caro** que el equipo nuevo, además de introducir mayor riesgo de caída en recepción.
- **Por qué se descarta MSI Cubi / ASUS NUC (`3,80 / 5,00`, TCO 36m = `$5.580.000 COP`):** Especificaciones equivalentes pero `$500.000 COP` más costoso en adquisición inicial y menor red local de repuestos.
