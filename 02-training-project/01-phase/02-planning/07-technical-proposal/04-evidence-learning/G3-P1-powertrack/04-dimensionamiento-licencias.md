# A4 · Dimensionamiento de Licencias e Inventario de Dependencias — PowerTrack V1

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Guía 3 · Producto 1 (G3-P1):** Especificaciones técnicas (`RAP 593060`)  
> **Autor:** `@SimonAndresVegaSerrato` · **Variante aplicada:** **B** (`120` usuarios totales, `30` concurrentes pico, `2` sedes, `99,5 %` disponibilidad)  
> **TRM de referencia:** `$4.000 COP / USD` · **Fecha de verificación:** `2026-12-05`

---

## 1. Dimensionamiento de Licencias de Componentes de la Solución (8 Componentes)

A partir de los parámetros de la **Variante B** (`U_tot = 120`, `U_conc = 30`, `Sedes = 2`, `Dev = 1` aprendiz/desarrollador), se dimensionan **8 componentes** tecnológicos:

| # | Componente | Tipo de Licencia | Modelo de Cobro | Fórmula de Cálculo (desde Variante B) | Cantidad Calculada | Costo y Periodo (COP sin IVA) | Obligación de Cumplimiento |
|:---:|---|---|---|---|---:|---|---|
| **1** | **Sistema Operativo Servidor (Ubuntu Server 24.04 LTS)** | Software libre / Código abierto (GPL / varias OSI) | Gratuita por nodo instalado | `= 1 nodo servidor producción` (centralizado para las `2` sedes) | **1** instancia | `$0` (perpetua / actualizaciones LTS gratuitas 5 años) | Respetar avisos de copyright de paquetes; si se redistribuyeran binarios modificados GPL, liberar código fuente (aquí solo se ejecuta en servidor, sin redistribución). |
| **2** | **Servidor Web (Apache HTTP Server 2.4 + `mod_ssl`)** | Código abierto permisiva (Apache License 2.0) | Gratuita por instancia | `= 1 instancia web` (atiende `30` usuarios concurrentes con prefork/event MPM) | **1** instancia | `$0` (perpetua) | Conservar aviso de licencia Apache 2.0 y archivo `NOTICE` si se empaqueta; uso comercial plenamente permitido. |
| **3** | **Motor de Base de Datos (MariaDB Community Server 10.4+ / InnoDB)** | Software libre Copyleft (GPLv2) | Gratuita (edición Community por servidor) | `= 1 instancia BD` en `127.0.0.1` (`2` sedes unificadas en `ironforge_gym`) | **1** instancia | `$0` (perpetua) | **Alerta copyleft:** ejecutada como proceso demonio separado comunicado vía protocolo TCP/IP `3306`; no vincula código GPLv2 dentro de los scripts PHP. |
| **4** | **Lenguaje / Runtime Backend (PHP 8.2+ con `mysqli` y `openssl`)** | Código abierto permisiva (PHP License v3.01) | Gratuita por entorno | `= 1 runtime` en nodo App para procesar peticiones de `30` concurrentes | **1** entorno | `$0` (perpetua) | Prohibido usar el nombre «PHP» para promocionar productos derivados sin permiso escrito; uso comercial libre. |
| **5** | **Hosting Cloud VPS + Respaldos Automáticos + Spaces 250 GB** | Servicio propietario IaaS (Infraestructura como Servicio) | Suscripción mensual por instancia + almacenamiento | `= 1 VPS (2 vCPU / 4 GB) + 20 % backup + 1 Spaces (250 GB)` para `2` sedes / `30` concurrentes | **1** paquete mensual (`12` meses/año) | `$135.200 / mes` (`USD 33,80 × 4.000`) -> `$1.622.400 / año` · `$4.867.200 / 36m` | Cumplir Términos de Servicio (ToS) de DigitalOcean y contrato de encargado de transmisión de datos (Ley 1581/2012); pago mensual continuo. |
| **6** | **Dominio Web (`.com`) y Certificados TLS (`Let's Encrypt`)** | Servicio de registro anual + Certificado libre (ISRG / CC0 / Mozilla) | Suscripción anual (dominio) + Gratuita (SSL) | `= 1 dominio principal` para acceso HTTPS de `2` sedes y `120` usuarios | **1** dominio + **1** cert. SSL | `$60.000 / año` (dominio) + `$0` (SSL) -> `$180.000 / 36m` | Renovación anual del dominio antes de vencimiento; renovación automática del certificado TLS cada 90 días vía `certbot`. |
| **7** | **Suite Ofimática Comercial en Recepción (Microsoft 365 Empresa Básico)** | Software propietario comercial (SaaS) | Suscripción **nominal por sede** (cuenta operativa de caja) | `= Sedes × 1 cuenta operativa = 2 × 1 = 2` licencias nominales | **2** licencias nominales | `$24.000 / mes c/u` (`$48.000/mes` total) -> `$576.000 / año` · `$1.728.000 / 36m` | Uso exclusivo por personal autorizado de cada sede; prohibido compartir credenciales entre más usuarios concurrentes o usar versiones piratas/educativas en operación comercial. |
| **8** | **Herramientas de Desarrollo, Diseño y Control de Versiones (`Git`, `VS Code`, `Draw.io`, `GitHub Free`)** | Mixto: GPLv2 (`Git`), MIT/Propietario (`VS Code`), Apache 2.0 (`Draw.io`), SaaS Free (`GitHub`) | Gratuita nominal para `1` desarrollador | `= 1 puesto de desarrollo` (equipo individual) | **1** puesto | `$0` (sin costo adicional en proyecto) | Respetar términos de repositorio privado/público en GitHub; no subir secretos, contraseñas ni datos personales reales al repositorio. |

---

## 2. Inventario de Dependencias Reales del Código (PowerTrack V1)

Se inspeccionó el código fuente real de PowerTrack V1 (`C:\xampp\htdocs\POWERTRACK`), verificando que la aplicación se construyó sin dependencias externas pesadas de Composer/NPM en tiempo de ejecución, apoyándose en **6 componentes y librerías concretas**:

| # | Dependencia / Componente en el Código | Archivo / Módulo donde se Usa | Licencia Oficial | Clasificación | Alerta de Compatibilidad / Obligación |
|:---:|---|---|---|---|---|
| **1** | **PHP Runtime Core (`>= 8.2`)** | Todo `src/` y `php/*.php` | **PHP License v3.01** | Permisiva (no copyleft) | **Sin conflicto.** Permite distribuir o licenciar PowerTrack V1 de forma propietaria sin liberar el código PHP. |
| **2** | **Extensión `mysqli` / `mysqlnd`** | `src/Core/Database/DatabaseConnection.php` y repositorios `Mysqli*Repository.php` | **PHP License v3.01** | Permisiva (parte nativa de PHP) | **Sin conflicto.** Permite sentencias preparadas (`bind_param`) contra MariaDB sin activar obligaciones GPL de `libmysqlclient`. |
| **3** | **Motor Hash `PASSWORD_BCRYPT` (`crypt_blowfish`)** | `php/registro.php`, `php/login.php`, `AuthController` | **Dominio Público / BSD-style** | Permisiva | **Sin conflicto.** Libre uso comercial; mantener costo `>= 10` conforme a RNF-01. |
| **4** | **Tipografía web `Bebas Neue` (Google Fonts)** | `html/formulario_registro.html` y `html/gimnasio.html` | **SIL Open Font License 1.1 (OFL-1.1)** | Libre con copyleft débil de fuente | **Alerta menor de atribución:** Uso comercial permitido; no se puede vender el archivo tipográfico por sí solo y cualquier modificación de la fuente debe mantener OFL-1.1. Se recomienda alojar localmente en producción para no depender de CDN externo. |
| **5** | **Tipografías `Barlow` y `Barlow Condensed` (Google Fonts)** | `html/formulario_registro.html` y vistas CSS3 | **SIL Open Font License 1.1 (OFL-1.1)** | Libre con copyleft débil de fuente | **Alerta menor:** Mismas obligaciones de OFL-1.1; conservar aviso de licencia si se empaquetan archivos `.woff2` locales. |
| **6** | **Motor SGBD `MariaDB 10.4+` (esquema `ironforge_gym`)** | `POWERTRACK.sql` y `05-script-creacion-powertrack.sql` | **GPLv2** | Copyleft fuerte (a nivel de servidor) | **Alerta controlada:** Como PowerTrack V1 se comunica mediante protocolo TCP/IP (puerto `3306`) usando `mysqlnd` (PHP License) y **no** se enlaza estáticamente contra librerías GPL de servidor, la licencia GPLv2 de MariaDB **no contagia** al código propietario de PowerTrack V1. |

---

## 3. Decisión y Justificación de la Licencia Propia de PowerTrack V1

### Decisión Adoptada: **Licencia Propietaria / Derechos Reservados (Obra por Encargo para *IronForge Gym*)**

1. **Modelo elegido:** Código fuente y producto entregados bajo **licencia propietaria exclusiva a favor del gimnasio contratante (*IronForge Gym*)**, formalizando la **cesión escrita de derechos patrimoniales** (reproducción, uso multi-sede en las 2 sedes, adaptación y mantenimiento) conforme al artículo 20 de la **Ley 23 de 1982** (modificado por el artículo 28 de la **Ley 1450 de 2011**) y la **Decisión Andina 351 de 1993**, conservando el aprendiz/autor sus **derechos morales** de paternidad e integridad.
2. **Por qué se descarta GPLv3 / AGPLv3 o MIT pública para el producto final:**
   - **GPL/AGPL:** Obligaría a entregar el código fuente bajo licencia copyleft a cualquier usuario externo o permitir su copia libre por competidores locales del gimnasio, lo cual contradice el valor comercial de un sistema a la medida financiado por *IronForge Gym*.
   - **MIT abierta:** Aunque es permisiva, haría público el código de reglas comerciales del cliente si se publicara libremente como producto abierto comercializable por terceros. *(Nota académica: dentro del repositorio formativo del SENA el código de demostración cumple fines académicos, pero la propuesta contractual al cliente establece titularidad propietaria cerrada).*
3. **Verificación de compatibilidad:** Ninguna de las dependencias del código PHP ni del frontend usa licencias copyleft fuertes vinculadas en el binario/script (`PHP License 3.01`, `OFL-1.1`, `BSD/Public Domain`), por lo que la licencia propietaria de PowerTrack V1 es **100 % compatible jurídicamente**.
