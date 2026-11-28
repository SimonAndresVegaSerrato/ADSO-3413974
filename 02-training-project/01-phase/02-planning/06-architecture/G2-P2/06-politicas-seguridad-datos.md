# Políticas de Seguridad de los Datos y Matriz de Roles (B6) · PowerTrack V1

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Fase:** 02-Planeación · **Actividad:** 06-architecture  
> **Producto:** G2-P2 — Modelo de datos y verificación  
> **Caso de Estudio:** POWERTRACK V1 (SIGGS / IronForge Gym)  
> **Criterio de Evaluación:** Criterio 5 de `Rubricas_G2.md` (RAP 593101 · 15 %)

---

## 1. Declaración de Principios de Seguridad de la Información

Para proteger los activos de información, la privacidad de los clientes y la continuidad operativa de **PowerTrack V1**, se formulan **6 políticas de seguridad de datos obligatorias**, distribuidas equitativamente (2 por cada principio fundamental de la tríada CIA: **Integridad**, **Confidencialidad** y **Disponibilidad**).

---

## 2. Catálogo de Políticas de Seguridad de Datos

### 2.1 Principio 1: Integridad (Exactitud, Consistencia y No Repudio)

#### Política INT-01: Integridad Referencial Estricta y Restricciones a Nivel de Motor
- **Medida Concreta sobre el Caso:** Se prohíbe el uso de bases de datos no transaccionales o tablas sin restricciones. El esquema `ironforge_gym` opera exclusivamente bajo el motor transaccional **InnoDB** en MariaDB, imponiendo:
  1. Cláusula `ON DELETE RESTRICT` en la tabla `socios` para la llave `id_plan_actual` y en `pagos_suscripciones` para `id_plan`, impidiendo físicamente que un administrador elimine un plan que se encuentre contratado o facturado por socios.
  2. Cláusula `ON DELETE CASCADE` en las tablas `telefonos_contacto`, `historias_exito` y `asignaciones_entrenador`, garantizando que si un expediente de socio es retirado legalmente, todos sus datos subordinados se depuren de forma atómica sin dejar huérfanos.
  3. Restricciones `CHECK` obligatorias en rangos numéricos: `precio >= 0.00` y `duracion_dias > 0` en `planes`; `experiencia_anios >= 0` en `entrenadores`; y `peso_inicial` / `peso_actual` entre 20.00 y 300.00 kg en `historias_exito`.

#### Política INT-02: Transaccionalidad ACID y Bitácora Inmutable de Auditoría
- **Medida Concreta sobre el Caso:** Toda mutación que involucre más de una tabla (por ejemplo, suscripción a un plan y revocación de coach por downgrade según RN-02) debe ejecutarse bajo un bloque transaccional explícito (`BEGIN TRANSACTION ... COMMIT` con manejo de excepciones `ROLLBACK`).
- Adicionalmente, todo intento de autenticación (exitoso o fallido) y cambio de suscripción se registra de manera inmutable en la tabla `auditoria_accesos` con marca temporal del servidor (`CURRENT_TIMESTAMP`), dirección IP de origen y firma del navegador, restringiendo los permisos de esta tabla a solo inserción (`INSERT`) para prevenir la alteración de registros históricos por usuarios comprometidos.

---

### 2.2 Principio 2: Confidencialidad (Privacidad y Control de Acceso)

#### Política CON-01: Protección Criptográfica de Contraseñas mediante Hash y Sal
- **Medida Concreta sobre el Caso:** Las contraseñas de todos los actores (`socio`, `entrenador`, `admin`) **jamás se almacenan ni se transmiten en texto claro ni mediante cifrado reversible**. 
- Se exige el uso exclusivo de la función unidireccional nativa `password_hash($password, PASSWORD_BCRYPT, ['cost' => 10])`. Este algoritmo genera un hash de 60 caracteres con una **sal criptográfica única y aleatoria por cada usuario**, volviendo matemáticamente inviables los ataques mediante tablas arcoíris (*rainbow tables*) o ataques de diccionario fuera de línea. La validación se realiza exclusivamente con `password_verify()`.

#### Política CON-02: Cifrado en Tránsito (TLS 1.3) y Protección de Datos Personales (Habeas Data)
- **Medida Concreta sobre el Caso:**
  1. **Tráfico Seguro:** El 100 % de las peticiones entre los navegadores de los clientes y el servidor de PowerTrack se transportan mediante el protocolo **HTTPS cifrado con TLS 1.3 sobre el puerto TCP 443**. Se configuran las cookies de sesión con los atributos de seguridad perimetral `HttpOnly` (previene robo de sesión mediante ataques XSS), `Secure` (fuerza transmisión exclusiva por HTTPS) y `SameSite=Lax` (mitiga ataques CSRF).
  2. **Tratamiento de Datos Personales (Ley 1581 de 2012 - Colombia):** En estricto cumplimiento del marco legal colombiano de Habeas Data, durante el formulario de registro (`RF-01`) se exige la casilla de verificación obligatoria de autorización previa, expresa e informada del socio para el tratamiento de sus datos de contacto y fotografías testimoniales, informando la finalidad deportiva exclusiva del registro y garantizando su derecho a solicitar la supresión o actualización de su expediente.

---

### 2.3 Principio 3: Disponibilidad (Continuidad del Servicio y Resiliencia)

#### Política DIS-01: Estrategia de Respaldos Diarios Automatizados
- **Medida Concreta sobre el Caso:** Se programa una tarea desatendida del sistema operativo (`cron` en Linux o Programador de Tareas en Windows) que se ejecuta **diariamente a las 11:30 p. m.** (fuera de la jornada operativa del gimnasio).
- La tarea ejecuta la utilidad `mysqldump` con volcado consistente (`--single-transaction --quick`), generando un archivo SQL comprimido con timestamp (`backup_ironforge_gym_YYYYMMDD_HHMM.sql.gz`) que se almacena en un directorio con permisos restringidos (`chmod 700`) fuera de la raíz web del servidor Apache, conservando un histórico rotativo de 30 días de respaldo.

#### Política DIS-02: Plan y Protocolo Mensual de Prueba de Restauración
- **Medida Concreta sobre el Caso:** La disponibilidad de los respaldos debe ser verificable. El primer lunes de cada mes calendario se ejecuta una **prueba de restauración obligatoria** en un entorno de pruebas o base de datos aislada (`ironforge_gym_test`), comprobando la integridad estructural de las 9 tablas, la consistencia de los registros de socios y la vigencia de los planes.
- Al culminar la prueba, el administrador responsable suscribe un **Acta Técnica de Restauración** certificando que el tiempo de recuperación objetivo (RTO) se mantuvo por debajo de **15 minutos** y que la pérdida de datos máxima tolerable (RPO) no superó las **24 horas**.

---

## 3. Matriz de Control de Acceso por Roles (RBAC) frente a Tablas

La siguiente matriz define los privilegios granulares que cada rol tiene autorizado sobre las tablas de la base de datos `ironforge_gym`:

| Tabla / Entidad | Rol: `socio` | Rol: `entrenador` | Rol: `admin` (Administrador) |
|---|---|---|---|
| **`usuarios`** | `SELECT` (solo su propio registro), `UPDATE` (solo su contraseña y nombre). | `SELECT` (solo su propio registro), `UPDATE` (solo su contraseña). | `SELECT`, `INSERT`, `UPDATE`, `DELETE` (control total perimetral). |
| **`telefonos_contacto`** | `SELECT`, `INSERT`, `UPDATE`, `DELETE` (solo sus líneas). | `SELECT`, `INSERT`, `UPDATE`, `DELETE` (solo sus líneas). | `SELECT`, `INSERT`, `UPDATE`, `DELETE` (todas las líneas). |
| **`socios`** | `SELECT` (solo su expediente), `UPDATE` (solo teléfono y dirección). | `SELECT` (solo los socios que tiene asignados bajo planes `Pro`/`Elite`). | `SELECT`, `INSERT`, `UPDATE`, `DELETE` (todos los socios). |
| **`entrenadores`** | `SELECT` (perfil público y disponibilidad para selección). | `SELECT` (su propio expediente), `UPDATE` (especialidad y biografía). | `SELECT`, `INSERT`, `UPDATE`, `DELETE` (todos los entrenadores). |
| **`planes`** | `SELECT` (catálogo comercial de planes activos). | `SELECT` (catálogo comercial de planes activos). | `SELECT`, `INSERT`, `UPDATE` (mantenimiento y tarifas; `DELETE` restringido por FK). |
| **`asignaciones_entrenador`**| `SELECT` (solo su asignación actual e histórica). | `SELECT` (solo asignaciones donde figura como tutor), `UPDATE` (solo observaciones). | `SELECT`, `INSERT`, `UPDATE`, `DELETE` (auditoría global). |
| **`historias_exito`** | `SELECT` (públicas y propias), `INSERT`, `UPDATE` (solo sus testimonios). | `SELECT` (públicas y de sus socios tutelados). | `SELECT`, `UPDATE` (moderación y visibilidad pública), `DELETE`. |
| **`pagos_suscripciones`** | `SELECT` (solo sus comprobantes y facturas emitidas). | *Sin acceso* (`DENIED`). | `SELECT`, `INSERT`, `UPDATE` (conciliación contable y estados). |
| **`auditoria_accesos`** | *Sin acceso* (`DENIED`). | *Sin acceso* (`DENIED`). | `SELECT` (lectura exclusiva de auditoría; inserción delegada a `AuthGuard`). |

---

## 4. Tratamiento de Datos Personales (Habeas Data)

En cumplimiento del Artículo 15 de la Constitución Política de Colombia y la Ley Estatutaria 1581 de 2012:
1. **Finalidad del Tratamiento:** Los datos recolectados (nombre, correo, teléfono, peso corporal y registros fotográficos) tienen como finalidad exclusiva la liquidación de membresías, control de acceso físico a las instalaciones del gimnasio y prescripción de entrenamiento deportivo.
2. **Autorización Expresa:** Durante el formulario de registro (`registro.php`), se presenta un enlace visible a la Política de Privacidad de IronForge Gym y una casilla de verificación obligatoria no premarcada:
   > *"Autorizo de manera previa, expresa e inequívoca el tratamiento de mis datos personales y biométricos conforme a la política de tratamiento de datos de IronForge Gym y la Ley 1581 de 2012."*
3. **Canal de Ejercicio de Derechos:** Todo socio puede solicitar en cualquier momento la consulta, rectificación o eliminación de sus datos personales a través de su portal o mediante solicitud escrita al correo institucional `privacidad@powertrack.com`.
