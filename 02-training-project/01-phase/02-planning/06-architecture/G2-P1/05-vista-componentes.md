# Vista de Componentes del Software (A5) · PowerTrack V1

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Fase:** 02-Planeación · **Actividad:** 06-architecture  
> **Producto:** G2-P1 — Artefactos de diseño de la solución  
> **Caso de Estudio:** POWERTRACK V1 (SIGGS / IronForge Gym)  
> **Criterio de Evaluación:** Criterio 5 de `Rubricas_G2.md` (RAP 593103)

---

## 1. Definición de Componentes y Principios de Modularidad

La vista de componentes modela la estructura lógica del sistema en unidades de software autónomas, de alta cohesión y bajo acoplamiento. Cada componente encapsula un conjunto de clases relacionadas funcionalmente y expone sus servicios exclusivamente a través de **interfaces provistas** (contratos públicos), consumiendo los servicios de otros componentes mediante **interfaces requeridas**.

---

## 2. Diagrama de Componentes en Notación Mermaid

```mermaid
flowchart TD
    subgraph UI [Capa de Presentación Web]
        W_SOCIO[Vista Socio: perfil.php]
        W_AUTH[Vista Acceso: login.php]
        W_ADMIN[Vista Admin: admin.php]
    end

    subgraph CMP_AUTH [Componente: AuthComponent]
        direction TB
        AUTH_INT_P(«interface»\nIAuthService)
        AUTH_GUARD_P(«interface»\nISecurityGuard)
        AUTH_CLASSES[Clases: Usuario, AuthGuard,\nCsrfManager, SessionManager]
    end

    subgraph CMP_SOCIO [Componente: SocioComponent]
        direction TB
        SOCIO_INT_P(«interface»\nISocioService)
        SOCIO_MEM_P(«interface»\nIMembershipManagement)
        SOCIO_CLASSES[Clases: Socio, PlanMembresia,\nVigenciaMembresia, Estrategias GoF]
    end

    subgraph CMP_COACH [Componente: CoachComponent]
        direction TB
        COACH_INT_P(«interface»\nITrainerAssignment)
        COACH_DASH_P(«interface»\nICoachDashboard)
        COACH_CLASSES[Clases: Entrenador,\nAsignacionEntrenador, Policy]
    end

    subgraph CMP_ADMIN [Componente: AdminComponent]
        direction TB
        ADMIN_INT_P(«interface»\nIAdminDashboard)
        ADMIN_CAT_P(«interface»\nIPlanCatalogManagement)
        ADMIN_CLASSES[Clases: Administrador,\nAdminController]
    end

    subgraph CMP_DATA [Componente: PersistenceComponent]
        direction TB
        DATA_CONN_P(«interface»\nIPersistenceConnection)
        DATA_REPO_P(«interface»\nIRepositories)
        DATA_CLASSES[Clases: DatabaseConnection,\nSocioRepository, PlanRepository]
    end

    subgraph EXT_DB [Servidor de Datos Físico]
        MARIADB[(MariaDB 10.4+)]
    end

    %% Relaciones UI a Componentes
    W_AUTH -->|invoca| AUTH_INT_P
    W_SOCIO -->|invoca| SOCIO_INT_P
    W_ADMIN -->|invoca| ADMIN_INT_P

    %% Dependencias entre Componentes
    SOCIO_CLASSES -->|requiere| AUTH_GUARD_P
    SOCIO_CLASSES -->|requiere| COACH_INT_P
    SOCIO_CLASSES -->|requiere| DATA_REPO_P

    COACH_CLASSES -->|requiere| AUTH_GUARD_P
    COACH_CLASSES -->|requiere| DATA_REPO_P

    ADMIN_CLASSES -->|requiere| AUTH_GUARD_P
    ADMIN_CLASSES -->|requiere| SOCIO_MEM_P
    ADMIN_CLASSES -->|requiere| DATA_REPO_P

    AUTH_CLASSES -->|requiere| DATA_CONN_P

    DATA_CLASSES -->|conexión TCP 3306| MARIADB
```

---

## 3. Matriz de Componentes, Interfaces y Requisitos Atendidos

| Componente | Interfaz que Provee | Interfaz que Requiere | Clases que Agrupa | Requisitos que Atiende |
|---|---|---|---|:---:|
| **`AuthComponent`** | `IAuthService`<br>`ISecurityGuard` | `IPersistenceConnection`<br>`IUserRepository` | `Usuario`, `AuthGuard`, `CsrfManager`, `SessionManager` | **RF-01, RF-02, RF-11, RF-12, RNF-01** |
| **`SocioComponent`** | `ISocioService`<br>`IMembershipManagement` | `ISecurityGuard`<br>`ITrainerAssignment`<br>`IRepositories` | `Socio`, `PlanMembresia`, `VigenciaMembresia`, `IEstrategiaCalculoVigencia`, `EstrategiaVigenciaEstandar`, `EstrategiaVigenciaPremium` | **RF-01, RF-03, RF-04, RN-01, RN-03** |
| **`CoachComponent`** | `ITrainerAssignment`<br>`ICoachDashboard` | `ISecurityGuard`<br>`ISocioService`<br>`IRepositories` | `Entrenador`, `AsignacionEntrenador`, `EntrenadorAuthPolicy` | **RF-05, RF-06, RF-07, RN-02** |
| **`AdminComponent`** | `IAdminDashboard`<br>`IPlanCatalogManagement` | `ISecurityGuard`<br>`IMembershipManagement`<br>`IRepositories` | `Administrador`, `PlanMembresia`, `AdminController` | **RF-08, RF-09, RNF-04** |
| **`PersistenceComponent`** | `IPersistenceConnection`<br>`IRepositories` | Driver de bajo nivel MariaDB (`mysqli`) | `DatabaseConnection`, `SocioRepository`, `PlanRepository`, `EntrenadorRepository` | **RNF-02, RNF-03, RNF-05** |

---

## 4. Descripción Operativa de Interfaces

1. **`IAuthService`:** Expone los métodos `autenticar(email, password): bool` y `cerrarSesion(): void`.
2. **`ISecurityGuard`:** Provee `validarRol(rolRequerido): void` y `verificarTokenCsrf(token): bool`.
3. **`ISocioService`:** Expone `consultarPerfil(idSocio): SocioDTO` y `actualizarSuscripcion(idSocio, idPlan): ResultadoOperacion`.
4. **`ITrainerAssignment`:** Provee `asignarEntrenador(idSocio, idCoach): bool` y `revocarPorDowngrade(idSocio): void` (garantiza la regla RN-02).
5. **`IRepositories`:** Unifica contratos de persistencia transaccional bajo el motor relacional.
