# Arquitectura del Software y Decisiones de Diseño (A4) · PowerTrack V1

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Fase:** 02-Planeación · **Actividad:** 06-architecture  
> **Producto:** G2-P1 — Artefactos de diseño de la solución  
> **Caso de Estudio:** POWERTRACK V1 (SIGGS / IronForge Gym)  
> **Criterio de Evaluación:** Criterio 4 de `Rubricas_G2.md` (RAP 593103)

---

## 1. Definición del Estilo Arquitectónico: Monolito Modular en 5 Capas

Para responder a las necesidades operativas de **PowerTrack V1**, se adopta un **estilo arquitectónico de Monolito Modular en 5 Capas Estrictas**. Este patrón organiza la base de código en un único artefacto de despliegue cohesivo, pero segmenta internamente las responsabilidades en fronteras modulares bien definidas mediante el estándar de autocarga **PSR-4**:

1. **Capa 1: Vistas y Presentación (`php/` y vistas frontend):** Interfaces HTML5 responsivas, estilos CSS y JavaScript reactivo ligero. Su función exclusiva es capturar las interacciones del usuario y renderizar la información entregada por la capa de aplicación.
2. **Capa 2: Controladores y Servicios de Aplicación (`src/Modules/`):** Orquestan los casos de uso (autenticación, suscripción, asignación de entrenador), coordinan la invocación de reglas de negocio y reciben las peticiones HTTP delegadas.
3. **Capa 3: Dominio y Entidades del Negocio (`src/Domain/`):** Modela el corazón conceptual del sistema (`Socio`, `PlanMembresia`, `VigenciaMembresia`, `Entrenador`). Contiene las reglas invariantes (RN-01 a RN-06) libres de dependencias de bases de datos o frameworks.
4. **Capa 4: Repositorios y Acceso a Datos (`src/Repositories/`):** Encapsula las sentencias SQL preparadas y el mapeo objeto-relacional básico, abstrayendo a las capas superiores de los detalles de tablas físicas.
5. **Capa 5: Núcleo de Infraestructura y Soporte (`src/Core/`):** Servicios transversales y perimetrales que garantizan la operación segura del sistema: `DatabaseConnection` (Singleton), `AuthGuard` (RBAC), `CsrfManager` (tokens de seguridad) y `SessionManager`.

### Regla de No Salto de Capas (Strict Layering)
Se prohíbe terminantemente el salto de capas: **la capa de presentación (Vistas) jamás interactúa de forma directa con la base de datos o los repositorios**. Toda interacción fluye secuencialmente: `Vista -> Controlador -> Servicio de Dominio -> Repositorio -> Core (Conexión)`.

---

## 2. Diagrama de la Arquitectura en Capas

```mermaid
flowchart TD
    subgraph CAPA1 [Capa 1: Presentación y Vistas]
        V1[Vistas Socio: perfil.php / actualizar_plan.php]
        V2[Vistas Auth: login.php / registro.php]
        V3[Vistas Admin: admin.php / dashboard]
    end

    subgraph CAPA2 [Capa 2: Controladores y Servicios]
        C1[SocioController / PlanService]
        C2[AuthController / GuardService]
        C3[AdminController / AuditoriaService]
    end

    subgraph CAPA3 [Capa 3: Dominio y Reglas de Negocio]
        D1[Entidad Socio / VigenciaMembresia]
        D2[Entidad PlanMembresia / IEstrategiaCalculoVigencia]
        D3[Entidad AsignacionEntrenador / Invariante RN-02]
    end

    subgraph CAPA4 [Capa 4: Repositorios y Persistencia]
        R1[SocioRepository]
        R2[PlanRepository]
        R3[EntrenadorRepository]
    end

    subgraph CAPA5 [Capa 5: Núcleo e Infraestructura Core]
        K1[CsrfManager: Tokens criptográficos]
        K2[AuthGuard: Control de Roles RBAC]
        K3[DatabaseConnection: Singleton mysqli]
    end

    subgraph MOTOR [Motor de Persistencia]
        DB[(MariaDB 10.4+ / ironforge_gym)]
    end

    %% Flujo unidireccional sin salto de capas
    CAPA1 -->|Petición HTTP / Delegación| CAPA2
    CAPA2 -->|Orquesta Casos de Uso| CAPA3
    CAPA2 -->|Persiste / Consulta Datos| CAPA4
    CAPA3 -.->|Reglas de Negocio Puras| CAPA4
    CAPA4 -->|Usa Conexión Unificada| CAPA5
    CAPA2 -->|Aplica Seguridad Perimetral| CAPA5
    CAPA5 -->|TCP 3306 / SQL Preparado| MOTOR
```

---

## 3. Tabla de Decisiones de Arquitectura frente a Requisitos No Funcionales (RNF)

| RNF Atendido | Métrica / Exigencia del RNF | Decisión Arquitectónica de Diseño | Alternativa Descartada | Razón del Descarte de la Alternativa |
|---|---|---|---|---|
| **RNF-01: Seguridad Criptográfica** | Las contraseñas no se almacenan en texto claro y se protegen con hash y sal. | Implementación centralizada en `AuthGuard` de la función nativa `password_hash($pass, PASSWORD_BCRYPT)` con costo computacional 10, obligando a verificación estricta mediante `password_verify()` antes de otorgar tokens de sesión. | Cifrado reversible bidireccional mediante AES-256 en la base de datos. | El cifrado reversible requiere almacenar la clave de descifrado en el servidor; si el servidor se ve comprometido, las contraseñas de todos los usuarios pueden ser revertidas a texto plano. El hash criptográfico Bcrypt es matemáticamente irreversible y resistente a ataques de diccionario. |
| **RNF-02: Rendimiento en Consultas** | Consultas críticas ejecutadas en menos de 200 ms bajo concurrencia moderada. | Implementación del patrón **Singleton** en `DatabaseConnection` para reutilizar la conexión TCP; creación de índices B-Tree en `email` e índice compuesto en `(id_socio, fecha_fin_membresia)`; aislamiento de sentencias en Repositorios. | Consultar la base de datos abriendo y cerrando una nueva conexión `mysqli_connect()` en cada función o script PHP. | Abrir conexiones TCP en cada llamada satura el pool del sistema operativo, triplica la latencia de respuesta por el *handshake* de red y eleva el tiempo por encima de los 450 ms bajo concurrencia. |
| **RNF-03: Integridad Transaccional (ACID)** | Cero estados inconsistentes en suscripciones y desasignaciones de entrenador. | Uso exclusivo del motor **InnoDB** en MariaDB con transacciones explícitas (`BEGIN`, `COMMIT`, `ROLLBACK`) en `SocioRepository` y restricciones foráneas `ON DELETE RESTRICT` y `ON DELETE CASCADE`. | Emplear el motor MyISAM o resolver la consistencia exclusivamente por código PHP sin llaves foráneas en BD. | MyISAM no soporta transacciones ACID ni llaves foráneas; un fallo en el servidor durante una actualización dejaría un socio sin plan pero con entrenador asignado (violación de la invariante RN-02). |
| **RNF-05: Modularidad y Mantenibilidad** | Separación clara de capas para facilitar la evolución del sistema. | Arquitectura de **Monolito Modular en 5 capas** con autocarga PSR-4 y desacoplamiento mediante patrones Strategy y Repository. | Arquitectura de Microservicios distribuidos basados en contenedores Docker y colas de mensajería (RabbitMQ). | Los microservicios introducen una sobrecarga desproporcionada de infraestructura, complejidad en el despliegue (Docker/Kubernetes), latencia de red entre servicios y dificultad de monitoreo innecesaria para un gimnasio de una sola sede y un equipo de desarrollo unitario. |
| **RNF-06: Seguridad en Tránsito y Red** | Tráfico web cifrado y protección de puertos internos. | Cifrado forzado por HTTPS (puerto 443) con TLS 1.3; aislamiento del puerto 3306 de MariaDB, vinculándolo exclusivamente a la interfaz local (`127.0.0.1`) sin acceso público. | Abrir el puerto 3306 a la red pública para permitir administración remota sin túnel VPN. | Exponer el motor de datos a internet abre vectores de ataque de inyección, escaneo de puertos y ataques de fuerza bruta hacia las credenciales de la base de datos. |

---

## 4. Estilo de Comunicación entre Componentes

1. **Cliente a Servidor Web:** Comunicación síncrona basada en el protocolo **HTTP/HTTPS** sobre el puerto 443. Las vistas transmiten solicitudes mediante métodos `GET` (para navegación y renderizado de interfaces) y `POST` con cabeceras `Content-Type: application/x-www-form-urlencoded` y token CSRF (para operaciones de mutación de datos).
2. **Comunicación Interna en PHP (En-Proceso):** Llamadas directas a métodos orientados a objetos en memoria mediante inyección de dependencias y resolución de clases a través del autocargador PSR-4. Cero sobrecarga de red interna.
3. **Servidor de Aplicación a Base de Datos:** Comunicación síncrona binaria mediante el socket TCP interno de MariaDB sobre el puerto 3306 (`localhost`), utilizando sentencias parametrizadas y preparadas con la extensión nativa `mysqli`.
