# Ficha de Interpretación del Análisis y Plataforma Tecnológica (A1) · PowerTrack V1

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Fase:** 02-Planeación · **Actividad:** 06-architecture  
> **Producto:** G2-P1 — Artefactos de diseño de la solución  
> **Caso de Estudio:** POWERTRACK V1 (SIGGS / IronForge Gym)  
> **Criterio de Evaluación:** Criterio 1 de `Rubricas_G2.md` (RAP 593103)

---

## 1. Identificación de Requisitos del Sistema

La presente ficha interpreta los resultados del informe de análisis conceptual (Guía 1) y define los cimientos técnicos sobre los cuales se estructura el diseño detallado de **PowerTrack V1**.

### 1.1 Requisitos Funcionales Seleccionados (12 Requisitos Formalizados)

| ID | Requisito Funcional | Categoría / Módulo | Descripción Técnica de Alcance en V1 |
|:---:|---|:---:|---|
| **RF-01** | Registro de nuevos socios | Módulo Socios | Captura nombre, email, teléfono, dirección y contraseña con validación de email único y asignación automática del rol `socio`. |
| **RF-02** | Autenticación perimetral y control de acceso | Módulo Seguridad / Auth | Verificación de credenciales con hash Bcrypt, control de sesiones perimetrales (`AuthGuard`) y discriminación de roles (`socio`, `entrenador`, `admin`). |
| **RF-03** | Consulta de vigencia y semáforo de membresía | Módulo Membresías | Cálculo dinámico de días restantes: Verde (`días > 5`), Amarillo (`0 <= días <= 5`), Rojo (`días < 0`). |
| **RF-04** | Suscripción y actualización de planes | Módulo Membresías | Selección de planes del catálogo oficial (`Basic`, `Pro`, `Elite`, `15 Días`, `Day Pass`) y extensión de fechas de vencimiento. |
| **RF-05** | Asignación de entrenador personal | Módulo Entrenadores | Asignación de 1 tutor físico disponible exclusivamente para socios suscritos a planes `Pro` y `Elite`. |
| **RF-06** | Desasignación automática por downgrade (RN-02) | Módulo Entrenadores | Revocación inmediata y automática del vínculo de coach cuando un socio migra a un plan sin cobertura (`Basic` o `15 Días`). |
| **RF-07** | Portal de supervisión para entrenadores | Módulo Entrenadores | Visualización del listado de socios asignados activamente, contacto y seguimiento de metas. |
| **RF-08** | Mantenimiento del catálogo de planes | Módulo Administración | Administración de tarifas, duración en días y beneficios de las membresías por el rol administrador. |
| **RF-09** | Tablero de control y auditoría administrativa | Módulo Administración | Vista consolidada de métricas: total de socios, activos, por vencer, entrenadores y registro histórico de cambios. |
| **RF-10** | Publicación de historias de éxito | Módulo Testimonios | Registro de logros físicos, variaciones de peso (inicial y final), fotos testimoniales y visibilidad pública en landing. |
| **RF-11** | Gobernanza perimetral de sesiones | Módulo Seguridad | Cierre explícito de sesión, invalidación en base de datos/memoria y destrucción segura de cookies PHPSESSID. |
| **RF-12** | Protección contra falsificación de peticiones (CSRF) | Módulo Seguridad | Inyección y verificación estricta de tokens criptográficos unívocos en toda transacción de mutación HTTP POST. |

### 1.2 Requisitos No Funcionales Críticos (6 Requisitos Formalizados)

| ID | Requisito No Funcional | Dimensión de Calidad | Métrica / Criterio Medible de Aceptación |
|:---:|---|:---:|---|
| **RNF-01** | **Seguridad Criptográfica** | Confidencialidad e Integridad | Las contraseñas de todos los usuarios se almacenan mediante función unidireccional Bcrypt (`PASSWORD_BCRYPT`, costo 10 mínimo) con sal criptográfica única por registro. Ninguna clave viaja o se almacena en texto plano. |
| **RNF-02** | **Rendimiento en Consultas** | Eficiencia y Tiempo de Respuesta | Las consultas de validación de vigencia, autenticación y carga de dashboards se ejecutan en un tiempo inferior a **200 milisegundos** bajo una concurrencia estimada de 50 usuarios simultáneos. |
| **RNF-03** | **Integridad Referencial y Transaccionalidad** | Confiabilidad (ACID) | El motor de base de datos asegura transaccionalidad estricta (InnoDB en MariaDB); no se permiten registros huérfanos ni inconsistencias en asignaciones mediante llaves foráneas con restricciones `ON DELETE RESTRICT / CASCADE`. |
| **RNF-04** | **Disponibilidad y Concurrencia** | Disponibilidad Operacional | La plataforma opera con un tiempo de actividad del **99.5 %** durante la franja de servicio del gimnasio (5:00 a. m. a 10:00 p. m.), soportando bloqueos a nivel de fila (*row-level locking*) sin bloqueos globales de tabla. |
| **RNF-05** | **Modularidad y Separación de Capas** | Mantenibilidad | El código fuente se desacopla rigurosamente en un **Monolito Modular de 5 capas**: Core, Modelos/Entidades, Repositorios, Servicios/Controladores y Vistas, permitiendo sustituir la base de datos o el frontend sin alterar la lógica de negocio. |
| **RNF-06** | **Seguridad de Red y Protección Perimetral** | Seguridad en Tránsito | Todo el tráfico cliente-servidor se canaliza a través de HTTPS/TLS (puerto 443). El puerto de base de datos (TCP 3306) no se expone a redes públicas y solo acepta conexiones locales desde el nodo de aplicación. |

---

## 2. Actores y Perfiles del Sistema

1. **Socio (Cliente del Gimnasio):** Usuario que accede al portal para consultar su vigencia, visualizar el semáforo de estado, actualizar su plan y comunicarse con su entrenador asignado.
2. **Entrenador (Instructor Físico):** Profesional del acondicionamiento que supervisa el listado de socios que le han sido asignados bajo planes `Pro` y `Elite`.
3. **Administrador (Gestor Operativo):** Usuario con permisos totales de supervisión, modificación de membresías, mantenimiento del catálogo de planes y control de auditoría.

---

## 3. Restricciones del Proyecto

1. **Presupuesto e Infraestructura:** Desarrollo orientado a despliegue en servidor on-premise o VPS de bajo costo bajo pila LAMP/XAMPP (Apache, MariaDB, PHP).
2. **Entorno de Ejecución:** Servidor local XAMPP (`C:\xampp\htdocs\POWERTRACK`) con PHP 8.2+ y MariaDB 10.4+.
3. **Equipo de Trabajo:** Proyecto desarrollado y documentado de forma individual por el aprendiz Simón Andrés Vega Serrato (`SimonAndresVegaSerrato`).
4. **Ventana de Entrega Académica:** Sábado 28 de noviembre de 2026, 6:00 a. m.

---

## 4. Selección y Justificación de la Plataforma Tecnológica

### 4.1 Lenguaje Orientado a Objetos: PHP 8.2+ (Paradigma OOP Riguroso)
Se selecciona **PHP 8.2+** operando bajo Programación Orientada a Objetos tipada estricta (`declare(strict_types=1)`). Esta decisión se justifica en 4 condiciones concretas de PowerTrack V1:

1. **Ecosistema y Compatibilidad Operativa:** El gimnasio cuenta con servidores de despliegue local configurados con la suite XAMPP. PHP se ejecuta de manera nativa sin requerir complejos entornos de virtualización pesados ni microservicios adicionales que excedan la infraestructura actual.
2. **Madurez del Sistema de Tipos y OOP en PHP 8+:** PHP 8.2 ofrece tipado estricto en parámetros y retornos de métodos, enumeraciones nativas (`enum EstadoMembresia`), propiedades de solo lectura (`readonly`), interfaces abstractas y manejo de excepciones estructurado, lo que permite implementar los patrones GoF (Strategy, Factory Method, Repository) con la misma elegancia y robustez que Java o C#.
3. **Autocarga PSR-4 y Desacoplamiento Modular:** Permite estructurar el proyecto bajo el estándar internacional PSR-4 (`src/Core`, `src/Modules`, `src/Domain`, `src/Repositories`), eliminando los `include_once` dispersos del código legado y garantizando alta cohesión y bajo acoplamiento.
4. **Curva de Adopción y Mantenibilidad del Código V1:** La base existente del proyecto ya se encuentra desarrollada en PHP, lo que permite refactorizar y enriquecer la arquitectura sin desechar la inversión en tiempo y conocimiento del dominio ya construida durante el año lectivo.

### 4.2 Tipo de Base de Datos: Relacional SQL (MariaDB 10.4+ / InnoDB)
Se selecciona una **Base de Datos Relacional SQL (MariaDB)** con motor de almacenamiento **InnoDB**. La justificación se fundamenta en 4 condiciones del caso:

1. **Garantía Estricta de Transaccionalidad ACID:** Las operaciones de suscripción, asignación de entrenador y revocación por downgrade (RN-02) involucran múltiples tablas (`socios`, `planes`, `asignaciones_entrenador`). Si una falla, el motor debe aplicar un `ROLLBACK` completo para evitar estados inconsistentes.
2. **Estructura de Dominio Altamente Relacional y Fija:** Las relaciones entre usuarios, socios, entrenadores, planes y asignaciones poseen cardinalidades matemáticas precisas y reglas de integridad que se protegen eficientemente con llaves primarias (`PK`), llaves foráneas (`FK`) y restricciones de verificación (`CHECK`).
3. **Integridad Referencial con Acciones en Cascada y Restricción:** Se requiere que la base de datos impida físicamente borrar un plan si existen socios que lo están utilizando activamente (`ON DELETE RESTRICT`), y que archive o desvincule testimonios cuando un expediente es retirado (`ON DELETE CASCADE`), descargando a la lógica de aplicación de estas validaciones críticas.
4. **Rendimiento e Indexación B-Tree:** MariaDB optimiza las consultas de autenticación y cálculo de semáforo mediante índices únicos en `email` e índices compuestos en `(id_socio, fecha_fin_membresia)`, garantizando tiempos de respuesta < 200 ms (cumpliendo RNF-02).

---

## 5. Lista de Entregables de Diseño (Mapeo a Guía 2)

| Código | Entregable Oficial | Archivo en este Repositorio | Estado |
|:---:|---|---|:---:|
| **A1** | Ficha de interpretación y plataforma | `01-ficha-interpretacion-plataforma.md` | **Completado** |
| **A2** | Diagrama de clases de diseño (OOP) | `02-diagrama-clases-diseno.md`, `.drawio`, `.svg` | En desarrollo |
| **A3** | Patrones de diseño aplicados (GoF) | `03-patrones-diseno.md` | En desarrollo |
| **A4** | Arquitectura del software y decisiones RNF | `04-arquitectura-software.md` | En desarrollo |
| **A5** | Vista de componentes (Interfaces provistas/requeridas) | `05-vista-componentes.md`, `.drawio`, `.svg` | En desarrollo |
| **A6** | Vista de despliegue (Nodos y protocolos) | `06-vista-despliegue.md`, `.drawio`, `.svg` | En desarrollo |
| **A7** | Matriz de trazabilidad (Análisis $\rightarrow$ Diseño) | `07-matriz-trazabilidad-analisis-diseno.md` | En desarrollo |
| **README**| README de entrega oficial de Producto 1 | `README.md` | En desarrollo |
