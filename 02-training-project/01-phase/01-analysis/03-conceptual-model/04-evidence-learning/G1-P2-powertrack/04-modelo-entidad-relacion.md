# Modelo Entidad-Relación (MER) · PowerTrack V1

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Fase:** 01-Análisis · **Actividad:** 03-conceptual-model  
> **Producto:** G1-P2 — Modelo de análisis y verificación  
> **Caso de Estudio:** POWERTRACK V1 (SIGGS / IronForge Gym)  
> **Notación Declarada:** Pata de Gallo (Crow's Foot Notation) con mapeo semántico a Notación Chen

---

## 1. Declaración de Notación y Reglas de Modelado

> [!NOTE]
> **CLASIFICACIÓN DE COHERENCIA CON POWERTRACK V1:**
> - **Base Física Existente (`IMPLEMENTADO EN POWERTRACK V1`):** El código PHP 8 en `C:\xampp\htdocs\POWERTRACK` interactúa con la base de datos física `ironforge_gym` centrada en la tabla histórica `registros` y la tabla complementaria `entrenadores`.
> - **Modelo Conceptual (`PROPUESTA DE DISEÑO - 3FN`):** El presente MER formaliza la estructura conceptual normalizada del dominio del problema para la fase de análisis del SENA, sirviendo como mapa de la refactorización arquitectónica planificada en G2-P2.

El presente Modelo Entidad-Relación (MER) representa la estructura conceptual y relacional de los datos que soportan la operación de **PowerTrack V1**. Se formaliza utilizando la notación **Pata de Gallo (Crow's Foot)** por ser el estándar industrial más legible para bases de datos relacionales, incorporando explícitamente:

1. **Entidades fuertes y débiles:** Distinción clara de entidades autónomas frente a entidades cuya existencia o identificación depende de otra entidad padre.
2. **Cardinalidad y Participación:** Expresión rigurosa de cardinalidades mínimas y máximas:
   - `0..1` (Cero o uno): Participación opcional, cardinalidad máxima uno.
   - `1..1` (Exactamente uno): Participación obligatoria (total), cardinalidad máxima uno.
   - `0..*` (Cero o muchos): Participación opcional, cardinalidad máxima múltiple.
   - `1..*` (Uno o muchos): Participación obligatoria, cardinalidad máxima múltiple.
3. **Resolución de N:M:** Toda relación de muchos a muchos se desacopla mediante una **entidad asociativa** con identificador y atributos de negocio propios.

---

## 2. Catálogo de Entidades Conceptuales (6 Entidades Requeridas)

### 2.1 `USUARIOS` (Entidad Fuerte / Superentidad)
- **Propósito:** Almacena la identidad base, credenciales y perfiles de seguridad de todo actor del sistema.
- **Atributos:**
  - `id_usuario` (PK, Int, Autonumérico): Identificador único del usuario.
  - `nombre` (Varchar(100), Obligatorio): Nombre completo del titular.
  - `email` (Varchar(100), Único, Obligatorio): Correo electrónico institucional o personal para autenticación.
  - `password_hash` (Varchar(255), Obligatorio): Hash criptográfico seguro (Bcrypt con sal).
  - `rol` (Enum('socio','entrenador','admin'), Obligatorio): Discriminador de rol perimetral.
  - `fecha_registro` (Datetime, Obligatorio): Marca temporal de creación.
  - `activo` (Boolean, Default True): Estado de habilitación en el sistema.

### 2.2 `SOCIOS` (Entidad Fuerte / Especialización)
- **Propósito:** Centraliza el expediente deportivo, contacto, vigencia contractual y semáforo de membresía del cliente.
- **Atributos:**
  - `id_socio` (PK, Int, Autonumérico): Identificador único del socio.
  - `id_usuario` (FK, Int, 1..1 con USUARIOS): Vínculo de identidad.
  - `telefono` (Varchar(20), Opcional): Línea móvil de contacto.
  - `direccion` (Varchar(150), Opcional): Residencia del cliente.
  - `foto_perfil` (Varchar(255), Opcional): Ruta local relativa al recurso gráfico (`assets/img/...`).
  - `id_plan_actual` (FK, Int, 0..1 con PLANES): Plan suscrito activo.
  - `fecha_fin_membresia` (Date, Opcional): Fecha de caducidad de la vigencia.
  - `estado_membresia` (Enum('activo','por_vencer','vencido','sin_plan'), Calculado/Persistido): Estado del semáforo.

### 2.3 `ENTRENADORES` (Entidad Fuerte / Especialización)
- **Propósito:** Almacena el perfil técnico, acreditaciones y disponibilidad de los instructores físicos.
- **Atributos:**
  - `id_entrenador` (PK, Int, Autonumérico): Identificador único del instructor.
  - `id_usuario` (FK, Int, 1..1 con USUARIOS): Vínculo de identidad.
  - `especialidad` (Varchar(100), Obligatorio): Rama de instrucción (Hipertrofia, Funcional, Cross-training).
  - `experiencia_anios` (Int, Obligatorio): Años de ejercicio profesional verificable.
  - `certificaciones` (Text, Opcional): Diplomas y títulos acreditados.
  - `biografia` (Text, Opcional): Resumen de perfil visible para el socio.
  - `disponible` (Boolean, Default True): Indicador de cupo abierto para tutorías.

### 2.4 `PLANES` (Entidad Fuerte)
- **Propósito:** Define el catálogo comercial oficial de membresías de PowerTrack V1.
- **Atributos:**
  - `id_plan` (PK, Int, Autonumérico): Código del plan.
  - `nombre` (Varchar(50), Único, Obligatorio): Denominación (`Basic`, `Pro`, `Elite`, `Day Pass`, `15 Días`).
  - `precio` (Decimal(10,2), Obligatorio): Tarifa en COP sin decimales fraccionarios.
  - `duracion_dias` (Int, Obligatorio): Ventana temporal concedida (1, 15, 30 días).
  - `incluye_coach` (Boolean, Obligatorio): Invariante de negocio que habilita la asignación de tutor.
  - `beneficios` (Text, Opcional): Descripción de prerrogativas operativas.
  - `activo` (Boolean, Default True): Disponibilidad en catálogo.

### 2.5 `ASIGNACIONES_ENTRENADOR` (Entidad Asociativa / Resolución N:M)
- **Propósito:** Resuelve la relación de muchos a muchos histórica y operativa entre `SOCIOS` y `ENTRENADORES`, permitiendo auditoría y control de invariantes (RN-02).
- **Atributos:**
  - `id_asignacion` (PK, Int, Autonumérico): Identificador de la asignación.
  - `id_socio` (FK, Int, Obligatorio): Socio asignado.
  - `id_entrenador` (FK, Int, Obligatorio): Entrenador responsable.
  - `fecha_asignacion` (Datetime, Obligatorio): Momento exacto de confirmación.
  - `fecha_finalizacion` (Datetime, Opcional): Fecha de revocación o cambio de plan.
  - `estado` (Enum('activa','finalizada','cancelada'), Obligatorio): Estado del vínculo.
  - `observaciones` (Varchar(255), Opcional): Causa de cierre (p. ej., "Downgrade a Plan Basic").

### 2.6 `HISTORIAS_EXITO` (Entidad Débil por Dependencia de Existencia)
- **Propósito:** Registra los hitos y transformaciones físicas de los socios. No puede existir de manera aislada sin un socio que respalde el testimonio.
- **Atributos:**
  - `id_historia` (PK, Int, Autonumérico): Identificador del hito.
  - `id_socio` (FK, Int, Obligatorio): Socio autor del testimonio (integridad existencial total).
  - `titulo` (Varchar(120), Obligatorio): Resumen del logro.
  - `descripcion` (Text, Obligatorio): Detalle de la rutina y cambios nutricionales.
  - `peso_inicial` (Decimal(5,2), Obligatorio): Peso inicial en kg.
  - `peso_actual` (Decimal(5,2), Obligatorio): Peso alcanzado en kg.
  - `foto_antes` (Varchar(255), Opcional): Ruta a evidencia inicial.
  - `foto_despues` (Varchar(255), Opcional): Ruta a evidencia final.
  - `visible_publico` (Boolean, Default False): Autorización de publicación en la landing page.
  - `fecha_creacion` (Datetime, Obligatorio): Fecha de registro.

---

## 3. Matriz de Relaciones, Cardinalidades y Participación

| Entidad Origen | Verbo / Rol | Entidad Destino | Cardinalidad Origen | Cardinalidad Destino | Participación | Tipo de Relación |
|---|---|---|:---:|:---:|:---:|:---:|
| **USUARIOS** | *especializa en* | **SOCIOS** | 1 (1..1) | 0..1 | Parcial en destino (rol determina tipo) | 1 a 0..1 |
| **USUARIOS** | *especializa en* | **ENTRENADORES** | 1 (1..1) | 0..1 | Parcial en destino | 1 a 0..1 |
| **PLANES** | *es contratado por* | **SOCIOS** | 1 (1..1) | 0..* | Opcional en socios (socio nuevo sin plan) | 1 a N |
| **SOCIOS** | *recibe instrucción de* | **ENTRENADORES** | 0..* | 0..* | Resuelta vía `ASIGNACIONES_ENTRENADOR` | N a M (Desacoplada) |
| **SOCIOS** | *origina* | **ASIGNACIONES_ENTRENADOR** | 1 (1..1) | 0..* | Socio puede tener 0 o muchas en histórico | 1 a N |
| **ENTRENADORES** | *atiende* | **ASIGNACIONES_ENTRENADOR** | 1 (1..1) | 0..* | Entrenador tutoriza 0 o muchas | 1 a N |
| **SOCIOS** | *publica* | **HISTORIAS_EXITO** | 1 (1..1) | 0..* | Dependencia existencial (Entidad débil) | 1 a N |

---

## 4. Diagrama Conceptual en Notación Mermaid

```mermaid
erDiagram
    USUARIOS ||--o| SOCIOS : "es_un (1:0..1)"
    USUARIOS ||--o| ENTRENADORES : "es_un (1:0..1)"
    PLANES ||--o{ SOCIOS : "aplica_a (1:0..N)"
    SOCIOS ||--o{ ASIGNACIONES_ENTRENADOR : "recibe (1:0..N)"
    ENTRENADORES ||--o{ ASIGNACIONES_ENTRENADOR : "atiende (1:0..N)"
    SOCIOS ||--o{ HISTORIAS_EXITO : "documenta (1:0..N) [debil]"

    USUARIOS {
        int id_usuario PK
        string nombre
        string email UK
        string password_hash
        string rol
        datetime fecha_registro
        boolean activo
    }

    SOCIOS {
        int id_socio PK
        int id_usuario FK
        string telefono
        string direccion
        string foto_perfil
        int id_plan_actual FK
        date fecha_fin_membresia
        string estado_membresia
    }

    ENTRENADORES {
        int id_entrenador PK
        int id_usuario FK
        string especialidad
        int experiencia_anios
        string certificaciones
        text biografia
        boolean disponible
    }

    PLANES {
        int id_plan PK
        string nombre UK
        decimal precio
        int duracion_dias
        boolean incluye_coach
        text beneficios
        boolean activo
    }

    ASIGNACIONES_ENTRENADOR {
        int id_asignacion PK
        int id_socio FK
        int id_entrenador FK
        datetime fecha_asignacion
        datetime fecha_finalizacion
        string estado
        string observaciones
    }

    HISTORIAS_EXITO {
        int id_historia PK
        int id_socio FK
        string titulo
        text descripcion
        decimal peso_inicial
        decimal peso_actual
        string foto_antes
        string foto_despues
        boolean visible_publico
        datetime fecha_creacion
    }
```

---

## 5. Justificación de Entidad Débil y Entidad Asociativa

1. **Entidad Débil (`HISTORIAS_EXITO`):** Cumple con la definición formal de debilidad por existencia: no puede concebirse un testimonio de transformación física sin la preexistencia de un `SOCIO`. Si un socio es eliminado definitivamente del sistema (o revocado), sus testimonios asociados pierden identidad de dominio y deben ser retirados o archivados (`ON DELETE CASCADE` o soft-delete).
2. **Entidad Asociativa (`ASIGNACIONES_ENTRENADOR`):** En PowerTrack V1, la relación entre un socio y un entrenador no es un enlace estático. Requiere atributos operacionales indispensables como `fecha_asignacion`, `fecha_finalizacion` y `estado` para hacer cumplir la **Regla de Negocio RN-02** (cuando un socio degrada su plan a Basic, el sistema finaliza de forma inmediata la asignación activa y registra el motivo en `observaciones`).
