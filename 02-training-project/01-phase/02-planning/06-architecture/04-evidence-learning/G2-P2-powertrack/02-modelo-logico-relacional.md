# Modelo Lógico Relacional y Reglas de Transformación (B2) · PowerTrack V1

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Fase:** 02-Planeación · **Actividad:** 06-architecture  
> **Producto:** G2-P2 — Modelo de datos y verificación  
> **Caso de Estudio:** POWERTRACK V1 (SIGGS / IronForge Gym)  
> **Criterio de Evaluación:** Criterio 2 de `Rubricas_G2.md` (RAP 593101 · 15 %)

---

## 1. Cuadro de Reglas de Transformación Conceptual $\rightarrow$ Lógico

> [!IMPORTANT]
> **CLASIFICACIÓN DE COHERENCIA Y EVOLUCIÓN ARQUITECTÓNICA:**
> - **Base de Datos Física Operativa (`IMPLEMENTADO EN POWERTRACK V1`):** El sistema físico en ejecución local interactúa mediante `MysqliSocioRepository` con la tabla histórica `registros` y la tabla `entrenadores`.
> - **Modelo Lógico Normalizado (`PROPUESTA DE DISEÑO - 3FN`):** El modelo relacional de 9 tablas aquí presentado constituye la **propuesta de diseño formalizada en 3FN** exigida por la Guía G2-P2 del SENA para erradicar redundancias y desacoplar responsabilidades.

La transición del Modelo Conceptual (B1) al Modelo Lógico Relacional (B2) se realiza aplicando rigurosamente la teoría de bases de datos relacionales de Codd, garantizando integridad referencial y ausencia de anomalías de modificación:

| # | Regla Teórica de Transformación | Caso Específico en PowerTrack V1 | Resultado en el Modelo Lógico Relacional |
|:---:|---|---|---|
| **1** | **Resolución de Relación N:M:** Toda relación de muchos a muchos se descompone en una **tabla intermedia asociativa** con llave foránea a cada extremo y atributos operacionales propios. | Un socio puede tener varios entrenadores en su histórico y un entrenador tutela a múltiples socios simultáneamente. | Se crea la tabla `asignaciones_entrenador` con `id_asignacion` (PK), `id_socio` (FK), `id_entrenador` (FK), `fecha_asignacion`, `fecha_finalizacion`, `estado` y `observaciones`. |
| **2** | **Relación 1:N (Uno a Muchos):** La clave primaria del lado "uno" migra como **clave foránea (FK)** a la tabla del lado "muchos". | Un plan de membresía es suscrito por múltiples socios; un socio publica múltiples testimonios; un socio registra múltiples pagos. | Se adiciona `id_plan_actual` (FK) en la tabla `socios`; se adiciona `id_socio` (FK) en `historias_exito`; se adicionan `id_socio` (FK) e `id_plan` (FK) en `pagos_suscripciones`. |
| **3** | **Relación 1:1 (Especialización):** La clave primaria de la superentidad migra como **FK con restricción de UNICIDAD (`UNIQUE`)** en las entidades hijas. | Todo socio o entrenador es un usuario autenticable, pero un registro de usuario solo puede corresponder a un único perfil especializado. | `socios.id_usuario` (INT, NOT NULL, UNIQUE) y `entrenadores.id_usuario` (INT, NOT NULL, UNIQUE) apuntan a `usuarios.id_usuario`. |
| **4** | **Atributos Multivaluados:** Ninguna columna almacena listas o valores separados por comas (violación de 1FN). Se segregan a una **tabla subordinada**. | Los socios y usuarios pueden disponer de múltiples líneas de contacto (celular personal, fijo, teléfono de emergencia). | Se extrae la columna a la tabla `telefonos_contacto` con `id_telefono` (PK), `id_usuario` (FK), `numero` y `tipo`. |
| **5** | **Entidad Débil por Dependencia de Existencia:** La entidad dependiente incluye la PK de la entidad padre como FK obligatoria (`NOT NULL`) con cláusula de acción referencial coordinada. | La tabla `historias_exito` no puede existir sin un socio que respalde el testimonio. | `historias_exito.id_socio` es FK obligatoria con acción referencial `ON DELETE CASCADE`. |
| **6** | **Trazabilidad y Auditoría de Seguridad:** Las mutaciones y accesos sensibles se aíslan en tablas de bitácora no modificables. | Se requiere registrar accesos perimetrales, IP de origen y éxito de login. | Se formaliza la tabla `auditoria_accesos` con `id_auditoria` (PK), `id_usuario` (FK), `ip_origen`, `user_agent`, `evento` y `fecha_evento`. |

---

## 2. Catálogo de Tablas del Modelo Lógico (9 Tablas Formalizadas)

```text
1. usuarios (id_usuario [PK], nombre, email [UK], password_hash, rol, fecha_registro, activo)
2. telefonos_contacto (id_telefono [PK], id_usuario [FK], numero, tipo)
3. socios (id_socio [PK], id_usuario [FK, UK], telefono_principal, direccion, foto_perfil, id_plan_actual [FK], fecha_fin_membresia, estado_membresia)
4. entrenadores (id_entrenador [PK], id_usuario [FK, UK], especialidad, experiencia_anios, certificaciones, biografia, disponible)
5. planes (id_plan [PK], nombre [UK], precio, duracion_dias, incluye_coach, beneficios, activo)
6. asignaciones_entrenador (id_asignacion [PK], id_socio [FK], id_entrenador [FK], fecha_asignacion, fecha_finalizacion, estado, observaciones)
7. historias_exito (id_historia [PK], id_socio [FK], titulo, descripcion, peso_inicial, peso_actual, foto_antes, foto_despues, visible_publico, fecha_creacion)
8. pagos_suscripciones (id_pago [PK], id_socio [FK], id_plan [FK], monto, metodo_pago, referencia_transaccion [UK], fecha_pago, estado)
9. auditoria_accesos (id_auditoria [PK], id_usuario [FK], ip_origen, user_agent, evento, fecha_evento, exito)
```

---

## 3. Diagrama Lógico Relacional en Notación Mermaid

```mermaid
erDiagram
    usuarios ||--o| socios : "FK: id_usuario (1:1 UNIQUE)"
    usuarios ||--o| entrenadores : "FK: id_usuario (1:1 UNIQUE)"
    usuarios ||--o{ telefonos_contacto : "FK: id_usuario (1:N)"
    usuarios ||--o{ auditoria_accesos : "FK: id_usuario (1:N)"
    planes ||--o{ socios : "FK: id_plan_actual (1:N)"
    socios ||--o{ asignaciones_entrenador : "FK: id_socio (1:N)"
    entrenadores ||--o{ asignaciones_entrenador : "FK: id_entrenador (1:N)"
    socios ||--o{ historias_exito : "FK: id_socio (1:N) [CASCADE]"
    socios ||--o{ pagos_suscripciones : "FK: id_socio (1:N)"
    planes ||--o{ pagos_suscripciones : "FK: id_plan (1:N)"

    usuarios {
        int id_usuario PK "AUTO_INCREMENT"
        varchar_100 nombre "NOT NULL"
        varchar_100 email UK "NOT NULL"
        varchar_255 password_hash "NOT NULL"
        enum rol "NOT NULL"
        datetime fecha_registro "NOT NULL"
        boolean activo "DEFAULT TRUE"
    }

    telefonos_contacto {
        int id_telefono PK "AUTO_INCREMENT"
        int id_usuario FK "NOT NULL"
        varchar_20 numero "NOT NULL"
        enum tipo "NOT NULL"
    }

    socios {
        int id_socio PK "AUTO_INCREMENT"
        int id_usuario FK,UK "NOT NULL"
        varchar_20 telefono_principal
        varchar_150 direccion
        varchar_255 foto_perfil
        int id_plan_actual FK
        date fecha_fin_membresia
        enum estado_membresia "NOT NULL"
    }

    entrenadores {
        int id_entrenador PK "AUTO_INCREMENT"
        int id_usuario FK,UK "NOT NULL"
        varchar_100 especialidad "NOT NULL"
        int experiencia_anios "NOT NULL"
        text certificaciones
        text biografia
        boolean disponible "DEFAULT TRUE"
    }

    planes {
        int id_plan PK "AUTO_INCREMENT"
        varchar_50 nombre UK "NOT NULL"
        decimal_10_2 precio "NOT NULL"
        int duracion_dias "NOT NULL"
        boolean incluye_coach "NOT NULL"
        text beneficios
        boolean activo "DEFAULT TRUE"
    }

    asignaciones_entrenador {
        int id_asignacion PK "AUTO_INCREMENT"
        int id_socio FK "NOT NULL"
        int id_entrenador FK "NOT NULL"
        datetime fecha_asignacion "NOT NULL"
        datetime fecha_finalizacion
        enum estado "NOT NULL"
        varchar_255 observaciones
    }

    historias_exito {
        int id_historia PK "AUTO_INCREMENT"
        int id_socio FK "NOT NULL"
        varchar_120 titulo "NOT NULL"
        text descripcion "NOT NULL"
        decimal_5_2 peso_inicial "NOT NULL"
        decimal_5_2 peso_actual "NOT NULL"
        varchar_255 foto_antes
        varchar_255 foto_despues
        boolean visible_publico "DEFAULT FALSE"
        datetime fecha_creacion "NOT NULL"
    }

    pagos_suscripciones {
        int id_pago PK "AUTO_INCREMENT"
        int id_socio FK "NOT NULL"
        int id_plan FK "NOT NULL"
        decimal_10_2 monto "NOT NULL"
        enum metodo_pago "NOT NULL"
        varchar_80 referencia_transaccion UK "NOT NULL"
        datetime fecha_pago "NOT NULL"
        enum estado "NOT NULL"
    }

    auditoria_accesos {
        int id_auditoria PK "AUTO_INCREMENT"
        int id_usuario FK "NOT NULL"
        varchar_45 ip_origen "NOT NULL"
        varchar_255 user_agent "NOT NULL"
        varchar_50 evento "NOT NULL"
        datetime fecha_evento "NOT NULL"
        boolean exito "NOT NULL"
    }
```
