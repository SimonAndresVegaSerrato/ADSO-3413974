# Prototipos Iniciales y Mockups de Interfaz · PowerTrack V1

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Fase:** 01-Análisis · **Actividad:** 03-conceptual-model  
> **Producto:** G1-P2 — Modelo de análisis y verificación  
> **Caso de Estudio:** POWERTRACK V1 (SIGGS / IronForge Gym)  
> **Cobertura:** 3 Pantallas de Casos de Uso Críticos (CU-01/02, CU-03/04, CU-09)

---

## 1. Justificación de la Selección de Pantallas Críticas

Conforme al análisis de riesgo operacional y valor de negocio de PowerTrack V1, se seleccionaron las 3 interfaces neurálgicas del flujo del usuario:

1. **Pantalla 1 (Módulo de Autenticación y Acceso):** Atiende **CU-01 (Registrar nuevo socio)** y **CU-02 (Autenticar usuario)**. Es la puerta perimetral del sistema donde se captura la identidad, se aplican validaciones de formato y seguridad CSRF, y se garantiza la unicidad del correo electrónico.
2. **Pantalla 2 (Portal del Socio y Gestión de Plan):** Atiende **CU-03 (Consultar estado y semáforo de membresía)** y **CU-04 (Actualizar plan de membresía)**. Es la vista donde el cliente visualiza su semáforo de vigencia (verde/amarillo/rojo), selecciona su categoría de suscripción y detona la invariante de asignación/desasignación de entrenador.
3. **Pantalla 3 (Panel de Control Administrativo):** Atiende **CU-09 (Supervisar usuarios y membresías)** y **CU-08 (Gestionar catálogo de planes)**. Centraliza el control perimetral, monitoreo de estados de clientes y auditoría de la plataforma.

---

## 2. Pantalla 1: Registro e Inicio de Sesión (Atiende CU-01 y CU-02)

### 2.1 Especificaciones de la Vista
- **Archivo de referencia en V1:** `login.php` / `registro.php` / `sesion_nav.php`.
- **Ruta del usuario:** `/login.php` o `/registro.php`.
- **Mecanismos de seguridad:** Token CSRF inyectado en campo oculto, hash de contraseñas Bcrypt en backend, validación client-side HTML5.

### 2.2 Wireframe / Mockup Estructurado

```text
+-----------------------------------------------------------------------------------+
|  [LOGO POWERTRACK - IRONFORGE GYM]                 Inicio  |  Planes  |  Acceso   |
+-----------------------------------------------------------------------------------+
|                                                                                   |
|                           +-----------------------------------+                   |
|                           |        CREA TU CUENTA             |                   |
|                           |   Únete a la legión IronForge     |                   |
|                           +-----------------------------------+                   |
|                           |                                   |                   |
|                           |  Nombre Completo:                 |                   |
|                           |  [ Simón Andrés Vega Serrato    ] |                   |
|                           |                                   |                   |
|                           |  Correo Electrónico:              |                   |
|                           |  [ simon.vega@correo.com        ] |                   |
|                           |                                   |                   |
|                           |  Teléfono de Contacto:            |                   |
|                           |  [ +57 310 987 6543             ] |                   |
|                           |                                   |                   |
|                           |  Contraseña:                      |                   |
|                           |  [ ****************             ] |                   |
|                           |  (Mínimo 8 caracteres, números)   |                   |
|                           |                                   |                   |
|                           |  Confirmar Contraseña:            |                   |
|                           |  [ ****************             ] |                   |
|                           |                                   |                   |
|                           |  [x] Acepto términos y políticas  |                   |
|                           |                                   |                   |
|                           |  +-----------------------------+  |                   |
|                           |  |      REGISTRARSE AHORA      |  |                   |
|                           |  +-----------------------------+  |                   |
|                           |                                   |                   |
|                           |  ¿Ya eres miembro? Inicia sesión  |                   |
|                           +-----------------------------------+                   |
|                                                                                   |
+-----------------------------------------------------------------------------------+
|  PowerTrack V1 © 2026 · Gimnasio IronForge · Seguridad Perimetral Bcrypt          |
+-----------------------------------------------------------------------------------+
```

### 2.3 Controles y Validaciones
- **Email:** Validación de formato Regex RFC 5322; verificación AJAX de no duplicidad contra la tabla `usuarios`.
- **Password:** Mínimo 8 caracteres; indicador de fortaleza visual; envío seguro bajo método `POST`.
- **Feedback:** Alerta flotante superior de error si el correo ya existe ("El correo ya se encuentra registrado").

---

## 3. Pantalla 2: Portal del Socio y Gestión de Plan (Atiende CU-03 y CU-04)

### 3.1 Especificaciones de la Vista
- **Archivo de referencia en V1:** `perfil.php` / `actualizar_plan.php`.
- **Ruta del usuario:** `/perfil.php`.
- **Comportamiento dinámico:** Muestra tarjeta del semáforo con color reactivo (Verde: >5 días; Amarillo: 0-5 días; Rojo: <0 días). Selector interactivo de nuevo plan con actualización del instructor asignado.

### 3.2 Wireframe / Mockup Estructurado

```text
+-----------------------------------------------------------------------------------+
|  POWERTRACK V1   |   Panel Socio   |   Mi Rutina   |   [Foto] Simón Vega (Salir)  |
+-----------------------------------------------------------------------------------+
|                                                                                   |
|  +---------------------------------------+  +----------------------------------+  |
|  |           ESTADO DE MEMBRESÍA         |  |         ENTRENADOR ASIGNADO      |  |
|  +---------------------------------------+  +----------------------------------+  |
|  | Plan Actual: PLAN PRO (30 Días)       |  | Coach: Carlos "Titán" Gómez      |  |
|  | Fecha Vencimiento: 15/12/2026         |  | Especialidad: Hipertrofia & Pesa |  |
|  |                                       |  | Contacto: coach.titan@gym.com    |  |
|  | SEMÁFORO DE VIGENCIA:                 |  |                                  |  |
|  | [=== [ACTIVO · VERDE: 17 DÍAS] ===]   |  | Estado: ACTIVO Y VINCULADO       |  |
|  +---------------------------------------+  +----------------------------------+  |
|                                                                                   |
|  +-----------------------------------------------------------------------------+  |
|  |                  ACTUALIZAR PLAN DE SUSCRIPCIÓN                             |  |
|  +-----------------------------------------------------------------------------+  |
|  | Seleccione el nuevo plan:                                                   |  |
|  | ( ) Basic ($60.000 / mes) - Acceso a máquinas generales (Sin Entrenador)   |  |
|  | (*) Pro ($90.000 / mes) - Acceso total + 1 Entrenador personalizado         |  |
|  | ( ) Elite ($130.000 / mes) - Acceso VIP + Entrenador + Asesoría Nutricional  |  |
|  | ( ) 15 Días ($40.000) - Acceso por medio mes (Sin Entrenador)               |  |
|  |                                                                             |  |
|  | Entrenador Deseado (Habilitado para planes Pro y Elite):                    |  |
|  | [ Carlos "Titán" Gómez - Hipertrofia [Cupo Disponible]        v ]          |  |
|  |                                                                             |  |
|  | [!] Nota de Negocio: Si selecciona 'Basic', su entrenador será desasignado. |  |
|  |                                                                             |  |
|  |               +---------------------------------------+                     |  |
|  |               |       CONFIRMAR CAMBIO DE PLAN        |                     |  |
|  |               +---------------------------------------+                     |  |
|  +-----------------------------------------------------------------------------+  |
|                                                                                   |
+-----------------------------------------------------------------------------------+
|  PowerTrack V1 · Estado sincronizado en tiempo real con base de datos MariaDB     |
+-----------------------------------------------------------------------------------+
```

### 3.3 Controles y Validaciones
- **Selector de Coach:** Se deshabilita y limpia automáticamente si el radio button seleccionado es `Basic` o `15 Días` (hace cumplir RN-01 y RN-02).
- **Semáforo:** Calcula la diferencia `DATEDIFF(fecha_fin_membresia, CURDATE())` e inyecta la clase CSS `.badge-success` (verde), `.badge-warning` (amarillo) o `.badge-danger` (rojo).

---

## 4. Pantalla 3: Dashboard de Control Administrativo (Atiende CU-09 y CU-08)

### 4.1 Especificaciones de la Vista
- **Archivo de referencia en V1:** `admin.php`.
- **Ruta del usuario:** `/admin.php` (Protegida por `AuthGuard`, rol `admin`).
- **Comportamiento:** Panel con métricas consolidadas (socios activos, membresías por vencer, entrenadores activos) y tabla de auditoría con acciones de edición rápida.

### 4.2 Wireframe / Mockup Estructurado

```text
+-----------------------------------------------------------------------------------+
|  POWERTRACK V1 - MÓDULO ADMINISTRATIVO              [Admin] Simón Vega (Cerrar)   |
+-----------------------------------------------------------------------------------+
|  [Tablero General]  |  [Gestión Socios]  |  [Gestión Coaches]  |  [Config Planes] |
+-----------------------------------------------------------------------------------+
|                                                                                   |
|  +------------------+  +------------------+  +------------------+  +-----------+  |
|  | TOTAL SOCIOS     |  | SOCIOS ACTIVOS   |  | POR VENCER (<=5) |  | COACHES   |  |
|  |      142         |  |      118 (83%)   |  |      14 (10%)    |  |     6     |  |
|  +------------------+  +------------------+  +------------------+  +-----------+  |
|                                                                                   |
|  TABLA MAESTRA DE SOCIOS REGISTRADOS                                              |
|  Buscar: [ Simón                ]   Filtrar Estado: [ Todos         v ]           |
|                                                                                   |
|  +----+----------------------+-------------------+---------+-----------+-------+  |
|  | ID | SOCIO                | EMAIL             | PLAN    | SEMÁFORO  | COACH |  |
|  +----+----------------------+-------------------+---------+-----------+-------+  |
|  | 01 | Simón Andrés Vega    | simon@correo.com  | Pro     | [VERDE]   | Gómez |  |
|  | 02 | Laura Camila Pardo   | laura@correo.com  | Basic   | [VERDE]   | N/A   |  |
|  | 03 | Mateo Restrepo       | mateo@correo.com  | Elite   | [AMARILLO]| Díaz  |  |
|  | 04 | Andrés Felipe Ruiz   | andres@correo.com | Pro     | [ROJO]    | Gómez |  |
|  +----+----------------------+-------------------+---------+-----------+-------+  |
|  Acciones rápidas: [Editar Plan]  [Suspender]  [Ver Historial de Cambios]         |
|                                                                                   |
+-----------------------------------------------------------------------------------+
|  PowerTrack V1 · Gobernanza de datos y auditoría perimetral                       |
+-----------------------------------------------------------------------------------+
```

### 4.3 Controles y Validaciones
- **Filtros reactivos:** Búsqueda en vivo por nombre o correo; filtrado por estado de semáforo.
- **Acciones seguras:** Todo botón de edición o suspensión requiere token CSRF y confirmación previa del operador.
