# A2 · Fichas Técnicas Diligenciadas — PowerTrack V1 (Variante B)

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Guía 3 · Producto 1 (G3-P1):** Especificaciones técnicas (`RAP 593060`)  
> **Autor:** `@SimonAndresVegaSerrato` · **Variante aplicada:** **B** (`120` usuarios totales, `30` concurrentes pico, `2` sedes, `99,5 %` disponibilidad mensual)  
> **Formato utilizado:** Plantilla propia de **14 campos** definida en [`01-formato-ficha-tecnica.md`](./01-formato-ficha-tecnica.md).  
> **Política de neutralidad:** Ninguna ficha exige una marca comercial como requisito obligatorio; las interfaces y protocolos se especifican mediante estándares abiertos.

---

## Ficha 1 · `FT-SW-01` — Software de Gestión Integral de Gimnasio (PowerTrack V1)

| Campo | Especificación |
|---|---|
| **1. Código de Ficha** | `FT-SW-01` |
| **2. Nombre Genérico** | Aplicación Web Modular de Gestión de Gimnasios (Software propio PowerTrack V1) |
| **3. Categoría / Tipo** | Software a la medida (Aplicación web monolítica modular en 5 capas) |
| **4. Versión y Fecha** | v1.0 · 2026-12-05 |
| **5. Descripción Funcional** | Sistema web multi-sede que gestiona registro de socios, autenticación multirrol (`admin`, `entrenador`, `miembro`), control de vigencias con semaforización automática, asignación de entrenadores según invariante de planes (`Basic`, `Pro`, `Elite`, `Day Pass`, `15 Días`), historias de transformación y tablero gerencial de métricas. |
| **6. Requisitos y Variante** | RF-01 a RF-12; RNF-01 a RNF-06 · **Variante B:** 120 usuarios totales, 30 concurrentes pico, 2 sedes, 99,5 % disponibilidad. |
| **8. Cantidad Requerida** | 1 (una) solución de software desplegada en instancia centralizada multi-sede |
| **9. Unidad de Medida** | Licencia de software propietario a la medida (cesión patrimonial escrita para 2 sedes) |
| **10. Normas y Estándares** | Ley 1581 de 2012 y Decreto 1074 de 2015; Ley 23 de 1982; Decisión Andina 351 de 1993; Ley 1273 de 2009; ISO/IEC 25010:2011; WCAG 2.2 nivel AA. |
| **11. Garantía y Soporte** | Garantía correctiva de 6 meses sobre defectos de código posteriores a la entrega a satisfacción + plan de soporte técnico y mantenimiento de 12 meses renovable. |
| **12. Compatibilidad** | Motor PHP 8.2+ (PSR-4), servidor web HTTP/HTTPS (Apache 2.4 / Nginx), SGBD relacional SQL compatible con MariaDB 10.4+ / MySQL 8.0 (InnoDB), navegadores web estándar HTML5/CSS3/ES6+. |
| **13. Restricciones / Exclusiones** | Excluye pasarela de pagos con webhooks automáticos, torniquetes biométricos físicos y aplicación móvil nativa (reservados para fase V2). Requiere conexión HTTPS TLS 1.3 en producción. |
| **14. Observaciones y Aceptación** | Se acepta tras aprobar el 100 % de las pruebas de aceptación UAT de los 12 RF, verificación de esquema 3FN (9 tablas) y validación de protección Bcrypt, CSRF y sentencias preparadas. |

### 7. Características Técnicas Medibles — `FT-SW-01`
| # | Característica | Valor Exigido | Unidad | Método de Verificación |
|---|---|---|---|---|
| 1 | Capacidad de usuarios registrados | >= 120 | usuarios totales | Carga de prueba con 120 cuentas activas en tabla `usuarios`/`socios` y consulta de conteo SQL. |
| 2 | Concurrencia simultánea soportada | >= 30 | sesiones activas simultáneas | Prueba de carga HTTP con 30 hilos concurrentes durante 5 minutos sin errores HTTP 5xx. |
| 3 | Tiempo de respuesta consultas operativas (P95) | <= 200 | milisegundos (ms) | Registro de latencia promedio/P95 en herramientas de prueba de carga sobre endpoints `login`, `perfil` y `vigencia`. |
| 4 | Tiempo de respuesta tablero administrativo (P95) | <= 1.500 (v1.0) / <= 1.000 (v1.1) | milisegundos (ms) | Medición de tiempo de ejecución en navegador/DevTools y profiling de consultas SQL en `admin/dashboard`. |
| 5 | Factor de costo hash de contraseñas | >= 10 | rondas Bcrypt (`cost`) | Inspección de código fuente (`password_hash(..., PASSWORD_BCRYPT)`) y verificación de longitud/prefijo `$2y$10$`. |
| 6 | Cobertura funcional y estructura de datos | 12 RF y 9 | requisitos / tablas en 3FN | Ejecución del script DDL `05-script-creacion-powertrack.sql` y checklist de trazabilidad G1/G2/G3. |
| 7 | Nivel de accesibilidad de interfaz web | >= AA (contraste >= 4,5:1) | nivel WCAG 2.2 | Auditoría automática en navegador con Lighthouse / axe DevTools sobre vistas públicas y paneles. |

---

## Ficha 2 · `FT-SW-02` — Servicio de Alojamiento Cloud (VPS) y Respaldos Gestionados

| Campo | Especificación |
|---|---|
| **1. Código de Ficha** | `FT-SW-02` |
| **2. Nombre Genérico** | Servicio de Servidor Virtual Privado (VPS Linux) con Almacenamiento de Respaldos en Nube |
| **3. Categoría / Tipo** | Servicio de Infraestructura en la Nube (IaaS / Hosting gestionado por suscripción) |
| **4. Versión y Fecha** | v1.0 · 2026-12-05 |
| **5. Descripción Funcional** | Aloja el servidor web Apache 2.4 + PHP 8.2+ y el motor MariaDB 10.4+ (ligado a `127.0.0.1`) que atienden simultáneamente las 2 sedes del gimnasio, junto con snapshots semanales y almacenamiento externo cifrado para respaldos diarios de base de datos. |
| **6. Requisitos y Variante** | RNF-02, RNF-03, RNF-04, RNF-06 · **Variante B:** 30 concurrentes pico entre 2 sedes, disponibilidad objetivo `>= 99,5 %` mensual. |
| **8. Cantidad Requerida** | 1 (un) nodo VPS de producción + 1 (un) repositorio de almacenamiento S3/Object Storage para respaldos |
| **9. Unidad de Medida** | Suscripción mensual por instancia virtual (contrato a 12 y 36 meses) |
| **10. Normas y Estándares** | Ley 1581 de 2012 y Decreto 1074 de 2015 (acuerdo de transmisión de datos con encargado de nube); ISO/IEC 27001:2022 (controles de backup y cifrado). |
| **11. Garantía y Soporte** | Acuerdo de nivel de servicio (SLA) del proveedor `>= 99,9 %` en infraestructura y soporte de tickets 24/7 con reposición automática de hipervisor ante falla física. |
| **12. Compatibilidad** | Sistema operativo Linux LTS x86_64 (Ubuntu 24.04 LTS o Debian 12), soporte IPv4 dedicada, acceso administrativo SSH con llave pública, API S3-compatible para envío de backups. |
| **13. Restricciones / Exclusiones** | No exige proveedor comercial específico en la ficha; el comparativo (`B1`) evalúa proveedores reales que cumplan estas cotas. Excluye administración de red física local de las sedes. |
| **14. Observaciones y Aceptación** | Se acepta tras comprobar latencia desde Colombia `<= 90 ms`, puerto 3306 cerrado al exterior (`ss -tlnp`), certificado TLS 1.3 activo y restauración exitosa de un dump de prueba. |

### 7. Características Técnicas Medibles — `FT-SW-02`
| # | Característica | Valor Exigido | Unidad | Método de Verificación |
|---|---|---|---|---|
| 1 | Cómputo virtual asignado | >= 2 | vCPU dedicadas o compartidas | Verificación en consola del proveedor y comando `nproc` en terminal SSH. |
| 2 | Memoria RAM asignada | >= 4 | GiB | Verificación mediante comando `free -m` (`>= 3900 MiB` útiles). |
| 3 | Almacenamiento primario rápido | >= 40 | GB SSD / NVMe | Inspección con `df -h /` y prueba de escritura secuencial básica. |
| 4 | Transferencia de datos mensual incluida | >= 4.000 | GB / mes (4 TB) | Validación en la ficha técnica comercial publicada por el proveedor. |
| 5 | Disponibilidad mensual garantizada (SLA) | >= 99,5 (deseable >= 99,9) | % mensual | Contrato de SLA publicado por el proveedor y monitoreo HTTP externo mensual. |
| 6 | Latencia de red desde Colombia | <= 90 | milisegundos (ms RTT) | Pruebas `ping` / `curl -w "%{time_connect}"` hacia la región seleccionada (costa este EE. UU.). |
| 7 | Capacidad externa de respaldo y RPO | >= 100 GB · RPO <= 24 (v1.0) / <= 6 (v1.1) | GB · horas | Verificación de bucket/Spaces activo y ejecución programada de `cron` + registro de fecha del último dump. |

---

## Ficha 3 · `FT-HW-01` — Estación de Trabajo / Terminal de Recepción Compacta

| Campo | Especificación |
|---|---|
| **1. Código de Ficha** | `FT-HW-01` |
| **2. Nombre Genérico** | Computador Terminal Compacto de Escritorio (Mini PC o SFF Empresarial) para Recepción |
| **3. Categoría / Tipo** | Hardware de usuario final (Nodo 1: Cliente en cada sede) |
| **4. Versión y Fecha** | v1.0 · 2026-12-05 |
| **5. Descripción Funcional** | Equipo físico instalado en el mostrador de recepción de cada una de las 2 sedes para operar PowerTrack V1 en jornada continua (5:00 a. m. – 10:00 p. m.), atender consultas de vigencia, registrar socios, capturar fotografías y emitir reportes administrativos. |
| **6. Requisitos y Variante** | RF-01, RF-03, RF-04, RF-09, RF-10; RNF-04 · **Variante B:** `2` sedes -> 1 equipo principal por sede. |
| **8. Cantidad Requerida** | 2 |
| **9. Unidad de Medida** | Unidad física completa (equipo terminal) |
| **10. Normas y Estándares** | Certificación eléctrica/seguridad vigente (CE / FCC / UL o equivalente RETIE en adaptador de corriente) y eficiencia energética Energy Star o equivalente. |
| **11. Garantía y Soporte** | Garantía mínima de 12 meses en Colombia contra defectos de fabricación, con reemplazo o soporte local en <= 48 horas hábiles. |
| **12. Compatibilidad** | Arquitectura x86_64 compatible con Windows 11 Pro o Ubuntu Desktop 24.04 LTS, al menos 4 puertos USB (2 USB 3.x), salida de video HDMI/DisplayPort para monitor estándar y puerto RJ-45 Gigabit Ethernet. |
| **13. Restricciones / Exclusiones** | No exige marca ni modelo comercial; los equipos reacondicionados sin garantía mínima de 12 meses quedan penalizados en el comparativo (`B1`) por riesgo operativo en jornada de 17 h/día. |
| **14. Observaciones y Aceptación** | Se recibe encendido en sitio con arranque del sistema operativo, conexión Ethernet estable, acceso verificado por HTTPS al servidor PowerTrack y lectura sin fallos de periféricos USB. |

### 7. Características Técnicas Medibles — `FT-HW-01`
| # | Característica | Valor Exigido | Unidad | Método de Verificación |
|---|---|---|---|---|
| 1 | Núcleos físicos / hilos del procesador | >= 4 núcleos (>= 8 hilos) | núcleos / hilos x86_64 | Inspección en BIOS/UEFI o `msinfo32` / `lscpu` al recibir el equipo. |
| 2 | Frecuencia turbo mínima del procesador | >= 3,3 | GHz | Verificación en hoja de especificaciones del procesador y prueba bajo carga. |
| 3 | Memoria RAM instalada | >= 16 | GB DDR4 o DDR5 | Comprobación en sistema operativo (`>= 15,5 GB` disponibles). |
| 4 | Almacenamiento interno sólido | >= 512 | GB SSD NVMe | Revisión de capacidad nominal y estado SMART (`100 %` saludable, `0` sectores reasignados). |
| 5 | Conectividad cableada de red | >= 1.000 (1 Gbps) | Mbps (RJ-45 Gigabit) | Verificación de enlace negociado a `1000 Mbps Full Duplex` en propiedades de red. |
| 6 | Conectividad inalámbrica de respaldo | >= Wi-Fi 5 (802.11ac) | estándar IEEE 802.11 | Prueba de detección y conexión a red Wi-Fi administrativa de respaldo. |
| 7 | Tiempo de arranque hasta escritorio | <= 25 | segundos | Medición con cronómetro desde pulsación de encendido hasta pantalla de inicio de sesión. |

---

## Ficha 4 · `FT-HW-02` — Kit de Respaldo Eléctrico (UPS) y Lector de Código/QR USB

| Campo | Especificación |
|---|---|
| **1. Código de Ficha** | `FT-HW-02` |
| **2. Nombre Genérico** | Sistema de Alimentación Ininterrumpida (UPS Interactiva) + Lector Óptico USB 1D/2D |
| **3. Categoría / Tipo** | Infraestructura de protección eléctrica y periférico de captura en sede |
| **4. Versión y Fecha** | v1.0 · 2026-12-05 |
| **5. Descripción Funcional** | Protege las terminales de recepción (`FT-HW-01`) y el enrutador de cada sede frente a microcortes y picos de voltaje, evitando pérdida de sesión de caja; el lector óptico agiliza la búsqueda del socio por número de documento o código en recepción. |
| **6. Requisitos y Variante** | RF-03, RF-10; RNF-04 · **Variante B:** `2` sedes -> 1 kit por sede. |
| **8. Cantidad Requerida** | 2 |
| **9. Unidad de Medida** | Kit (1 UPS + 1 lector óptico USB por sede) |
| **10. Normas y Estándares** | Normativa eléctrica colombiana RETIE aplicable a equipos de protección, estándar HID USB Plug & Play sin controladores propietarios. |
| **11. Garantía y Soporte** | Garantía mínima de 12 meses en electrónica y batería sellada de UPS, y 12 meses en lector óptico. |
| **12. Compatibilidad** | Salida eléctrica estándar NEMA 5-15R (110–120 VCA / 60 Hz Colombia); lector con interfaz USB-A emulación teclado (USB-HID) compatible con cualquier navegador web sin software adicional. |
| **13. Restricciones / Exclusiones** | No sustituye una planta eléctrica de respaldo prolongado; su función es sostener la operación ante microcortes o permitir cierre ordenado sin corrupción de datos. Excluye cableado eléctrico estructural de la sede. |
| **14. Observaciones y Aceptación** | Se verifica desconectando la alimentación principal durante 5 minutos con la terminal encendida y validando la lectura de 5 códigos de prueba sobre el buscador del panel administrativo. |

### 7. Características Técnicas Medibles — `FT-HW-02`
| # | Característica | Valor Exigido | Unidad | Método de Verificación |
|---|---|---|---|---|
| 1 | Capacidad aparente de la UPS | >= 650 | VA | Lectura de placa técnica del equipo y hoja de especificaciones. |
| 2 | Potencia activa mínima soportada | >= 360 | Watts (W) | Verificación en etiqueta técnica (`>= 360 W` > consumo de Mini PC + monitor ~110 W). |
| 3 | Autonomía mínima bajo carga de recepción | >= 12 | minutos | Prueba física de corte eléctrico con terminal y router conectados (~120 W reales). |
| 4 | Tiempo de transferencia ante corte | <= 8 | milisegundos (ms) | Especificación técnica de conmutación en hoja de datos (sin reinicio del equipo). |
| 5 | Tomas protegidas con respaldo de batería | >= 4 | tomas NEMA 5-15R | Conteo físico de salidas etiquetadas *Battery Backup + Surge*. |
| 6 | Simbologías soportadas por lector óptico | 1D (Code 128/39) + 2D (QR / PDF417) | estándares de código | Prueba de escaneo de un carné/cédula con PDF417 y un código QR en pantalla/papel. |
| 7 | Velocidad y distancia de lectura óptica | <= 200 ms · rango 3 a 25 | ms · cm | Prueba cronometrada de captura directa en el campo de búsqueda de PowerTrack. |
