# Matriz de Trazabilidad Integral (Anexo C) · PowerTrack V1

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Fase:** 01-Análisis · **Actividad:** 03-conceptual-model  
> **Producto:** G1-P2 — Modelo de análisis y verificación  
> **Instrumento:** Anexo C de `Plantillas_G1.md` (Matriz de Trazabilidad Horizontal)  
> **Cobertura:** 100 % de Requisitos Funcionales (RF-01 a RF-12)

---

## 1. Estructura de Trazabilidad Horizontal

La presente matriz garantiza el principio de **bidireccionalidad** en el ciclo de vida del análisis conceptual: permite rastrear desde un requisito funcional del negocio hasta su representación en el comportamiento (casos de uso, actividades y plantillas), su estructura conceptual (clases de dominio), su persistencia de datos (entidades del MER) y su manifestación en la experiencia de usuario (pantallas de interfaz).

---

## 2. Matriz de Trazabilidad Completa (RF-01 a RF-12)

| ID RF | Descripción del Requisito | Caso de Uso | Diagrama Actividades / Plantilla | Clases Modelo Dominio | Entidades del MER | Pantalla de Interfaz (Mockup) |
|:---:|---|:---:|:---:|:---:|:---:|:---:|
| **RF-01** | Registro de nuevos socios con datos de contacto y validación de correo único. | **CU-01** | Actividad CU-01 (`01-diagramas-actividades.md`) / Plantilla CU-01 | `Usuario`, `Socio` | `USUARIOS`, `SOCIOS` | Pantalla 1: Registro e Inicio de Sesión (`registro.php`) |
| **RF-02** | Autenticación perimetral basada en roles (`socio`, `entrenador`, `admin`) y Bcrypt. | **CU-02** | Flujo perimetral / Plantilla CU-01 (Precondición de acceso) | `Usuario` | `USUARIOS` | Pantalla 1: Registro e Inicio de Sesión (`login.php`) |
| **RF-03** | Consulta de vigencia contractual y cálculo de semáforo (verde, amarillo, rojo). | **CU-03** | Flujo base de consulta / Plantilla CU-04 (`02-plantillas-casos-uso.md`) | `Socio`, `VigenciaMembresia` | `SOCIOS`, `PLANES` | Pantalla 2: Portal del Socio y Semáforo (`perfil.php`) |
| **RF-04** | Suscripción, renovación y actualización de planes de membresía. | **CU-04** | Actividad CU-04 (`01-diagramas-actividades.md`) / Plantilla CU-04 | `Socio`, `PlanMembresia`, `VigenciaMembresia` | `SOCIOS`, `PLANES` | Pantalla 2: Portal del Socio y Semáforo (`actualizar_plan.php`) |
| **RF-05** | Asignación de entrenador personal para socios con planes `Pro` y `Elite`. | **CU-05** | Rama condicional en Actividad CU-04 / Plantilla CU-04 | `Socio`, `Entrenador`, `AsignacionEntrenador` | `SOCIOS`, `ENTRENADORES`, `ASIGNACIONES_ENTRENADOR` | Pantalla 2: Portal del Socio y Semáforo (`actualizar_plan.php`) |
| **RF-06** | Revocación y desasignación inmediata de coach al cambiar a plan `Basic` (RN-02). | **CU-04** | Rama `[Basic]` en Actividad CU-04 / Plantilla CU-04 (Paso 6a) | `Socio`, `AsignacionEntrenador` | `SOCIOS`, `ASIGNACIONES_ENTRENADOR` | Pantalla 2: Portal del Socio y Semáforo (`actualizar_plan.php`) |
| **RF-07** | Portal del instructor para supervisión de socios asignados y expediente. | **CU-06** | Flujo de consulta / Plantilla CU-06 (`02-plantillas-casos-uso.md`) | `Entrenador`, `Socio`, `AsignacionEntrenador` | `ENTRENADORES`, `SOCIOS`, `ASIGNACIONES_ENTRENADOR` | Vista Entrenador (`entrenador.php`) |
| **RF-08** | Mantenimiento, actualización de tarifas y beneficios del catálogo de planes. | **CU-08** | Flujo administrativo / Plantilla administrativa | `PlanMembresia`, `Administrador` | `PLANES`, `USUARIOS` | Pantalla 3: Dashboard de Control Administrativo (`admin.php`) |
| **RF-09** | Supervisión centralizada, auditoría y control de estados de membresías. | **CU-09** | Flujo consolidado de auditoría | `Administrador`, `Socio`, `VigenciaMembresia` | `USUARIOS`, `SOCIOS`, `PLANES` | Pantalla 3: Dashboard de Control Administrativo (`admin.php`) |
| **RF-10** | Publicación y administración de testimonios de transformación física. | **CU-10** | Flujo de hitos y progresos | `Socio`, `HistoriaTransformacion` | `SOCIOS`, `HISTORIAS_EXITO` | Módulo de Testimonios (`historias.php`) |
| **RF-11** | Cierre seguro de sesión y destrucción de cookies de autenticación. | **CU-07** | Flujo perimetral de salida | `Usuario` | `USUARIOS` | Botón Salir en Pantallas 1, 2 y 3 (`logout.php`) |
| **RF-12** | Validación de tokens de seguridad CSRF en formularios de mutación de datos. | Transversal | Flujo de seguridad perimetral en todas las actividades | `Usuario` | `USUARIOS` | Tokens ocultos en Pantallas 1, 2 y 3 |

---

## 3. Indicadores de Cumplimiento de Cobertura

- **Total de Requisitos Funcionales Formalizados:** 12.
- **Requisitos Funcionales Trazados a Casos de Uso:** 12 / 12 (**100 %**).
- **Requisitos Funcionales Trazados a Modelo de Dominio:** 12 / 12 (**100 %**).
- **Requisitos Funcionales Trazados a Entidades del MER:** 12 / 12 (**100 %**).
- **Requisitos Críticos Trazados a Pantallas de Interfaz:** 12 / 12 (**100 %**).
- **Veredicto de Calidad:** Cumple con creces el umbral mínimo del 90 % exigido por la Rúbrica G1 (Sección 5.1, criterio i).
