# FUENTE DE VERDAD OFICIAL — POWERTRACK V1 (SIGGS / IronForge Gym)

> **Documento Maestro de Contexto del Proyecto de Software**  
> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Centro:** Centro de la Industria, la Empresa y los Servicios (CIES) — Regional Huila / Norte de Santander  
> **Autor / Aprendiz:** Simón Andrés Vega Serrato (GitHub: `SimonAndresVegaSerrato`)  
> **Versión del Sistema:** V1.0 (Versión 1 Oficial de Producción Académica)  
> **Fecha de Consolidación:** Noviembre de 2026  
> **Ubicación Base del Código y Documentación:** `C:\xampp\htdocs\POWERTRACK` y repositorio `ADSO-3413974`

---

## 1. Identificación del Proyecto

### 1.1 Nombre y Denominación Oficial
* **Nombre Comercial:** POWERTRACK.
* **Denominación Técnica:** Sistema Integral de Gestión de Gimnasio (SIGGS) / *IronForge Gym Management System*.
* **Versión:** V1 (Versión 1 de Referencia Obligatoria).

### 1.2 Descripción del Sistema
POWERTRACK V1 es una solución de software web orientada a la gestión operativa, administrativa y comunitaria de centros de acondicionamiento físico y gimnasios medianos. El sistema digitaliza el control de acceso, la administración de socios, la categorización de planes de membresía, el seguimiento de vigencias y estados, la vinculación y gestión de entrenadores personales, el registro de historias de transformación física y la generación de métricas analíticas para la toma de decisiones gerenciales.

### 1.3 Objetivo General
Desarrollar e implementar un sistema de información web modular, seguro y eficiente que automatice los procesos de registro de socios, control de planes y membresías, asignación de entrenadores personales y cálculo de indicadores de gestión para el gimnasio *IronForge Gym*, garantizando la integridad de los datos, la trazabilidad operativa y una experiencia de usuario responsiva.

### 1.4 Problema que Resuelve
Los centros de acondicionamiento físico tradicionales operan mediante registros dispersos en hojas de cálculo o cuadernos físicos, lo que genera:
1. **Pérdida de ingresos:** Falta de control estricto sobre fechas de vencimiento de membresías y acceso de clientes con pagos caducados.
2. **Descoordinación en entrenamientos:** Inexistencia de reglas claras para asignar entrenadores personales según la categoría de suscripción adquirida.
3. **Vulnerabilidad de datos:** Manejo inseguro de contraseñas, falta de roles delimitados y exposición de información personal de los socios.
4. **Carencia de métricas gerenciales:** Imposibilidad de proyectar ingresos brutos, monitorear aforo o cuantificar la tasa de retención en tiempo real.

### 1.5 Justificación
La automatización de *IronForge Gym* mediante POWERTRACK V1 optimiza los tiempos de atención en recepción, erradica el acceso no autorizado mediante semaforización automática de vigencias, incrementa el valor percibido del cliente mediante un portal de autoservicio (perfil de socio e historias de progreso) y provee al administrador un panel con KPIs precisos sobre la salud financiera y operativa del negocio.

### 1.6 Alcance del Sistema (Dentro vs. Fuera de V1)

#### Dentro del Alcance (V1 Aprobado e Implementado):
- **Módulo de Autenticación y Seguridad:** Registro de socios, inicio de sesión multirrol (`admin`, `entrenador`, `miembro`), cierre de sesión, control de acceso basado en roles (RBAC perimetral), protección anti-CSRF con tokens criptográficos de un solo uso y encriptación de contraseñas con algoritmo Bcrypt (`password_hash`).
- **Módulo de Socios y Membresías:** Perfil integral del socio, actualización/renovación de plan, cálculo dinámico de vigencias (`Day Pass`, `15 Días`, mensual, anual), semaforización de estados (`activo`, `por_vencer`, `vencido`), carga y validación de fotografía de perfil (JPG/PNG).
- **Módulo de Reglas de Negocio de Membresía:** Jerarquía de planes (`Basic`, `Pro`, `Elite`, `Day Pass`, `15 Días`), invariante de asignación obligatoria de entrenador solo para planes intermedios/avanzados (`Pro`, `Elite`) y desasignación automática al descender a `Basic`.
- **Módulo de Historias de Transformación:** Publicación de testimonios de progreso físico por parte del socio (validación de 20 a 1000 caracteres, sanitización estricta).
- **Módulo de Entrenadores:** Panel operativo del coach, catálogo de atletas asignados, control de cupos y verificación de autorización de plan.
- **Módulo de Administración:** Dashboard gerencial con métricas en vivo (socios activos, total socios, entrenadores activos, ingresos brutos proyectados), tabla de gestión con acciones rápidas (cambiar plan, renovar, alternar estado, dar de baja).

#### Fuera del Alcance (Excluido de V1 y Reservado para Propuestas Futuras / V2):
- Pasarela de pagos automatizada con webhooks en la nube (Stripe Checkout / MercadoPago API). *En V1 el registro y activación de pagos se gestiona por recepción/administración.*
- Aplicación móvil nativa en Flutter/React Native. *En V1 opera mediante interfaz web responsiva.*
- Control de aforo biométrico por hardware o torniquetes con escáner QR físico.
- Prescripción detallada de planes dietéticos y rutinas ejercicio por ejercicio en tiempo real con cronómetro.
- Integración de agentes autónomos de Inteligencia Artificial para asesoría nutricional.

---

## 2. Contexto Funcional de PowerTrack V1

### 2.1 Actores del Sistema
1. **Administrador (`admin`):** Personal de gerencia o dueño del gimnasio. Posee control absoluto sobre socios, entrenadores, membresías, estados, reportes y métricas financieras.
2. **Entrenador (`entrenador`):** Profesional deportivo. Gestiona sus atletas asignados, supervisa el estado de membresía de sus pupilos y consulta su cupo operativo.
3. **Socio / Miembro (`miembro`):** Cliente suscrito al gimnasio. Consulta su vigencia, renueva o cambia su membresía, actualiza su foto de perfil y comparte historias de progreso.
4. **Recepción / Caja (Actor Operativo):** Gestiona el alta inicial de socios y valida pagos en el mostrador físico.

### 2.2 Módulos Funcionales
```mermaid
graph TD
    subgraph Actores_V1["Actores PowerTrack V1"]
        A[Administrador]
        E[Entrenador]
        M[Socio / Miembro]
        R[Recepción]
    end

    subgraph Modulos_V1["Módulos de Negocio PowerTrack V1"]
        M1["Módulo 1: Autenticación y Control de Acceso (Auth)"]
        M2["Módulo 2: Socios y Membresías (Socios)"]
        M3["Módulo 3: Entrenadores y Asignaciones (Entrenadores)"]
        M4["Módulo 4: Historias de Transformación (Comunidad)"]
        M5["Módulo 5: Dashboard y Gestión Administrativa (Admin)"]
    end

    A --> M1
    A --> M2
    A --> M3
    A --> M4
    A --> M5

    E --> M1
    E --> M3

    M --> M1
    M --> M2
    M --> M4

    R --> M1
    R --> M2
```

### 2.3 Procesos del Negocio
1. **Proceso de Inscripción y Afiliación:**
   - El cliente suministra datos de identidad (tipo y número de documento, nombre, correo, teléfono, fecha de nacimiento, objetivo físico y plan deseado).
   - El sistema valida unicidad de documento y correo, encripta la contraseña, inicializa la vigencia según el plan y crea el registro en estado `activo`.
2. **Proceso de Control de Acceso y Semaforización:**
   - Al interactuar con el sistema, se compara `fecha_vencimiento` contra la fecha actual (`CURDATE()`).
   - Si `dias_restantes > 5` $\rightarrow$ Verde (`Activo`).
   - Si `0 <= dias_restantes <= 5` $\rightarrow$ Amarillo (`Por Vencer`).
   - Si `dias_restantes < 0` $\rightarrow$ Rojo (`Vencido / Inactivo`).
3. **Proceso de Selección y Asignación de Entrenador:**
   - Si el socio elige o renueva con plan `Pro` o `Elite`, el sistema habilita el selector de entrenador y vincula la asignación.
   - Si desciende a `Basic`, `Day Pass` o `15 Días`, se limpia la asignación de entrenador automáticamente.
4. **Proceso de Reporte y Métricas Administrativas:**
   - El dashboard ejecuta agregaciones SQL nativas para consolidar: número de socios activos, total histórico, entrenadores vinculados y proyección de facturación según la tarifa de los planes activos.

### 2.4 Reglas de Negocio Formales (RN)
* **RN-01 (Jerarquía de Planes y Servicios):**
  - `Basic`: Acceso general a instalaciones de musculación y cardio; sin entrenador personal asignado.
  - `Pro`: Acceso general + Asignación de un (1) Entrenador Personal.
  - `Elite`: Acceso VIP + Entrenador Personal + Asesoría nutricional integral.
  - `Day Pass`: Pase de 1 día calendario; sin entrenador.
  - `15 Días`: Pase quincenal de 15 días calendario; sin entrenador.
* **RN-02 (Invariante de Entrenador):**
  - Ningún socio en planes `Basic`, `Day Pass` o `15 Días` puede poseer un entrenador asignado.
  - El cambio de plan hacia una categoría inferior dispara de forma inmediata e irreversible la desasignación del coach.
* **RN-03 (Duración y Cálculo de Vigencias):**
  - `Day Pass` otorga exactamente 1 día.
  - `15 Días` otorga exactamente 15 días.
  - Planes estándar con periodicidad mensual otorgan 30 días calendario.
  - Planes anuales otorgan 365 días calendario.
* **RN-04 (Historias de Transformación):**
  - El testimonio de progreso debe contener entre 20 y 1000 caracteres.
  - Todo texto ingresado es sanitizado con `htmlspecialchars()` para prevenir ataques XSS antes de persistirse.
* **RN-05 (Seguridad de Credenciales y Sesión):**
  - Las contraseñas deben almacenarse bajo hash robusto Bcrypt (`PASSWORD_BCRYPT`).
  - Prohibido terminantemente el almacenamiento en texto plano o funciones obsoletas (MD5, SHA1).
  - Toda mutación de estado (POST) exige validación de token CSRF generado criptográficamente.
* **RN-06 (Integridad de Identidad):**
  - El documento de identidad y el correo electrónico son identificadores únicos e irrepetibles (`UNIQUE KEY`).

---

## 3. Contexto Técnico y Arquitectura de PowerTrack V1

### 3.1 Stack Tecnológico Implementado
* **Frontend:** HTML5 semántico, CSS3 moderno con variables de tema oscuro (*Dark Gym Aesthetic*: fondo `#0f172a`, acentos verdes `#22c55e`, azules `#3b82f6`, morados `#a855f7`, dorados `#eab308`), JavaScript Vanilla (ES6+, Fetch API, manipulación del DOM sin frameworks pesados).
* **Backend:** PHP 8.2+ nativo modular estructurado en capas (Front Controller, Domain Entities, Application Use Cases, Controllers HTTP, Infrastructure Repositories con `mysqli`).
* **Base de Datos:** MySQL 8.0 / MariaDB 10.4 sobre servidor local XAMPP (Apache + MariaDB). Base de datos: `ironforge_gym`.
* **Seguridad y Sesiones:** PHP Session Manager centralizado, AuthGuard perimetral con RBAC, CsrfManager con hashing seguro.

### 3.2 Arquitectura del Software: Monolito Modular con 5 Capas
PowerTrack V1 superó el patrón inicial de scripts sueltos mediante una migración formal hacia un **Monolito Modular en Capas**, garantizando una estricta separación de responsabilidades:

1. **Capa de Presentación (`Presentation`):**
   - Vistas desacopladas en `src/Views/` (`admin/dashboard.view.php`, `perfil/perfil.view.php`, `entrenador/panel.view.php`) y páginas públicas en `html/` y `index.php`.
   - Vistas puras que reciben variables tipadas; cero sentencias SQL y cero acceso a superglobales.
2. **Capa de Controladores HTTP (`Controllers`):**
   - Endpoints en `src/Modules/*/Controllers/` y puntos de entrada en `php/`.
   - Capturan el `Request`, sanitizan entradas, validan tokens CSRF y autorizaciones, y despachan hacia la capa de aplicación.
3. **Capa de Aplicación (`Application`):**
   - Casos de uso atómicos (e.g. `RegistrarSocioUseCase`, `CambiarPlanUseCase`, `AutenticarUsuarioUseCase`, `ConsultarDashboardAdminUseCase`).
   - Orquestan el flujo de información sin conocer detalles de base de datos ni cabeceras HTTP.
4. **Capa de Dominio (`Domain`):**
   - Entidades puras y objetos de valor (`Plan`, `EstadoMembresia`, `EntrenadorAuthPolicy`).
   - Reglas de negocio puras, 100% independientes de la base de datos y testeables en memoria en milisegundos.
5. **Capa de Infraestructura (`Infrastructure`):**
   - Implementaciones concretas de repositorios con `mysqli` (`MysqliSocioRepository`, `MysqliAdminRepository`, `MysqliEntrenadorRepository`, `MysqliUsuarioAuthRepository`).
   - Conexión centralizada a base de datos (`DatabaseConnection.php`, `config.php`).

### 3.3 Modelo de Base de Datos y Clasificación de Persistencia

> [!IMPORTANT]
> **DIFERENCIACIÓN ENTRE BASE FÍSICA EXISTENTE Y PROPUESTA DE DISEÑO NORMALIZADO (3FN):**
> 1. **Base Física en Producción Local (`IMPLEMENTADO EN POWERTRACK V1`):**  
>    El software funcional actual de PowerTrack V1 opera en el entorno XAMPP (`ironforge_gym`) sobre un esquema plano histórico centrado en la tabla desnormalizada `registros` (que unifica credenciales, datos del socio, membresía y estado) complementada por la tabla `entrenadores` (vía `actualizar_tablas.sql`).
> 2. **Modelo Relacional Normalizado (`PROPUESTA DE DISEÑO - 3FN`):**  
>    Para cumplir con los estándares de ingeniería de software y las rúbricas formativas del SENA (Guía G2-P2), se diseñó la descomposición formal en **Tercera Forma Normal (3FN)** con 9 tablas (`usuarios`, `roles`, `socios`, `planes`, `membresias`, `asignaciones_entrenador`, `pagos_suscripciones`, `historias_transformacion`, `telefonos_contacto`), la cual constituye el plano de refactorización y migración arquitectónica del sistema.

#### 3.3.1 Esquema Físico Implementado en V1 (`IMPLEMENTADO EN POWERTRACK V1`)
* **`registros` (Tabla Histórica Desnormalizada - 0FN/1FN):**
  - Almacena en una sola tupla la cuenta de usuario, rol, datos personales, plan contratado, fecha de vencimiento y el ID del entrenador asignado.
* **`entrenadores` (Instructores Vinculados):**
  - Catálogo de coaches deportivos con especialidad, biografía y cupo máximo.

#### 3.3.2 Entidades del Modelo de Dominio y Propuesta Normalizada 3FN (`PROPUESTA DE DISEÑO`)
La arquitectura relacional objetivo normalizada a 3FN estructura las siguientes entidades:

* **`registros` (Usuarios y Socios):**
  - `id` (INT, PK, Auto-increment).
  - `tipo_documento` (VARCHAR(50), NOT NULL).
  - `documento` (VARCHAR(20), NOT NULL, UNIQUE).
  - `nombre_completo` (VARCHAR(120), NOT NULL).
  - `foto_perfil` (VARCHAR(255), DEFAULT 'default.png').
  - `correo` (VARCHAR(120), NOT NULL, UNIQUE).
  - `contrasena` (VARCHAR(255), NOT NULL - Hash Bcrypt).
  - `telefono` (VARCHAR(20), NOT NULL).
  - `fecha_nacimiento` (DATE, NOT NULL).
  - `edad` (TINYINT UNSIGNED, NOT NULL).
  - `objetivo` (VARCHAR(60), NOT NULL).
  - `plan` (ENUM('Básico','Pro','Elite','Day Pass','15 Días'), NOT NULL).
  - `fecha_registro` (DATETIME, DEFAULT CURRENT_TIMESTAMP).
  - `fecha_vencimiento` (DATE, DEFAULT NULL).
  - `estado` (ENUM('activo','inactivo'), DEFAULT 'activo').
  - `rol` (ENUM('miembro','admin','entrenador'), DEFAULT 'miembro').
* **`entrenadores` (Perfiles de Instructores):**
  - `id_entrenador` (INT, PK, Auto-increment).
  - `id_usuario` (INT, FK → `registros.id`).
  - `especialidad` (VARCHAR(100)).
  - `cupo_maximo` (INT, DEFAULT 15).
  - `estado` (ENUM('activo','inactivo')).
* **`asignaciones_entrenador` (Vínculo Atleta - Coach):**
  - `id_asignacion` (INT, PK, Auto-increment).
  - `id_socio` (INT, FK → `registros.id`).
  - `id_entrenador` (INT, FK → `entrenadores.id_entrenador`).
  - `fecha_asignacion` (DATETIME, DEFAULT CURRENT_TIMESTAMP).
  - `estado` (ENUM('activa','finalizada','cancelada')).
* **`historias_exito` (Historias de Transformación):**
  - `id_historia` (INT, PK, Auto-increment).
  - `id_socio` (INT, FK → `registros.id`).
  - `testimonio` (TEXT, NOT NULL, 20-1000 caracteres).
  - `fecha_publicacion` (DATETIME, DEFAULT CURRENT_TIMESTAMP).
  - `estado` (ENUM('pendiente','aprobada','rechazada')).
* **`planes` (Catálogo Maestro de Tarifas y Servicios):**
  - `id_plan` (INT, PK, Auto-increment).
  - `nombre` (VARCHAR(50), UNIQUE).
  - `precio` (DECIMAL(10,2), NOT NULL).
  - `duracion_dias` (INT, NOT NULL).
  - `permite_entrenador` (BOOLEAN, NOT NULL).
  - `permite_nutricion` (BOOLEAN, NOT NULL).

---

## 4. Requisitos Formales de PowerTrack V1

### 4.1 Requisitos Funcionales (RF)
* **RF-01 · Registro de Socios:** El sistema debe permitir a nuevos usuarios registrarse suministrando documento, nombres, correo, teléfono, fecha de nacimiento, contraseña, objetivo y selección de plan inicial.
* **RF-02 · Autenticación Multirrol:** El sistema debe autenticar usuarios mediante correo y contraseña encriptada, discriminando roles (`admin`, `entrenador`, `miembro`) y redirigiendo a sus paneles respectivos.
* **RF-03 · Gestión del Perfil del Socio:** El socio debe poder visualizar su información personal, días restantes de membresía, semáforo de vigencia y actualizar su fotografía de perfil.
* **RF-04 · Cambio y Renovación de Membresía:** El socio y el administrador deben poder actualizar el plan de suscripción, recalculando automáticamente la fecha de vencimiento y aplicando las reglas de entrenador.
* **RF-05 · Publicación de Historias de Transformación:** El socio debe poder redactar y enviar su testimonio de progreso físico (entre 20 y 1000 caracteres sanitizados).
* **RF-06 · Asignación y Control de Entrenador:** El sistema debe asignar entrenadores personales exclusivamente a socios con planes `Pro` o `Elite`, respetando el cupo máximo del instructor.
* **RF-07 · Desasignación Automática de Entrenador:** El sistema debe remover automáticamente la asignación de entrenador cuando el socio descienda a un plan que no lo incluye (`Basic`, `Day Pass`, `15 Días`).
* **RF-08 · Panel Operativo de Entrenadores:** El entrenador debe poder consultar la lista de sus atletas activos, especialidades y cupos ocupados.
* **RF-09 · Dashboard Administrativo de Métricas:** El sistema debe calcular y mostrar en tiempo real al administrador el total de socios activos, socios totales, entrenadores en servicio e ingresos proyectados.
* **RF-10 · Gestión de Socios por Administración:** El administrador debe poder buscar socios por nombre o documento, filtrar por plan o estado, renovar vigencias, cambiar planes manualmente o desactivar cuentas.
* **RF-11 · Cierre Seguro de Sesión:** El sistema debe destruir completamente la sesión del usuario al invocar el cierre de sesión, invalidando cookies de sesión y tokens temporales.
* **RF-12 · Navegación Dinámica con Estado de Membresía:** La barra de navegación debe consultar vía endpoint JSON el estado y color de vigencia del usuario autenticado sin recargar la página completa.

### 4.2 Requisitos No Funcionales (RNF)
* **RNF-01 · Seguridad en Contraseñas (Confidencialidad):** Las contraseñas deben estar encriptadas mediante el algoritmo Bcrypt con factor de costo 10 o superior. Prohibido texto claro en cualquier capa.
* **RNF-02 · Protección contra Vulnerabilidades Web (Integridad):** Toda entrada debe escapar caracteres especiales contra XSS (`htmlspecialchars`), las consultas a MariaDB deben usar sentencias preparadas nativas con `bind_param` contra SQL Injection, y los formularios POST deben exigir token anti-CSRF.
* **RNF-03 · Rendimiento y Tiempos de Respuesta:** Las consultas del dashboard y del catálogo de socios deben responder en menos de 1.5 segundos bajo una carga concurrente típica de 30 usuarios locales.
* **RNF-04 · Disponibilidad y Operatividad Local:** El sistema debe ser 100% operativo en un entorno de servidor web local (Apache + MariaDB vía XAMPP) sin dependencias mandatorias de conexión a internet para sus funciones core.
* **RNF-05 · Modularidad y Mantenibilidad:** El código backend debe cumplir con la separación en 5 capas de arquitectura limpia, asegurando que las reglas de dominio puedan someterse a pruebas unitarias en memoria.
* **RNF-06 · Usabilidad y Accesibilidad Visual:** La interfaz debe implementar diseño responsivo adaptable a dispositivos móviles y escritorio, con contraste accesible acorde a las pautas WCAG 2.1 AA sobre estética oscura.

---

## 5. Diferenciación Estricta entre PowerTrack V1 y Propuestas Futuras (V2)

| Dimensión Técnica | PowerTrack V1 (SISTEMA REAL DE REFERENCIA) | Propuesta V2 (FUTURA / FUERA DE ALCANCE) |
|---|---|---|
| **Arquitectura de Software** | Monolito Modular en 5 Capas (PHP 8 nativo) | Microframework / Laravel 11 + Inertia.js |
| **Frontend** | HTML5 Semántico + CSS3 Variables + Vanilla JS | SPA Reactiva en React 18 / Vue + Vite + Tailwind |
| **Persistencia de Datos** | MySQL / MariaDB (`ironforge_gym`) en XAMPP | PostgreSQL 16 / SQLite con migraciones Eloquent |
| **Pagos y Caja** | Registro y activación manual en recepción/admin | Pasarela Stripe Checkout automatizada vía Webhooks |
| **Rutinas y Dietas** | Lógica conceptual de negocio según plan (`Elite`) | Módulo interactivo con catálogo de ejercicios y series |
| **Manejo de Sesión** | PHP Session nativa (`$_SESSION`) con SessionManager | Tokens Sanctum / JWT Bearer sin estado |
| **Despliegue** | Servidor Web Apache local (XAMPP / On-Premise) | Contenedores Docker / Kubernetes / Cloud Vercel |

---

## 6. Fuentes Documentales y Evidencias de Respaldo

1. **Código Fuente Backend y Dominio:**
   - `C:\xampp\htdocs\POWERTRACK\php\`: Scripts y puntos de entrada HTTP delegadores.
   - `C:\xampp\htdocs\POWERTRACK\src\Core\`: Autoloader PSR-4, DatabaseConnection, AuthGuard, SessionManager, CsrfManager.
   - `C:\xampp\htdocs\POWERTRACK\src\Modules\`: Módulos de Auth, Socios, Entrenadores y Admin con separación en Dominio, Aplicación, Controladores e Infraestructura.
2. **Esquema de Base de Datos:**
   - `C:\xampp\htdocs\POWERTRACK\POWERTRACK.sql`: Dump de estructura y datos de `ironforge_gym`.
   - `C:\xampp\htdocs\POWERTRACK\actualizar_tablas.sql`: DDL de normalización y campos de roles.
3. **Documentación de Arquitectura y Análisis:**
   - `C:\xampp\htdocs\POWERTRACK\docs\analisis\ARCH-monolito-modular-report.md`: Especificación técnica del Monolito Modular en 5 Capas.
   - `C:\xampp\htdocs\POWERTRACK\POWERTRACK_RECOVERY_REPORT.md`: Bitácora histórica de estabilización y pruebas unitarias.
   - `C:\xampp\htdocs\POWERTRACK\AGENTS.md — POWERTRACK.md`: Reglas de gobernanza, roles y directrices de ingeniería.
4. **Evidencias Académicas Previas del SENA:**
   - `C:\Users\simon\.gemini\antigravity\scratch\evidencia-ga1-trello-powertrack\Informe_Tecnico_TIC_Gestion_Agil_Trello.html`: Informe oficial evaluado de gestión ágil con tablero Trello para POWERTRACK (Ficha 3413974).
   - `C:\Users\simon\.gemini\antigravity\scratch\evidencia-ga1-trello-powertrack\tablero_trello_powertrack_full.png`: Evidencia gráfica de historias de usuario y tareas de PowerTrack.
