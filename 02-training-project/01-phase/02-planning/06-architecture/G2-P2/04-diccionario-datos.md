# Diccionario de Datos Exhaustivo (B4) · PowerTrack V1

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Fase:** 02-Planeación · **Actividad:** 06-architecture  
> **Producto:** G2-P2 — Modelo de datos y verificación  
> **Caso de Estudio:** POWERTRACK V1 (SIGGS / IronForge Gym)  
> **Criterio de Evaluación:** Criterio 4 de `Rubricas_G2.md` (RAP 593101 · 10 %)

---

## 1. Estándar de Nombrado Declarado

> [!NOTE]
> **CLASIFICACIÓN DE COHERENCIA CON POWERTRACK V1:**
> - **Base de Datos Operativa (`IMPLEMENTADO EN POWERTRACK V1`):** El código PHP en producción local utiliza la tabla desnormalizada `registros` y la tabla complementaria `entrenadores` (`POWERTRACK.sql`).
> - **Diccionario de Diseño Normalizado (`PROPUESTA DE DISEÑO - 3FN`):** El presente diccionario documenta las 9 tablas en Tercera Forma Normal (3FN) diseñadas en G2-P2 para la arquitectura objetivo del software, eliminando dependencias transitivas y anomalías de actualización.

Para garantizar legibilidad, coherencia y cumplimiento de buenas prácticas en la base de datos relacional `ironforge_gym`, se adopta formalmente el siguiente estándar:

1. **Nombres de Tablas:** Sustantivos en plural, minúsculas, usando `snake_case` (p. ej., `usuarios`, `socios`, `entrenadores`, `planes`, `asignaciones_entrenador`).
2. **Nombres de Columnas:** Minúsculas en `snake_case` (p. ej., `fecha_registro`, `password_hash`).
3. **Claves Primarias (PK):** Prefijo unificado `id_` seguido del nombre en singular de la entidad (p. ej., `id_usuario`, `id_socio`, `id_plan`).
4. **Claves Foráneas (FK):** Mismo nombre que la clave primaria de la tabla referenciada (p. ej., `id_usuario` en la tabla `socios`).
5. **Cotejo y Juego de Caracteres:** `utf8mb4` con ordenamiento `utf8mb4_unicode_ci` para soporte completo de caracteres en español y tildes.

---

## 2. Especificación Detallada de Tablas y Columnas (100 % de Cobertura)

### 2.1 Tabla: `usuarios`
Centraliza las identidades, credenciales y roles perimetrales de acceso al sistema.

| Columna | Tipo de Dato | Tamaño | Restricciones | Dominio / Regla de Negocio |
|---|---|:---:|---|---|
| `id_usuario` | `INT` | 11 | `PRIMARY KEY`, `AUTO_INCREMENT` | Entero positivo incremental único. |
| `nombre` | `VARCHAR` | 100 | `NOT NULL` | Nombre completo del usuario (mínimo 3 caracteres). |
| `email` | `VARCHAR` | 100 | `NOT NULL`, `UNIQUE` | Formato válido de correo electrónico (RFC 5322); identificador de login. |
| `password_hash` | `VARCHAR` | 255 | `NOT NULL` | Hash criptográfico generado mediante algoritmo Bcrypt con sal. |
| `rol` | `ENUM` | n/a | `NOT NULL`, `CHECK (rol IN ('socio','entrenador','admin'))` | Perfil de autorización perimetral RBAC. |
| `fecha_registro` | `DATETIME` | n/a | `NOT NULL`, `DEFAULT CURRENT_TIMESTAMP` | Marca temporal de creación del expediente. |
| `activo` | `BOOLEAN` | 1 | `NOT NULL`, `DEFAULT TRUE` | Estado de habilitación (`1`: Activo, `0`: Inactivo o suspendido). |

---

### 2.2 Tabla: `telefonos_contacto`
Almacena líneas telefónicas asociadas a los usuarios (normalización 1FN para atributos multivaluados).

| Columna | Tipo de Dato | Tamaño | Restricciones | Dominio / Regla de Negocio |
|---|---|:---:|---|---|
| `id_telefono` | `INT` | 11 | `PRIMARY KEY`, `AUTO_INCREMENT` | Identificador único de la línea. |
| `id_usuario` | `INT` | 11 | `NOT NULL`, `FK -> usuarios(id_usuario) ON DELETE CASCADE` | Usuario titular del número telefónico. |
| `numero` | `VARCHAR` | 20 | `NOT NULL` | Número telefónico numérico (p. ej., `+573109876543`). |
| `tipo` | `ENUM` | n/a | `NOT NULL`, `CHECK (tipo IN ('movil','fijo','emergencia'))` | Clasificación funcional de la línea de contacto. |

---

### 2.3 Tabla: `socios`
Registra el perfil deportivo, membresía activa y estado del semáforo de vigencia del cliente.

| Columna | Tipo de Dato | Tamaño | Restricciones | Dominio / Regla de Negocio |
|---|---|:---:|---|---|
| `id_socio` | `INT` | 11 | `PRIMARY KEY`, `AUTO_INCREMENT` | Identificador único del socio. |
| `id_usuario` | `INT` | 11 | `NOT NULL`, `UNIQUE`, `FK -> usuarios(id_usuario) ON DELETE CASCADE` | Relación 1:1 estricta con la identidad del usuario. |
| `telefono_principal` | `VARCHAR` | 20 | `NULL` | Teléfono móvil de uso primario. |
| `direccion` | `VARCHAR` | 150 | `NULL` | Domicilio del cliente para facturación y emergencias. |
| `foto_perfil` | `VARCHAR` | 255 | `NULL`, `DEFAULT 'assets/img/default-user.png'` | Ruta relativa al recurso gráfico almacenado en servidor. |
| `id_plan_actual` | `INT` | 11 | `NULL`, `FK -> planes(id_plan) ON DELETE RESTRICT` | Plan de suscripción contratado; `NULL` si el socio no tiene plan. |
| `fecha_fin_membresia` | `DATE` | n/a | `NULL` | Fecha de expiración de la vigencia del plan actual. |
| `estado_membresia` | `ENUM` | n/a | `NOT NULL`, `DEFAULT 'sin_plan'`, `CHECK (estado_membresia IN ('activo','por_vencer','vencido','sin_plan'))` | Estado dinámico calculado: Verde (`activo`), Amarillo (`por_vencer`), Rojo (`vencido`). |

---

### 2.4 Tabla: `entrenadores`
Registra los perfiles de instrucción deportiva, experiencia y disponibilidad física.

| Columna | Tipo de Dato | Tamaño | Restricciones | Dominio / Regla de Negocio |
|---|---|:---:|---|---|
| `id_entrenador` | `INT` | 11 | `PRIMARY KEY`, `AUTO_INCREMENT` | Identificador único del entrenador. |
| `id_usuario` | `INT` | 11 | `NOT NULL`, `UNIQUE`, `FK -> usuarios(id_usuario) ON DELETE CASCADE` | Relación 1:1 estricta con la cuenta de usuario. |
| `especialidad` | `VARCHAR` | 100 | `NOT NULL` | Área de acondicionamiento (Hipertrofia, Funcional, Crossfit). |
| `experiencia_anios` | `INT` | 3 | `NOT NULL`, `CHECK (experiencia_anios >= 0)` | Años verificables de trayectoria profesional. |
| `certificaciones` | `TEXT` | n/a | `NULL` | Relación de diplomas, títulos y acreditaciones técnicas. |
| `biografia` | `TEXT` | n/a | `NULL` | Resumen curricular visible para los socios en el portal. |
| `disponible` | `BOOLEAN` | 1 | `NOT NULL`, `DEFAULT TRUE` | Indica si el coach tiene cupo abierto para tutorías. |

---

### 2.5 Tabla: `planes`
Catálogo comercial de membresías y prerrogativas ofrecidas por el gimnasio.

| Columna | Tipo de Dato | Tamaño | Restricciones | Dominio / Regla de Negocio |
|---|---|:---:|---|---|
| `id_plan` | `INT` | 11 | `PRIMARY KEY`, `AUTO_INCREMENT` | Código identificador del plan. |
| `nombre` | `VARCHAR` | 50 | `NOT NULL`, `UNIQUE` | Nombre comercial (`Basic`, `Pro`, `Elite`, `15 Días`, `Day Pass`). |
| `precio` | `DECIMAL` | 10,2 | `NOT NULL`, `CHECK (precio >= 0.00)` | Tarifa oficial de suscripción en pesos colombianos (COP). |
| `duracion_dias` | `INT` | 4 | `NOT NULL`, `CHECK (duracion_dias > 0)` | Período de vigencia otorgado en días (1, 15, 30 días). |
| `incluye_coach` | `BOOLEAN` | 1 | `NOT NULL`, `DEFAULT FALSE` | Invariante de negocio: `1` permite asignar tutor (`Pro`, `Elite`); `0` no admite tutor. |
| `beneficios` | `TEXT` | n/a | `NULL` | Descripción de servicios habilitados (nutrición, zona húmeda, pesas). |
| `activo` | `BOOLEAN` | 1 | `NOT NULL`, `DEFAULT TRUE` | Disponibilidad comercial del plan en el portal. |

---

### 2.6 Tabla: `asignaciones_entrenador`
Tabla asociativa que gestiona el historial y la vigencia del acompañamiento entre socios y entrenadores (N:M).

| Columna | Tipo de Dato | Tamaño | Restricciones | Dominio / Regla de Negocio |
|---|---|:---:|---|---|
| `id_asignacion` | `INT` | 11 | `PRIMARY KEY`, `AUTO_INCREMENT` | Identificador único de la asignación. |
| `id_socio` | `INT` | 11 | `NOT NULL`, `FK -> socios(id_socio) ON DELETE CASCADE` | Socio que recibe la tutoría. |
| `id_entrenador` | `INT` | 11 | `NOT NULL`, `FK -> entrenadores(id_entrenador) ON DELETE RESTRICT` | Entrenador responsable asignado. |
| `fecha_asignacion` | `DATETIME` | n/a | `NOT NULL`, `DEFAULT CURRENT_TIMESTAMP` | Marca temporal de vinculación. |
| `fecha_finalizacion`| `DATETIME` | n/a | `NULL` | Fecha de cierre o revocación por cambio de plan. |
| `estado` | `ENUM` | n/a | `NOT NULL`, `DEFAULT 'activa'`, `CHECK (estado IN ('activa','finalizada','cancelada'))` | Estado operativo del acompañamiento. |
| `observaciones` | `VARCHAR` | 255 | `NULL` | Causa de finalización (p. ej., "Revocación por downgrade a plan Basic"). |

---

### 2.7 Tabla: `historias_exito`
Entidad débil que almacena los testimonios y mediciones de cambio físico de los socios.

| Columna | Tipo de Dato | Tamaño | Restricciones | Dominio / Regla de Negocio |
|---|---|:---:|---|---|
| `id_historia` | `INT` | 11 | `PRIMARY KEY`, `AUTO_INCREMENT` | Identificador del testimonio. |
| `id_socio` | `INT` | 11 | `NOT NULL`, `FK -> socios(id_socio) ON DELETE CASCADE` | Socio autor de la transformación (dependencia existencial). |
| `titulo` | `VARCHAR` | 120 | `NOT NULL` | Encabezado del logro (p. ej., "Pérdida de 12 kg en 90 días"). |
| `descripcion` | `TEXT` | n/a | `NOT NULL` | Narrativa del proceso, cambios de hábito y rutina. |
| `peso_inicial` | `DECIMAL` | 5,2 | `NOT NULL`, `CHECK (peso_inicial > 20.00 AND peso_inicial < 300.00)` | Masa corporal inicial en kilogramos. |
| `peso_actual` | `DECIMAL` | 5,2 | `NOT NULL`, `CHECK (peso_actual > 20.00 AND peso_actual < 300.00)` | Masa corporal alcanzada en kilogramos. |
| `foto_antes` | `VARCHAR` | 255 | `NULL` | Ruta en servidor a la fotografía de inicio. |
| `foto_despues` | `VARCHAR` | 255 | `NULL` | Ruta en servidor a la fotografía de progreso. |
| `visible_publico` | `BOOLEAN` | 1 | `NOT NULL`, `DEFAULT FALSE` | Autorización del socio para publicación en la landing page. |
| `fecha_creacion` | `DATETIME` | n/a | `NOT NULL`, `DEFAULT CURRENT_TIMESTAMP` | Fecha de carga del registro. |

---

### 2.8 Tabla: `pagos_suscripciones`
Registra los comprobantes y pagos asociados a la adquisición o renovación de membresías.

| Columna | Tipo de Dato | Tamaño | Restricciones | Dominio / Regla de Negocio |
|---|---|:---:|---|---|
| `id_pago` | `INT` | 11 | `PRIMARY KEY`, `AUTO_INCREMENT` | Identificador de la transacción de pago. |
| `id_socio` | `INT` | 11 | `NOT NULL`, `FK -> socios(id_socio) ON DELETE RESTRICT` | Socio que realiza el abono. |
| `id_plan` | `INT` | 11 | `NOT NULL`, `FK -> planes(id_plan) ON DELETE RESTRICT` | Plan amparado por el pago. |
| `monto` | `DECIMAL` | 10,2 | `NOT NULL`, `CHECK (monto >= 0.00)` | Valor recaudado en pesos colombianos. |
| `metodo_pago` | `ENUM` | n/a | `NOT NULL`, `CHECK (metodo_pago IN ('efectivo','transferencia','datafono'))` | Canal de recaudo utilizado. |
| `referencia_transaccion` | `VARCHAR` | 80 | `NOT NULL`, `UNIQUE` | Código de recibo o comprobante bancario único. |
| `fecha_pago` | `DATETIME` | n/a | `NOT NULL`, `DEFAULT CURRENT_TIMESTAMP` | Momento exacto del recaudo. |
| `estado` | `ENUM` | n/a | `NOT NULL`, `DEFAULT 'aprobado'`, `CHECK (estado IN ('aprobado','rechazado','anulado'))` | Estado de la conciliación contable. |

---

### 2.9 Tabla: `auditoria_accesos`
Bitácora de seguridad perimetral para registrar eventos de autenticación y transacciones críticas.

| Columna | Tipo de Dato | Tamaño | Restricciones | Dominio / Regla de Negocio |
|---|---|:---:|---|---|
| `id_auditoria` | `INT` | 11 | `PRIMARY KEY`, `AUTO_INCREMENT` | Identificador de la traza de auditoría. |
| `id_usuario` | `INT` | 11 | `NULL`, `FK -> usuarios(id_usuario) ON DELETE SET NULL` | Usuario involucrado (`NULL` si falló la autenticación con usuario desconocido). |
| `ip_origen` | `VARCHAR` | 45 | `NOT NULL` | Dirección IP IPv4 o IPv6 del cliente. |
| `user_agent` | `VARCHAR` | 255 | `NOT NULL` | Firma del navegador y sistema operativo cliente. |
| `evento` | `VARCHAR` | 50 | `NOT NULL` | Tipo de evento (`LOGIN_SUCCESS`, `LOGIN_FAILED`, `PLAN_UPGRADE`, `LOGOUT`). |
| `fecha_evento` | `DATETIME` | n/a | `NOT NULL`, `DEFAULT CURRENT_TIMESTAMP` | Marca temporal inmutable del evento. |
| `exito` | `BOOLEAN` | 1 | `NOT NULL` | Indicador de resultado de la operación (`1`: Éxito, `0`: Rechazado). |
