# A5 · Estimación de Condiciones Técnicas — PowerTrack V1 (Variante B)

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Guía 3 · Producto 1 (G3-P1):** Especificaciones técnicas (`RAP 593060`)  
> **Autor:** `@SimonAndresVegaSerrato` · **Variante aplicada:** **B**  
> **Coherencia:** Todos los parámetros se derivan de la Variante B (`120` usuarios totales, `30` concurrentes pico, `2` sedes, `99,5 %` disponibilidad) y sustentan las fichas `FT-SW-01` y `FT-SW-02` de `A2`.

---

## 1. Parámetros Base de Entrada (Variante B)

| Parámetro | Valor | Supuesto Declarado |
|---|---|---|
| Usuarios totales (`U_tot`) | `120` usuarios | 110 socios activos + 6 entrenadores + 4 administradores/recepción distribuidos en 2 sedes. |
| Usuarios concurrentes pico (`U_conc`) | `30` sesiones simultáneas | Hora pico 6:00 p. m.–8:00 p. m. en las 2 sedes (25 % de los usuarios totales conectados al tiempo). |
| Número de sedes (`S`) | `2` sedes | Sede Principal + Sede Norte operando contra instancia centralizada en nube. |
| Disponibilidad objetivo (`D_obj`) | `99,5 %` mensual | Operación diaria de 5:00 a. m. a 10:00 p. m. y acceso autoservicio 24/7. |

---

## 2. Parámetros de Capacidad y Servicio Estimados (7 Parámetros)

| # | Parámetro Técnico | Fórmula o Supuesto Declarado | Resultado Estimado | Ficha Asociada |
|:---:|---|---|---:|:---:|
| **1** | **Tasa de peticiones en hora pico (RPS)** | Supuesto: cada usuario concurrente ejecuta `1` petición HTTP cada `5` segundos (`0,2 req/s`), más `3` assets estáticos cacheados.<br>`RPS_pico = U_conc × 0,2 × 1,5 (factor ráfaga) = 30 × 0,2 × 1,5` | **9 req/s sostenidos** (ráfaga hasta 15 req/s) | `FT-SW-01`, `FT-SW-02` |
| **2** | **Almacenamiento inicial y crecimiento anual (36 meses)** | - **BD MariaDB inicial:** `120` socios × `15 KB` + tablas catálogo + logs = `~50 MB` (`0,05 GB`).<br>- **Fotos de perfil (JPG/PNG):** máx. `2 MB` por socio × `120` = `240 MB` (`0,24 GB`).<br>- **SO + App + Apache + Logs:** `8 GB`.<br>- **Crecimiento anual (30 % nuevos registros/historias + logs):** `+1,5 GB/año`.<br>- **Backups diarios comprimidos (retención 30 días + mensuales):** `~120 MB × 30` = `3,6 GB` (v1.0) o `~14,4 GB` con snapshots cada 6 h (v1.1).<br>- **Total a 36 meses:** `8,3 GB + (1,5 × 3) + 14,4 GB = 27,2 GB` (+ margen 45 % -> `>= 40 GB` SSD en VPS y `250 GB` en Spaces). | **8,3 GB iniciales** · **+1,5 GB/año datos** · **27,2 GB a 36 meses** (dimensionado en **80 GB SSD** + **250 GB Spaces**) | `FT-SW-01`, `FT-SW-02` |
| **3** | **Ancho de banda mensual y enlace por sede** | - Peso promedio de página/consulta dinámica (sin caché): `350 KB` (`0,35 MB`).<br>- Promedio `40` vistas/sesión × `2` sesiones/día × `120` usuarios × `30` días = `288.000` vistas/mes.<br>- `Tráfico_mes = 288.000 × 0,35 MB ≈ 100.800 MB ≈ 98,4 GB/mes` (+ backups remotos ~`45 GB/mes` = **`~145 GB/mes`**; holgura `> 27×` frente a `4.000 GB` incluidos en `FT-SW-02`).<br>- **Pico en sede (15 concurrentes por sede):** `15 × 0,2 req/s × 350 KB × 8 bits ≈ 8,4 Mbps` -> se exige enlace mínimo de **20 Mbps simétricos/asimétricos estables por sede**. | **~145 GB/mes** en VPS (`<= 4 %` de 4 TB) · **>= 20 Mbps** por sede | `FT-SW-02`, `FT-HW-01` |
| **4** | **Disponibilidad mensual y presupuesto de caída** | `Minutos_mes = 30 días × 24 h × 60 min = 43.200 min` (o `730 h × 60 = 43.800 min`).<br>`Indisponibilidad_máx = 43.800 × (1 − 0,995) = 219 min/mes` (**3 horas 39 minutos/mes**). | **>= 99,5 % mensual** (máx. **219 min/mes** de caída total) | `FT-SW-02` |
| **5** | **Tiempo de respuesta objetivo (Latencia P95)** | - Red Colombia -> US-East (`~70 ms RTT` según comparativo B1) + TLS handshake amortizado (`0 ms` keep-alive) + PHP 8.2 Opcache (`~25 ms`) + consulta MariaDB indexada (`~20 ms`) = `~115 ms` típicos.<br>- **Umbral operativo (P95):** `<= 200 ms` en login, perfil y semáforo.<br>- **Umbral reportes agregados dashboard:** `<= 1.500 ms` (v1.0) ajustado a `<= 1.000 ms` (v1.1). | **<= 200 ms** consultas operativas · **<= 1.500 ms** (v1.0) / **<= 1.000 ms** (v1.1) dashboard | `FT-SW-01`, `FT-SW-02` |
| **6** | **Punto Objetivo de Recuperación (RPO)** | - **Línea base v1.0:** Respaldo automático `mysqldump` nocturno diario a las 11:30 p. m. + copia a Object Storage externo.<br>- **Línea ajustada v1.1 (B5/B7):** Respaldo incremental cada `6` horas para minimizar pérdida de registros de caja entre turnos de las 2 sedes. | **<= 24 horas** (v1.0) · **<= 6 horas** (v1.1) | `FT-SW-02` |
| **7** | **Tiempo Objetivo de Recuperación (RTO)** | Suma de: detección de alerta (`15 min`) + aprovisionamiento de snapshot o nuevo Droplet desde imagen (`45 min`) + restauración de último dump `ironforge_gym` (`20 min`) + verificación de pruebas smoke y DNS/TLS (`40 min`) = `120 min` (`2 h`), fijando techo contractual conservador de `4` horas. | **<= 4 horas** (tiempo esperado real ~2 h) | `FT-SW-02` |
