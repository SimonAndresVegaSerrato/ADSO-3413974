# Modelo Conceptual de Datos (B1) · PowerTrack V1

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Fase:** 02-Planeación · **Actividad:** 06-architecture  
> **Producto:** G2-P2 — Modelo de datos y verificación  
> **Caso de Estudio:** POWERTRACK V1 (SIGGS / IronForge Gym)  
> **Criterio de Evaluación:** Criterio 1 de `Rubricas_G2.md` (RAP 593101 · 15 %)

---

## 1. Justificación del Tipo de Base de Datos Seleccionado

Para soportar la persistencia de **PowerTrack V1**, se ratifica la selección de una **Base de Datos Relacional SQL (MariaDB 10.4+ / MySQL)** operando bajo el motor transaccional **InnoDB**. Esta decisión técnica responde a 4 condiciones concretas del gimnasio IronForge:

1. **Garantía Transaccional ACID:** Operaciones críticas como la actualización de planes, asignación de coach y revocación por downgrade (RN-02) requieren atomicidad y consistencia estricta para evitar discrepancias contractuales.
2. **Relaciones Fijas con Cardinalidades Matemáticas:** Las entidades del dominio (usuarios, socios, entrenadores, planes, vigencias) presentan esquemas estructurados y relaciones estables de 1:1, 1:N y N:M que se optimizan de forma nativa mediante álgebra relacional.
3. **Integridad Referencial con Restricciones Físicas:** El motor SQL previene registros huérfanos y asegura el cumplimiento de reglas del negocio mediante llaves foráneas (`FK`), restricciones `CHECK` y cláusulas `ON DELETE RESTRICT / CASCADE`.
4. **Rendimiento e Indexación B-Tree:** Las consultas de autenticación y cálculo de semáforo de membresías se resuelven en menos de 200 ms gracias a índices estructurados, cumpliendo a cabalidad con el requisito no funcional **RNF-02**.

---

## 2. Catálogo de Entidades Conceptuales (7 Entidades Definidas)

### 2.1 `USUARIO`
- **Identificador Único:** `id_usuario`
- **Atributos:** `nombre`, `email` (único), `password_hash`, `rol` (`socio`, `entrenador`, `admin`), `fecha_registro`, `activo`.
- **Trazabilidad:** Atiende **RF-01**, **RF-02**, **RF-11**, **RNF-01**.

### 2.2 `SOCIO`
- **Identificador Único:** `id_socio`
- **Atributos:** `id_usuario`, `telefono`, `direccion`, `foto_perfil`, `id_plan_actual`, `fecha_fin_membresia`, `estado_membresia`.
- **Trazabilidad:** Atiende **RF-01**, **RF-03**, **RF-04**.

### 2.3 `ENTRENADOR`
- **Identificador Único:** `id_entrenador`
- **Atributos:** `id_usuario`, `especialidad`, `experiencia_anios`, `certificaciones`, `biografia`, `disponible`.
- **Trazabilidad:** Atiende **RF-05**, **RF-07**.

### 2.4 `PLAN`
- **Identificador Único:** `id_plan`
- **Atributos:** `nombre` (único: `Basic`, `Pro`, `Elite`, `15 Días`, `Day Pass`), `precio`, `duracion_dias`, `incluye_coach`, `beneficios`, `activo`.
- **Trazabilidad:** Atiende **RF-04**, **RF-08**, **RN-01**.

### 2.5 `ASIGNACION_ENTRENADOR` (Entidad Asociativa N:M)
- **Identificador Único:** `id_asignacion`
- **Atributos:** `id_socio`, `id_entrenador`, `fecha_asignacion`, `fecha_finalizacion`, `estado` (`activa`, `finalizada`), `observaciones`.
- **Trazabilidad:** Atiende **RF-05**, **RF-06**, **RN-02**.

### 2.6 `HISTORIA_EXITO` (Entidad Débil por Existencia)
- **Identificador Único:** `id_historia`
- **Atributos:** `id_socio`, `titulo`, `descripcion`, `peso_inicial`, `peso_actual`, `foto_antes`, `foto_despues`, `visible_publico`, `fecha_creacion`.
- **Trazabilidad:** Atiende **RF-10**.

### 2.7 `PAGO_MEMBRESIA`
- **Identificador Único:** `id_pago`
- **Atributos:** `id_socio`, `id_plan`, `monto`, `metodo_pago` (`efectivo`, `transferencia`, `datafono`), `referencia_transaccion`, `fecha_pago`, `estado`.
- **Trazabilidad:** Atiende **RF-04**, **RNF-03**.

---

## 3. Matriz de Relaciones, Cardinalidades y Verbos

| Entidad Origen | Verbo de Relación | Entidad Destino | Cardinalidad Mín/Máx Origen | Cardinalidad Mín/Máx Destino | Tipo Relación |
|---|---|---|:---:|:---:|:---:|
| **USUARIO** | *especializa en* | **SOCIO** | (1, 1) | (0, 1) | 1 a 0..1 |
| **USUARIO** | *especializa en* | **ENTRENADOR** | (1, 1) | (0, 1) | 1 a 0..1 |
| **PLAN** | *es contratado por* | **SOCIO** | (1, 1) | (0, N) | 1 a N |
| **SOCIO** | *recibe tutoría de* | **ENTRENADOR** | (0, N) | (0, N) | N a M (Asociativa) |
| **SOCIO** | *origina* | **ASIGNACION_ENTRENADOR** | (1, 1) | (0, N) | 1 a N |
| **ENTRENADOR** | *atiende* | **ASIGNACION_ENTRENADOR** | (1, 1) | (0, N) | 1 a N |
| **SOCIO** | *documenta* | **HISTORIA_EXITO** | (1, 1) | (0, N) | 1 a N (Débil) |
| **SOCIO** | *abona* | **PAGO_MEMBRESIA** | (1, 1) | (0, N) | 1 a N |
| **PLAN** | *se factura en* | **PAGO_MEMBRESIA** | (1, 1) | (0, N) | 1 a N |

---

## 4. Diagrama Conceptual de Datos en Notación Mermaid

```mermaid
erDiagram
    USUARIO ||--o| SOCIO : "especializa_en (1:0..1)"
    USUARIO ||--o| ENTRENADOR : "especializa_en (1:0..1)"
    PLAN ||--o{ SOCIO : "se_asigna_a (1:0..N)"
    SOCIO ||--o{ ASIGNACION_ENTRENADOR : "recibe (1:0..N)"
    ENTRENADOR ||--o{ ASIGNACION_ENTRENADOR : "atiende (1:0..N)"
    SOCIO ||--o{ HISTORIA_EXITO : "publica (1:0..N) [debil]"
    SOCIO ||--o{ PAGO_MEMBRESIA : "realiza (1:0..N)"
    PLAN ||--o{ PAGO_MEMBRESIA : "se_cancela_en (1:0..N)"

    USUARIO {
        int id_usuario PK
        string nombre
        string email UK
        string password_hash
        string rol
        datetime fecha_registro
        boolean activo
    }

    SOCIO {
        int id_socio PK
        int id_usuario FK
        string telefono
        string direccion
        string foto_perfil
        int id_plan_actual FK
        date fecha_fin_membresia
        string estado_membresia
    }

    ENTRENADOR {
        int id_entrenador PK
        int id_usuario FK
        string especialidad
        int experiencia_anios
        string certificaciones
        text biografia
        boolean disponible
    }

    PLAN {
        int id_plan PK
        string nombre UK
        decimal precio
        int duracion_dias
        boolean incluye_coach
        text beneficios
        boolean activo
    }

    ASIGNACION_ENTRENADOR {
        int id_asignacion PK
        int id_socio FK
        int id_entrenador FK
        datetime fecha_asignacion
        datetime fecha_finalizacion
        string estado
        string observaciones
    }

    HISTORIA_EXITO {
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

    PAGO_MEMBRESIA {
        int id_pago PK
        int id_socio FK
        int id_plan FK
        decimal monto
        string metodo_pago
        string referencia_transaccion
        datetime fecha_pago
        string estado
    }
```
