# Matriz de Trazabilidad entre Análisis y Diseño (A7) · PowerTrack V1

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Fase:** 02-Planeación · **Actividad:** 06-architecture  
> **Producto:** G2-P1 — Artefactos de diseño de la solución  
> **Caso de Estudio:** POWERTRACK V1 (SIGGS / IronForge Gym)  
> **Criterio de Evaluación:** Criterio 7 de `Rubricas_G2.md` (RAP 593103)  
> **Cobertura:** 100 % de Requisitos Funcionales (RF-01 a RF-12) y No Funcionales (RNF-01 a RNF-06)

---

## 1. Principio de Trazabilidad Bidireccional

La presente matriz formaliza el puente de ingeniería entre la fase de **Análisis Conceptual (Guía 1)** y la fase de **Diseño Arquitectónico y de Software (Guía 2)**. 

Se valida en dos sentidos:
1. **Hacia adelante (Forward Traceability):** Todo requisito del SRS se proyecta a clases orientadas a objetos, tablas relacionales, componentes de software y decisiones de diseño.
2. **Hacia atrás (Backward Traceability):** Ninguna clase, tabla o componente existe en el diseño sin responder directamente a un requisito formal del negocio (cero código huérfano).

---

## 2. Matriz Completa de Trazabilidad Análisis $\rightarrow$ Diseño

| ID Requisito | Descripción del Requisito | Clase(s) de Diseño (A2) | Tabla(s) de Base de Datos (G2-P2) | Componente(s) (A5) | Decisión de Diseño / Patrón (A3, A4, A6) |
|:---:|---|---|---|---|---|
| **RF-01** | Registro de nuevos socios con datos de contacto y email único. | `Usuario`, `Socio` | `usuarios`, `socios` | `AuthComponent`, `SocioComponent` | Validación perimetral, índice `UNIQUE(email)`. |
| **RF-02** | Autenticación perimetral basada en roles y Bcrypt. | `Usuario`, `AuthGuard` | `usuarios` | `AuthComponent` | Algoritmo Bcrypt (costo 10), tokens de sesión. |
| **RF-03** | Consulta de vigencia y semáforo (verde, amarillo, rojo). | `Socio`, `VigenciaMembresia`, `IEstrategiaCalculoVigencia` | `socios`, `planes` | `SocioComponent` | **Patrón Strategy**, composición `Socio *-- VigenciaMembresia`. |
| **RF-04** | Suscripción, renovación y cambio de plan. | `Socio`, `PlanMembresia` | `socios`, `planes` | `SocioComponent`, `AdminComponent` | Transacción ACID InnoDB, delegación de vigencia. |
| **RF-05** | Publicación de testimonios e historias de transformación física. | `Socio`, `HistoriaTransformacion` | `historias_exito` | `SocioComponent` | Entidad débil con restricción `ON DELETE CASCADE`. |
| **RF-06** | Asignación de coach para planes `Pro` y `Elite`. | `Socio`, `Entrenador`, `AsignacionEntrenador` | `socios`, `entrenadores`, `asignaciones_entrenador` | `CoachComponent`, `SocioComponent` | Agregación con fecha y estado de asignación. |
| **RF-07** | Desasignación inmediata de coach por downgrade a plan `Basic` (RN-02). | `Socio`, `AsignacionEntrenador` | `socios`, `asignaciones_entrenador` | `CoachComponent` | Método `finalizarPorDowngrade()`, auditoría en BD. |
| **RF-08** | Portal del instructor para supervisión de pupilos asignados. | `Entrenador`, `Socio` | `entrenadores`, `asignaciones_entrenador`, `socios` | `CoachComponent` | Política de autorización perimetral `EntrenadorAuthPolicy`. |
| **RF-09** | Dashboard y auditoría de membresías por administradores. | `Administrador` | `usuarios`, `socios`, `planes` | `AdminComponent` | Consultas optimizadas con índices B-Tree (<200 ms). |
| **RF-10** | Gestión y mantenimiento del catálogo de socios por administración. | `Administrador`, `Socio`, `PlanMembresia` | `usuarios`, `socios`, `planes` | `AdminComponent` | Restricción referencial `ON DELETE RESTRICT` y actualización atómica. |
| **RF-11** | Cierre seguro de sesión y destrucción de sesión. | `Usuario`, `SessionManager` | `usuarios` | `AuthComponent` | Destrucción de cookie PHPSESSID e invalidación perimetral. |
| **RF-12** | Navegación dinámica y protección contra falsificación CSRF. | `CsrfManager`, `Socio` | N/A (Token en memoria de sesión) | `AuthComponent` | Token criptográfico validado en cada mutación POST y consulta asíncrona. |
| **RNF-01** | Seguridad Criptográfica de Contraseñas. | `Usuario`, `AuthGuard` | `usuarios` (`password_hash`) | `AuthComponent` | Hash unidireccional Bcrypt con sal criptográfica única. |
| **RNF-02** | Rendimiento en Consultas (< 200 ms). | `DatabaseConnection`, `SocioRepository` | Todas las tablas (índices B-Tree) | `PersistenceComponent` | **Patrón Singleton** en conexión TCP, opcache PHP. |
| **RNF-03** | Integridad Transaccional ACID. | `SocioRepository` | Todas las tablas (Motor InnoDB) | `PersistenceComponent` | Transacciones explícitas (`COMMIT`/`ROLLBACK`), llaves FK. |
| **RNF-04** | Disponibilidad Operacional (99.5 %). | `AdminController` | Servidor MariaDB | `AdminComponent`, `PersistenceComponent` | Tarea programada de respaldo diario `mysqldump`. |
| **RNF-05** | Modularidad y Mantenibilidad. | Todas las clases (12) | Todas las tablas | Todos los componentes (5) | **Monolito Modular en 5 capas** con PSR-4 y Repository. |
| **RNF-06** | Seguridad de Red y Cifrado en Tránsito. | `AuthGuard` | Servidor MariaDB (localhost) | `AuthComponent`, Infraestructura | Cifrado HTTPS (TLS 1.3, port 443), aislamiento port 3306. |

---

## 3. Verificación de Trazabilidad Inversa (Zero Orphan Classes)

Se verificó individualmente cada una de las 12 clases del diagrama de clases (`02-diagrama-clases-diseno.md`):
- `Usuario` $\rightarrow$ Responde a RF-01, RF-02, RF-11, RNF-01.
- `Socio` $\rightarrow$ Responde a RF-01, RF-03, RF-04, RF-05, RF-06, RF-07.
- `Entrenador` $\rightarrow$ Responde a RF-06, RF-07, RF-08.
- `Administrador` $\rightarrow$ Responde a RF-09, RF-10.
- `PlanMembresia` $\rightarrow$ Responde a RF-04, RF-10, RN-01.
- `VigenciaMembresia` $\rightarrow$ Responde a RF-03, RN-03.
- `AsignacionEntrenador` $\rightarrow$ Responde a RF-06, RF-07, RN-02.
- `HistoriaTransformacion` $\rightarrow$ Responde a RF-05.
- `IEstrategiaCalculoVigencia` $\rightarrow$ Responde a RF-03, RNF-05 (Strategy Pattern).
- `EstrategiaVigenciaEstandar` $\rightarrow$ Responde a RF-03, RN-01.
- `EstrategiaVigenciaPremium` $\rightarrow$ Responde a RF-03, RN-01.
- `DatabaseConnection` $\rightarrow$ Responde a RNF-02, RNF-03 (Singleton Pattern).
- `SocioRepository` $\rightarrow$ Responde a RNF-02, RNF-03, RNF-05 (Repository Pattern).
- `SocioRepository` $\rightarrow$ Responde a RNF-02, RNF-03, RNF-05 (Repository Pattern).

**Conclusión:** Cobertura del 100 %. Cero clases huérfanas en el diseño.
