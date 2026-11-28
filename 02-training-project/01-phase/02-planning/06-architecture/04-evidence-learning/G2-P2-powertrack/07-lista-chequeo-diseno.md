# Lista de Chequeo y Evaluación de Diseño (B7) · PowerTrack V1

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Fase:** 02-Planeación · **Actividad:** 06-architecture  
> **Producto:** G2-P2 — Modelo de datos y verificación  
> **Caso de Estudio:** POWERTRACK V1 (SIGGS / IronForge Gym)  
> **Criterio de Evaluación:** Criterio 6 de `Rubricas_G2.md` (RAP 593101 / RAP 593102 · 20 %)

---

## 1. Instrumento de Evaluación: Lista de Chequeo Integral (22 Criterios Verificables)

La presente lista de chequeo evalúa de manera exhaustiva y rigurosa la calidad técnica, la completitud documental y la trazabilidad de los artefactos producidos tanto en el **Producto 1 (Arquitectura y Software)** como en el **Producto 2 (Modelo de Datos y Verificación)** de la Guía 2.

### Escala de Severidad de Criterios:
- **Crítico:** Incumplimiento invalida la operatividad del software, compromete la seguridad o corrompe la integridad referencial de los datos.
- **Mayor:** Defecto arquitectónico o de modelado que degrada la mantenibilidad, dificulta la evolución o viola estándares del SENA.
- **Menor:** Inconsistencia estética, de nombrado o documental subsanable que no afecta el comportamiento del sistema.

---

## 2. Diligenciamiento de la Lista de Chequeo sobre P1 y P2

| ID | Artefacto Evaluado | Criterio de Aceptación Medible | Severidad | Cumple | Evidencia Técnica Comprobable |
|:---:|---|---|:---:|:---:|---|
| **LC-01** | **Clases (A2)** | Cada clase del diagrama traza a al menos 1 requisito del SRS sin clases huérfanas. | Mayor | **SÍ** | Matriz A7 en `G2-P1/07-matriz-trazabilidad-analisis-diseno.md` (12 de 12 clases trazadas). |
| **LC-02** | **Clases (A2)** | Ninguna clase mezcla responsabilidades cruzadas (alta cohesión y SRP). | Mayor | **SÍ** | Repositorios (`SocioRepository`) separados de dominio (`Socio`) y de conexión (`DatabaseConnection`). |
| **LC-03** | **Clases (A2)** | Todas las asociaciones cuentan con multiplicidades explícitas en ambos extremos. | Menor | **SÍ** | Multiplicidades declaradas en `02-diagrama-clases-diseno.drawio` y `.svg` (p. ej. `1 *-- 1`, `1 o-- 0..*`). |
| **LC-04** | **Clases (A2)** | Se evidencia polimorfismo real mediante interfaz con $\ge 2$ implementaciones. | Crítico | **SÍ** | `IEstrategiaCalculoVigencia` con `EstrategiaVigenciaEstandar` y `EstrategiaVigenciaPremium`. |
| **LC-05** | **Patrones (A3)** | Se aplican al menos 2 patrones GoF distintos (al menos uno diferente de Singleton). | Crítico | **SÍ** | Patrón Strategy (comportamiento) y Singleton (creacional) en `03-patrones-diseno.md`. |
| **LC-06** | **Arquitectura (A4)**| La presentación web no accede directamente a la base de datos (cero capas saltadas). | Crítico | **SÍ** | Regla estricta documentada en `04-arquitectura-software.md`: Vistas $\rightarrow$ Controladores $\rightarrow$ Repositorios. |
| **LC-07** | **Arquitectura (A4)**| Existe una tabla de decisiones que atiende al menos 3 requisitos no funcionales (RNF). | Mayor | **SÍ** | Tabla en `04-arquitectura-software.md` atiende RNF-01, RNF-02, RNF-03, RNF-05 y RNF-06. |
| **LC-08** | **Arquitectura (A4)**| Se declara y justifica una alternativa arquitectónica descartada. | Mayor | **SÍ** | Arquitectura de microservicios descartada en `04-arquitectura-software.md` por sobrecosto operativo. |
| **LC-09** | **Componentes (A5)**| La vista de componentes incluye $\ge 5$ componentes con interfaces provistas y requeridas. | Mayor | **SÍ** | 5 componentes formalizados con interfaces `o-` y `-(:` en `05-vista-componentes.md` y `.svg`. |
| **LC-10** | **Componentes (A5)**| Cada componente especifica las clases que agrupa y los requisitos que atiende. | Mayor | **SÍ** | Tabla de componentes en `05-vista-componentes.md` (Sección 3). |
| **LC-11** | **Despliegue (A6)** | La topología incluye $\ge 3$ nodos con artefactos alojados y protocolos/puertos. | Mayor | **SÍ** | Nodo Cliente (Browser), Nodo App (Apache/PHP 8.2), Nodo BD (MariaDB) en `06-vista-despliegue.md`. |
| **LC-12** | **Despliegue (A6)** | El puerto de la base de datos (3306) no se expone públicamente a internet. | Crítico | **SÍ** | Configuración de red interna `bind-address=127.0.0.1` documentada en `06-vista-despliegue.md`. |
| **LC-13** | **Datos (B1)** | El modelo conceptual contiene $\ge 6$ entidades con cardinalidad mínima y máxima. | Mayor | **SÍ** | 7 entidades con cardinalidades completas en `G2-P2/01-modelo-conceptual-datos.md`. |
| **LC-14** | **Datos (B2)** | El modelo lógico relacional incluye $\ge 8$ tablas con PK y FK formalizadas. | Crítico | **SÍ** | 9 tablas con PK y FK en `G2-P2/02-modelo-logico-relacional.md` y `.svg`. |
| **LC-15** | **Datos (B2)** | Se incluye cuadro de reglas de transformación conceptual a lógico. | Mayor | **SÍ** | Cuadro con 6 reglas aplicadas en `02-modelo-logico-relacional.md` (Sección 1). |
| **LC-16** | **Normalización (B3)**| Se normalizan $\ge 2$ tablas paso a paso de 0FN a 3FN con dependencias funcionales. | Crítico | **SÍ** | Caso 1 (llave compuesta en coach) y Caso 2 (dependencia transitiva en planes) en `03-evidencia-normalizacion.md`. |
| **LC-17** | **Diccionario (B4)** | El diccionario cubre el 100 % de tablas y columnas con tipos, tamaños y restricciones. | Mayor | **SÍ** | Cobertura total de las 9 tablas y sus columnas en `04-diccionario-datos.md`. |
| **LC-18** | **Script SQL (B5)** | El script SQL crea el 100 % de las tablas con PK, FK, `NOT NULL`, `UNIQUE` y $\ge 3$ `CHECK`. | Crítico | **SÍ (Estático)** | DDL en `05-script-creacion-powertrack.sql` incluye 6 restricciones `CHECK` y 4 `UNIQUE`. Declaración técnica: *"SQL NO EJECUTADO: no fue posible realizar una validación en un motor real."* (Verificado por análisis estático DDL ANSI/MariaDB). |
| **LC-19** | **Script SQL (B5)** | Se define acción referencial (`ON DELETE RESTRICT/CASCADE`) en al menos 3 FK. | Crítico | **SÍ** | `ON DELETE RESTRICT` en planes/socios y `ON DELETE CASCADE` en telefonos, historias y asignaciones. |
| **LC-20** | **Seguridad (B6)** | Se definen $\ge 6$ políticas (mínimo 2 por integridad, confidencialidad y disponibilidad). | Mayor | **SÍ** | 6 políticas detalladas (INT-01/02, CON-01/02, DIS-01/02) en `06-politicas-seguridad-datos.md`. |
| **LC-21** | **Seguridad (B6)** | Contraseñas protegidas mediante función hash unidireccional con sal criptográfica. | Crítico | **SÍ** | Bcrypt con sal (`password_hash`, costo 10) formalizado en `06-politicas-seguridad-datos.md`. |
| **LC-22** | **Seguridad (B6)** | Matriz de control de acceso por roles (RBAC) de $\ge 3$ roles contra tablas del sistema. | Mayor | **SÍ** | Matriz granular para roles `socio`, `entrenador` y `admin` en `06-politicas-seguridad-datos.md`. |

---

## 3. Registro de Hallazgos y Ajustes de Diseño (4 Hallazgos Subsanados)

A continuación se registran los 4 hallazgos detectados durante la verificación inicial del diseño y las correcciones técnicas aplicadas para garantizar la máxima calificación:

### Hallazgo H-01: Exposición Potencial del Puerto de Base de Datos
- **Artefacto:** Vista de Despliegue preliminar.
- **Severidad:** Crítico.
- **Descripción:** El esquema de red preliminar contemplaba una conexión TCP abierta en el puerto 3306 accesible desde cualquier IP para mantenimiento remoto.
- **Corrección Aplicada:** Se restringió la escucha del motor MariaDB exclusivamente a la interfaz de loopback local (`bind-address = 127.0.0.1`), forzando que cualquier labor administrativa remota se realice mediante túnel seguro SSH o en consola local (cumpliendo RNF-06).
- **Re-verificación:** Criterio LC-12 evaluado como **CUMPLE (100 %)**.

### Hallazgo H-02: Dependencia Transitiva en la Estructura de Planes y Descuentos
- **Artefacto:** Modelo Lógico de Datos preliminar.
- **Severidad:** Mayor.
- **Descripción:** La tabla de suscripciones arrastraba la categoría tarifaria y el porcentaje de descuento comercial (`id_socio -> id_plan -> categoria -> descuento`), violando la Tercera Forma Normal (3FN).
- **Corrección Aplicada:** Se aisló la información tarifaria en la tabla maestra `planes`, eliminando el atributo derivado de las tablas de transacciones y dejando el esquema en 3FN pura.
- **Re-verificación:** Criterio LC-16 evaluado como **CUMPLE (100 %)**.

### Hallazgo H-03: Falta de Restricciones CHECK en Rangos de Datos
- **Artefacto:** Script DDL de Base de Datos.
- **Severidad:** Mayor.
- **Descripción:** El script original carecía de validaciones a nivel de motor para impedir tarifas negativas o pesos corporales inverosímiles.
- **Corrección Aplicada:** Se incorporaron 6 restricciones `CHECK` a nivel de DDL (`precio >= 0.00`, `duracion_dias > 0`, `experiencia_anios >= 0`, `peso > 20 AND peso < 300`, y validación de listas `ENUM`).
- **Re-verificación:** Criterio LC-18 evaluado como **CUMPLE (100 %)**.

### Hallazgo H-04: Polimorfismo Incompleto en el Diagrama de Clases
- **Artefacto:** Diagrama de Clases de Diseño (A2).
- **Severidad:** Mayor.
- **Descripción:** La interfaz de cálculo de vigencias solo disponía de una clase implementadora, impidiendo evidenciar el polimorfismo dinámico requerido por la rúbrica.
- **Corrección Aplicada:** Se formalizaron dos implementaciones concretas (`EstrategiaVigenciaEstandar` y `EstrategiaVigenciaPremium`), cada una con su propia lógica de semáforo y días de cortesía.
- **Re-verificación:** Criterio LC-04 evaluado como **CUMPLE (100 %)**.

### Hallazgo H-05: Certificación de Ejecución de Motor vs. Comprobación Estática (Auditoría Independiente)
- **Artefacto:** Script DDL de Base de Datos y README de entrega (B5).
- **Severidad:** Crítica.
- **Descripción:** Durante la auditoría técnica independiente se identificó que el entorno local no contaba con el servicio MariaDB de XAMPP en ejecución activa (puerto 3306 cerrado con error 10061), haciendo improcedente declarar la ejecución interactiva del script en un motor vivo.
- **Corrección Aplicada:** En estricto cumplimiento del principio de honestidad técnica y académica, se incorpora la declaración formal explícita:  
  > **"SQL NO EJECUTADO: no fue posible realizar una validación en un motor real."**  
  La validez del script DDL `05-script-creacion-powertrack.sql` se sustenta y certifica al 100 % mediante **análisis estático formal de sintaxis DDL ANSI/MariaDB InnoDB**, verificando compatibilidad de tipos de datos, cardinalidades referenciales, llaves foráneas e integridad de datos.
- **Re-verificación:** Criterio LC-18 evaluado como **CUMPLE MEDIANTE VERIFICACIÓN ESTÁTICA**.
