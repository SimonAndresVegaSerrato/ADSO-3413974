# MODELO CONCEPTUAL DE DOMINIO DEL SOFTWARE

> **Guía 1 · Producto 2 (G1-P2) · Artefacto (c)**  
> **Programa:** Análisis y Desarrollo de Software (ADSO) · Ficha 3413974  
> **Proyecto:** POWERTRACK V1 (SIGGS / IronForge Gym)  
> **Autor:** Simón Andrés Vega Serrato (GitHub: `SimonAndresVegaSerrato`)  
> **Criterio Rúbrica:** C3 (RAP 592373 · Peso 10 %)

---

## 1. Definición y Justificación de Clases Conceptuales

El modelo de dominio de **POWERTRACK V1** representa los conceptos y reglas de negocio del gimnasio *IronForge Gym* en un nivel abstracto de análisis, prescindiendo totalmente de métodos, drivers, SQL o detalles de tecnología. Se definen **8 clases conceptuales**, estructuradas con atributos de negocio puros, multiplicidades rigurosas, una jerarquía de **generalización** y una **clase de asociación**:

| # | Clase Conceptual | Tipo / Rol | Atributos de Negocio Principales | Responsabilidad Conceptual en el Negocio |
|---|---|---|---|---|
| **1** | **`Usuario`** | Clase Base Abstracta (Generalización) | `documentoIdentidad`<br>`nombreCompleto`<br>`correoElectronico`<br>`telefonoContacto`<br>`fechaRegistro` | Representa la identidad abstracta de toda persona registrada que accede o interactúa con el sistema. |
| **2** | **`Socio`** | Subclase Especializada | `fechaNacimiento`<br>`objetivoFisico`<br>`fotoPerfil`<br>`fechaVencimiento` | Miembro inscrito en el gimnasio que disfruta de las instalaciones y posee una membresía activa. |
| **3** | **`Entrenador`** | Subclase Especializada | `especialidadDeportiva`<br>`cupoMaximo`<br>`estadoDisponibilidad` | Instructor profesional capacitado para dirigir rutinas y entrenamientos a socios de planes avanzados. |
| **4** | **`Administrador`** | Subclase Especializada | `nivelAcceso`<br>`areaGestion` | Personal con autoridad directiva responsable de métricas, catálogo y auditoría operativa. |
| **5** | **`PlanMembresia`** | Concepto Maestro | `nombrePlan`<br>`tarifaOficial`<br>`duracionDias`<br>`permiteEntrenador`<br>`permiteNutricion` | Catálogo de tipos de membresía que determinan el costo, vigencia y privilegios del socio (`Basic`, `Pro`, `Elite`, `Day Pass`, `15 Días`). |
| **6** | **`VigenciaMembresia`** | Concepto Transaccional | `fechaInicio`<br>`fechaFin`<br>`estadoCalculado`<br>`diasRestantes` | Registro del periodo temporal durante el cual el socio tiene autorización de acceso al gimnasio. |
| **7** | **`AsignacionEntrenador`** | **Clase de Asociación** (Socio $\longleftrightarrow$ Coach) | `fechaAsignacion`<br>`estadoAsignacion`<br>`observaciones` | Resuelve la vinculación temporal y seguimiento entre un atleta suscrito a planes `Pro`/`Elite` y su entrenador asignado. |
| **8** | **`HistoriaTransformacion`** | Concepto de Comunidad | `testimonioProgreso`<br>`fechaPublicacion`<br>`estadoAprobacion` | Testimonio redactado por el socio para evidenciar sus cambios físicos y motivar a la comunidad deportiva. |

---

## 2. Diagrama del Modelo de Dominio en Mermaid (UML 2.5)

```mermaid
classDiagram
    %% Jerarquía de Generalización
    class Usuario {
        <<Abstract>>
        +String documentoIdentidad
        +String nombreCompleto
        +String correoElectronico
        +String telefonoContacto
        +Date fechaRegistro
    }

    class Socio {
        +Date fechaNacimiento
        +String objetivoFisico
        +String fotoPerfil
        +Date fechaVencimiento
    }

    class Entrenador {
        +String especialidadDeportiva
        +Integer cupoMaximo
        +Boolean estadoDisponibilidad
    }

    class Administrador {
        +String nivelAcceso
        +String areaGestion
    }

    Usuario <|-- Socio : es un
    Usuario <|-- Entrenador : es un
    Usuario <|-- Administrador : es un

    %% Conceptos de Negocio y Relaciones
    class PlanMembresia {
        +String nombrePlan
        +Decimal tarifaOficial
        +Integer duracionDias
        +Boolean permiteEntrenador
        +Boolean permiteNutricion
    }

    class VigenciaMembresia {
        +Date fechaInicio
        +Date fechaFin
        +String estadoCalculado
        +Integer diasRestantes
    }

    class HistoriaTransformacion {
        +String testimonioProgreso
        +Date fechaPublicacion
        +String estadoAprobacion
    }

    class AsignacionEntrenador {
        <<AssociationClass>>
        +Date fechaAsignacion
        +String estadoAsignacion
        +String observaciones
    }

    %% Asociaciones con multiplicidades
    Socio "1" --> "1..*" VigenciaMembresia : posee
    VigenciaMembresia "*" --> "1" PlanMembresia : rige bajo
    Socio "1" --> "0..*" HistoriaTransformacion : redacta
    
    %% Relación N:M mediada por Clase de Asociación
    Socio "0..*" .. AsignacionEntrenador : vincula
    Entrenador "1" .. AsignacionEntrenador : atiende
    Socio "0..*" --> "0..1" Entrenador : tiene asignado (solo Pro/Elite)
    Administrador "1" --> "*" PlanMembresia : administra
```

---

## 3. Justificación de Multiplicidades y Reglas de Negocio en el Dominio

1. **`Socio 1 --> 1..* VigenciaMembresia`**: Un socio posee un historial continuo de vigencias temporales (desde su inscripción inicial hasta sus renovaciones sucesivas).
2. **`VigenciaMembresia * --> 1 PlanMembresia`**: Cada vigencia corresponde unívocamente a una categoría de plan aprobada en la fecha de adquisición.
3. **`Socio 0..* --> 0..1 Entrenador` (RN-02)**: Un socio puede no tener entrenador (si está en `Basic`, `Day Pass` o `15 Días`), o tener **a lo sumo uno (0..1)** si cuenta con plan `Pro` o `Elite`. Un entrenador puede atender de 0 a 15 atletas simultáneamente.
4. **Clase de Asociación `AsignacionEntrenador`**: La relación entre el socio y el entrenador no es una simple línea estática; posee atributos propios como la fecha de inicio del ciclo de entrenamiento y el estado de la asignación.
