# Diagrama de Clases de Diseño (A2) · PowerTrack V1

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Fase:** 02-Planeación · **Actividad:** 06-architecture  
> **Producto:** G2-P1 — Artefactos de diseño de la solución  
> **Caso de Estudio:** POWERTRACK V1 (SIGGS / IronForge Gym)  
> **Criterio de Evaluación:** Criterio 2 de `Rubricas_G2.md` (RAP 593103)

---

## 1. Principios de Diseño Orientado a Objetos Aplicados

El diagrama de clases de diseño formaliza la arquitectura lógica del software de **PowerTrack V1**, aplicando rigurosamente los principios de diseño orientado a objetos:

1. **Alta Cohesión y Responsabilidad Única (SRP):** Ninguna clase agrupa responsabilidades cruzadas. La persistencia se aísla en `SocioRepository`, la conectividad en `DatabaseConnection`, la lógica de membresías en `PlanMembresia` y la representación de identidad en la jerarquía de `Usuario`.
2. **Abstracción y Herencia:** Se formaliza la clase abstracta `Usuario` que centraliza los atributos y comportamientos comunes de seguridad, de la cual heredan `Socio`, `Entrenador` y `Administrador`.
3. **Composición vs. Agregación:** 
   - **Composición:** La clase `Socio` compone a `VigenciaMembresia` (`1 *-- 1`). La vigencia no tiene sentido existencial fuera del socio; si el socio se destruye, su vigencia desaparece con él.
   - **Agregación:** `AsignacionEntrenador` vincula a `Socio` y `Entrenador` (`1 o-- 1`). Si una asignación culmina o un entrenador se retira, los socios y el instructor continúan existiendo de forma autónoma.
4. **Polimorfismo mediante Interfaz:** La interfaz `IEstrategiaCalculoVigencia` define el contrato algorítmico implementado por dos clases concretas: `EstrategiaVigenciaEstandar` (para planes `Basic`, `15 Días` y `Day Pass`) y `EstrategiaVigenciaPremium` (para planes `Pro` y `Elite`), permitiendo que el plan calcule fechas y semáforos sin acoplarse a reglas rígidas.

---

## 2. Diagrama de Clases en Notación Mermaid

```mermaid
classDiagram
    class Usuario {
        <<abstract>>
        #idUsuario: int
        #nombre: string
        #email: string
        #passwordHash: string
        #rol: string
        #activo: bool
        +verificarPassword(plainPassword: string): bool
        +getIdUsuario(): int
        +getRol(): string
        +esActivo(): bool
    }

    class Socio {
        -telefono: string
        -direccion: string
        -fotoPerfil: string
        -planActual: PlanMembresia
        -vigencia: VigenciaMembresia
        +suscribirPlan(plan: PlanMembresia, fechaInicio: DateTime): void
        +calcularEstadoSemaforo(): string
        +tieneCoachAsignado(): bool
        +getAsignacionActiva(): AsignacionEntrenador
    }

    class Entrenador {
        -especialidad: string
        -experienciaAnios: int
        -disponible: bool
        +asignarSocio(socio: Socio): bool
        +desasignarSocio(idSocio: int): void
        +obtenerSociosActivos(): List~Socio~
        +estaDisponible(): bool
    }

    class Administrador {
        -nivelAcceso: string
        -departamento: string
        +crearPlan(plan: PlanMembresia): bool
        +modificarPlan(idPlan: int, datos: array): bool
        +supervisarAuditoria(): array
    }

    class PlanMembresia {
        -idPlan: int
        -nombre: string
        -precio: float
        -duracionDias: int
        -incluyeCoach: bool
        -estrategiaVigencia: IEstrategiaCalculoVigencia
        +calcularVigencia(fechaInicio: DateTime): DateTime
        +permiteCoach(): bool
        +getPrecio(): float
        +getDuracionDias(): int
    }

    class VigenciaMembresia {
        -fechaInicio: DateTime
        -fechaFin: DateTime
        -diasRestantes: int
        -colorSemaforo: string
        +actualizarDiasRestantes(): int
        +getSemaforo(): string
        +estaVencida(): bool
    }

    class AsignacionEntrenador {
        -idAsignacion: int
        -socio: Socio
        -entrenador: Entrenador
        -fechaAsignacion: DateTime
        -fechaFinalizacion: DateTime
        -estado: string
        +finalizarPorDowngrade(motivo: string): void
        +estaActiva(): bool
    }

    class IEstrategiaCalculoVigencia {
        <<interface>>
        +calcularFechaFin(fechaInicio: DateTime, dias: int): DateTime
        +evaluarSemaforo(diasRestantes: int): string
    }

    class EstrategiaVigenciaEstandar {
        +calcularFechaFin(fechaInicio: DateTime, dias: int): DateTime
        +evaluarSemaforo(diasRestantes: int): string
    }

    class EstrategiaVigenciaPremium {
        +calcularFechaFin(fechaInicio: DateTime, dias: int): DateTime
        +evaluarSemaforo(diasRestantes: int): string
    }

    class DatabaseConnection {
        -instancia: DatabaseConnection$
        -conexion: mysqli
        -__construct()
        +getInstancia()$ DatabaseConnection
        +getConnection(): mysqli
    }

    class SocioRepository {
        -db: DatabaseConnection
        +buscarPorId(id: int): Socio
        +guardar(socio: Socio): bool
        +actualizarPlan(idSocio: int, idPlan: int): bool
    }

    %% Relaciones de Herencia
    Usuario <|-- Socio : es_un
    Usuario <|-- Entrenador : es_un
    Usuario <|-- Administrador : es_un

    %% Relaciones de Implementacion de Interfaz (Polimorfismo)
    IEstrategiaCalculoVigencia <|.. EstrategiaVigenciaEstandar : implementa
    IEstrategiaCalculoVigencia <|.. EstrategiaVigenciaPremium : implementa

    %% Asociaciones, Composiciones y Agregaciones
    PlanMembresia o-- IEstrategiaCalculoVigencia : usa
    Socio "1" *-- "1" VigenciaMembresia : compone
    Socio "0..*" --> "0..1" PlanMembresia : suscribe
    Socio "1" o-- "0..*" AsignacionEntrenador : registra
    Entrenador "1" o-- "0..*" AsignacionEntrenador : tutoriza
    SocioRepository ..> DatabaseConnection : consulta
    SocioRepository ..> Socio : mapea
```

---

## 3. Catálogo Detallado de Clases de Diseño

### 3.1 `Usuario` (Clase Abstracta)
- **Visibilidad y Tipado:** Atributos protegidos (`#`) para herencia controlada.
- **Responsabilidad:** Encapsulación de identidad y credenciales del perimetral de acceso.
- **Trazabilidad:** Atiende **RF-02**, **RF-11**, **RNF-01**.

### 3.2 `Socio`
- **Responsabilidad:** Gestión del perfil del cliente, suscripción activa, cálculo del semáforo y control de entrenadores.
- **Trazabilidad:** Atiende **RF-01**, **RF-03**, **RF-04**.

### 3.3 `Entrenador`
- **Responsabilidad:** Administración de disponibilidad de tutoría y seguimiento de socios asignados.
- **Trazabilidad:** Atiende **RF-05**, **RF-07**.

### 3.4 `Administrador`
- **Responsabilidad:** Supervisión global, gobernanza de planes y auditoría operativa.
- **Trazabilidad:** Atiende **RF-08**, **RF-09**.

### 3.5 `PlanMembresia`
- **Responsabilidad:** Parámetros de negocio de las membresías y delegación del cálculo a la estrategia.
- **Trazabilidad:** Atiende **RF-04**, **RF-08**, **RN-01**.

### 3.6 `IEstrategiaCalculoVigencia` & Implementaciones (`EstrategiaVigenciaEstandar`, `EstrategiaVigenciaPremium`)
- **Responsabilidad:** Algoritmos polimórficos para fechas de caducidad y colores del semáforo.
- **Trazabilidad:** Atiende **RF-03**, **RN-03**, Patrón GoF Strategy.

### 3.7 `VigenciaMembresia`
- **Responsabilidad:** Medición de días restantes y estado temporal de la suscripción del socio.
- **Trazabilidad:** Atiende **RF-03**, **RN-03**.

### 3.8 `AsignacionEntrenador`
- **Responsabilidad:** Gestión de la relación de acompañamiento físico y revocación por downgrade.
- **Trazabilidad:** Atiende **RF-05**, **RF-06**, **RN-02**.

### 3.9 `DatabaseConnection`
- **Responsabilidad:** Conexión persistente unificada al motor MariaDB bajo el patrón Singleton.
- **Trazabilidad:** Atiende **RNF-02**, **RNF-03**, Patrón GoF Singleton.

### 3.10 `SocioRepository`
- **Responsabilidad:** Aislamiento de la persistencia de datos relacionales para socios y membresías.
- **Trazabilidad:** Atiende **RNF-05** (Modularidad).
