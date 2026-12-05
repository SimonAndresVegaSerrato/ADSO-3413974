# B4 · Presentación a la Contraparte y Guion de Negociación — PowerTrack V1

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Guía 3 · Producto 2 (G3-P2):** Presentación de la propuesta técnica (`RAP 593061`)  
> **Autor / Expositor:** `@SimonAndresVegaSerrato` · **Duración total:** `10 minutos` (`10 diapositivas`)  
> **Orden orientado al cliente:** Problema → Beneficio → Solución → Costo → Plazo → Riesgos → Siguientes pasos.

---

## 1. Propósito de la Negociación (Declaración Previa)

| Elemento Estratégico | Definición para PowerTrack V1 (Variante B) |
|---|---|
| **Objetivo de la negociación** | Lograr la aprobación técnica y comercial de **PowerTrack V1** para las 2 sedes de *IronForge Gym* bajo contrato llave en mano con alcance congelado V1, asegurando margen sostenible (`15 %`) y entrega en `10` semanas. |
| **Posición Ideal** | Aprobación de **Propuesta v1.0** (`$44.993.760 COP` IVA incluido Año 1), plazo de `10` semanas, pagos `40 % / 30 % / 30 %`, alcance V1 sin pasarela de pagos ni biometría, y plan de soporte 12 meses. |
| **Posición Mínima Aceptable** | Aceptar ajustes operativos dentro del alcance V1 (ej. reducir RPO a `6 h`, optimizar consultas SQL de tablero o ampliar horas de capacitación en paralelo) sin bajar el margen neto por debajo del **`12 %`**, sin exceder el tope del cliente (`$70.000.000`) ni alargar la entrega más allá de `10–11` semanas, manteniendo la exclusión de V2 (Stripe/torniquetes). |
| **MAAN (Mejor Alternativa a un Acuerdo Negociado)** | Si el cliente exige incluir pasarela de pagos con webhooks y torniquetes biométricos al mismo precio y plazo de V1, no firmar contrato a pérdida: ofrecer únicamente el **licenciamiento e implantación del software core + nube en Fase 1** (sin hardware ni integraciones externas) o posponer el cierre hasta aprobar un anexo formal de Fase 2 con presupuesto adicional (`+$18,5M`). |

---

## 2. Guion de 10 Diapositivas (10 Minutos)

### Diapositiva 1 · Portada y Propósito (0:00 – 0:40)
- **Contenido:** PowerTrack V1 (SIGGS) — Solución integral multi-sede para *IronForge Gym* (2 sedes, 120 usuarios, 30 concurrentes).
- **Guion:** «Buenos días. Hoy presentamos la propuesta técnica y comercial de PowerTrack V1 para unificar la operación de las dos sedes de IronForge Gym con control financiero, seguridad legal y respaldo en la nube.»

### Diapositiva 2 · El Problema que Resolvemos Hoy (0:40 – 1:40)
- **Contenido:** 4 dolores actuales: 1) Fugas de ingresos por membresías vencidas sin alerta; 2) Conflictos al asignar entrenadores en planes `Basic` vs `Pro`/`Elite`; 3) Riesgo legal por contraseñas débiles y falta de política Ley 1581/2012; 4) Ceguera de métricas consolidadas entre Sede Principal y Sede Norte.
- **Guion:** «Hoy el control en hojas sueltas cuesta dinero cada semana en membresías vencidas no detectadas y expone datos de socios ante fallas locales o sanciones de hábeas data.»

### Diapositiva 3 · Beneficios Medibles para el Negocio (1:40 – 2:40)
- **Contenido:** Cero ingresos con membresía roja vencida (semáforo automático); aplicación automática de la regla RN-02 (`Pro`/`Elite` con coach, `Basic` sin coach); dashboard en tiempo real consolidando ambas sedes; cumplimiento total Ley 1581/2012 y Ley 23/1982.
- **Guion:** «Con PowerTrack V1, recepción tarda menos de 200 ms en validar si un socio está al día, gerencia ve la proyección de ingresos en vivo y el negocio queda blindado jurídicamente.»

### Diapositiva 4 · La Solución y Arquitectura Multi-Sede (2:40 – 4:00)
- **Contenido:** Monolito Modular en 5 capas (PHP 8.2 + MariaDB 3FN de 9 tablas + HTML5/WCAG 2.2 AA). Muestra diagrama [`03-arquitectura-despliegue-powertrack.svg`](./03-arquitectura-despliegue-powertrack.svg): 2 estaciones Lenovo ThinkCentre + UPS 650 VA + lector QR en sedes conectadas por HTTPS TLS 1.3 a VPS DigitalOcean (2 vCPU, 4 GB RAM, 80 GB SSD, `127.0.0.1:3306`) + respaldo externo Spaces 250 GB.
- **Guion:** «Comparamos tres proveedores de nube y tres opciones de hardware con TCO a 36 meses. Elegimos DigitalOcean por baja latencia (`~70 ms`) y `99,99 %` SLA, y equipos Lenovo nuevos porque a 3 años resultan `$340.000 COP` más económicos que reacondicionados al incluir fallas y garantía.»

### Diapositiva 5 · Seguridad, Licenciamiento y Cumplimiento Legal (4:00 – 5:00)
- **Contenido:** Bcrypt (`>= 10`), anti-CSRF, sentencias preparadas SQL; consentimiento explícito Ley 1581/2012 + Decreto 1074/2015; software libre/abierto verificado sin contagio copyleft; cesión escrita de derechos patrimoniales al gimnasio (Ley 23/1982 y Decisión 351).
- **Guion:** «El gimnasio recibe propiedad patrimonial del código a la medida sin pagar licencias anuales de motor de BD o servidor web, y con 100 % de licencias verificadas.»

### Diapositiva 6 · Inversión Transparente (Año 1 y 36 Meses) (5:00 – 6:20)
- **Contenido:**
  - Desarrollo modular (`340 h PERT`): `$15.820.000`
  - Hardware 2 sedes (2 Mini PC + 2 UPS + 2 lectores QR): `$4.640.000`
  - Licencias + Nube DigitalOcean + Setup + Operación indirecta: `$4.098.400`
  - Capacitación y soporte técnico 12 meses: `$5.040.000`
  - Contingencia cuantificada de riesgos (`R1–R5`, `8,58 %`): `$2.540.000`
  - **Precio Total Año 1 con margen 15 % e IVA 19 %:** **`$44.993.760 COP`** (**`$25.006.240` por debajo del tope de `$70.000.000`**).
  - **TCO 36 meses con IVA:** `$68.117.280 COP` (`$11.561.760/año` en años 2 y 3).
- **Guion:** «Cada peso del presupuesto está ligado a un nodo del diagrama y respaldado por fórmulas reales. La solución completa del primer año queda 35,7 % por debajo de su tope máximo.»

### Diapositiva 7 · Cronograma de 10 Semanas y Ruta Crítica (6:20 – 7:15)
- **Contenido:** EDT de 12 tareas (`T1` a `T12`), 5 hitos, ruta crítica de `10` semanas (`T1→T2→T5→T6→T7→T9→T11→T12`). Hardware y nube corren en paralelo (`4` semanas de holgura) sin frenar el desarrollo.
- **Guion:** «En la semana 3 ya tenemos la nube y los equipos en sede mientras avanza el módulo de membresías, cerrando pruebas de seguridad y puesta en marcha en semana 10.»

### Diapositiva 8 · Gestión de Riesgos y Acuerdos de Nivel de Servicio (7:15 – 8:10)
- **Contenido:** Top 5 riesgos cubiertos con reserva (`$2.540.000`): migración 3FN, caída VPS, cambios de tarifas, seguridad web y despacho hardware. ANS propuestos: `99,5 %` disponibilidad, `<= 200 ms` operaciones, `RPO <= 24 h` (ajustable), `RTO <= 4 h`.
- **Guion:** «No dejamos los riesgos a la suerte: cada riesgo tiene probabilidad, impacto y acción preventiva, respaldados por ANS medibles con compensación ante incumplimiento.»

### Diapositiva 9 · Manejo de Objeciones Clave (8:10 – 9:15)
- **Contenido:** Resumen visual de las 4 preguntas críticas y respuestas técnicas/financieras (ver Sección 3).
- **Guion:** «Anticipamos sus principales inquietudes sobre pagos en línea, respaldo de datos nocturnos, equipos usados y soporte en sede para resolverlas hoy con transparencia.»

### Diapositiva 10 · Siguientes Pasos y Cierre (9:15 – 10:00)
- **Contenido:** 1) Recoger sugerencias y ajustes en el Acta de Validación; 2) Emitir Propuesta v1.1 y Contrato; 3) Desembolso inicial 40 % e inicio Semana 1 (`T1`).
- **Guion:** «Si les parece, pasamos de inmediato a escuchar sus observaciones y ajustes para dejar cerrada el acta de validación y arrancar la Semana 1.»

---

## 3. Objeciones Anticipadas y Respuestas (4 Objeciones)

| # | Objeción Esperada del Cliente | Respuesta Técnica y Financiera Argumentada |
|:---:|---|---|
| **1** | *«¿Por qué no incluir de una vez pasarela de pagos automática (Stripe/MercadoPago) y torniquetes biométricos dentro de este mismo presupuesto?»* | Integrar pasarela con webhooks y torniquetes biométricos requiere hardware especializado, certificación PCI-DSS / SDK biométrico y `+6 semanas` adicionales (`~$18,5M COP`), rompiendo el plazo de `10` semanas y poniendo en riesgo la estabilidad del núcleo. En V1 la recepción valida el pago al instante y V1 queda modularmente listo para conectar pagos en **Fase V2**. |
| **2** | *«¿Por qué comprar Mini PCs nuevas si las reacondicionadas cuestan $1.100.000 menos al inicio?»* | Porque nuestra matriz TCO a 36 meses (`B1`) demostró que los equipos reacondicionados solo ofrecen 3–6 meses de garantía y, al sumar mantenimiento y reemplazo preventivo en operación de 17 horas diarias, cuestan **`$5.420.000 COP` a 3 años frente a `$5.080.000 COP`** de los equipos Lenovo nuevos con 12 meses de garantía oficial. |
| **3** | *«Un backup diario (RPO 24 h) puede hacer perder los registros de caja del día si el servidor falla a las 8:00 p. m.»* | Excelente observación: podemos ajustar el RPO a **`<= 6 horas`** mediante respaldos incrementales cifrados automáticos a DigitalOcean Spaces cada 6 horas por solo `+4 h` de configuración (`$220.000`) y `+$35.000/mes` de almacenamiento (`+$640.000/año` antes de margen/IVA), manteniendo intacto el plazo de 10 semanas y quedando aún `$23,4M+` por debajo del tope. |
| **4** | *«¿Cómo garantizamos que el tablero administrativo no se vuelva lento cuando crezcan los registros de las dos sedes?»* | Garantizamos índices compuestos B-Tree sobre `(estado, fecha_vencimiento)` en MariaDB InnoDB y agregaciones SQL directas sin cargar filas innecesarias en PHP; además podemos ajustar el ANS del tablero de `1.500 ms` a **`<= 1.000 ms`** con 4 horas de optimización y pruebas de carga previas al lanzamiento. |
