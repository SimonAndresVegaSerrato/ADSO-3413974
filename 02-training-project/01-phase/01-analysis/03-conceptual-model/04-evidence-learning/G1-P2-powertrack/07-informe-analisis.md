# Informe de Análisis del Modelo Conceptual · PowerTrack V1

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Fase:** 01-Análisis · **Actividad:** 03-conceptual-model  
> **Producto:** G1-P2 — Modelo de análisis y verificación  
> **Instrumento:** Anexo E de `Plantillas_G1.md` (Informe de Análisis Formal)  
> **Autor:** Simón Andrés Vega Serrato (`SimonAndresVegaSerrato`)  
> **Fecha de Emisión:** Noviembre de 2026

---

## 1. Introducción y Alcance de la Solución

El presente informe consolida los resultados del análisis y modelado conceptual para **PowerTrack V1 — Sistema Integral de Gestión de Gimnasio (SIGGS / IronForge Gym)**. El proyecto aborda la problemática operativa del gimnasio derivada del control manual en hojas de cálculo y la ausencia de alertas automáticas para el vencimiento de membresías.

El alcance de la versión V1 se enfoca en resolver integralmente la captura de socios, la asignación de roles perimetrales, el cálculo automatizado del semáforo de vigencias (verde, amarillo, rojo), el control de planes y la tutoría con entrenadores personales, garantizando alta confiabilidad mediante una arquitectura modular en capas implementada sobre PHP 8 y MariaDB.

---

## 2. Requisitos Interpretados y Formalizados

A partir de la inspección exhaustiva del código fuente, la base de datos y la documentación técnica, se identificaron y formalizaron **12 Requisitos Funcionales (RF)** y **6 Requisitos No Funcionales (RNF)**:

### 2.1 Requisitos Funcionales Esenciales
- **RF-01 (Registro de Socios):** Captura de datos personales con validación de email único.
- **RF-02 (Autenticación Perimetral):** Acceso seguro con roles (`socio`, `entrenador`, `admin`) y Bcrypt.
- **RF-03 (Consulta de Vigencia y Semáforo):** Cálculo dinámico de días restantes y alerta cromática.
- **RF-04 (Gestión de Planes):** Suscripción, renovación y cambio de plan con reglas de negocio.
- **RF-05 (Asignación de Entrenadores):** Vinculación exclusiva para planes `Pro` y `Elite`.
- **RF-06 (Desasignación por Downgrade):** Revocación inmediata de coach al pasar a plan `Basic` (RN-02).
- **RF-07 (Portal del Entrenador):** Visualización de socios asignados y expediente físico.
- **RF-08 (Mantenimiento de Planes):** Creación y ajuste tarifario por parte de administradores.
- **RF-09 (Auditoría Administrativa):** Monitoreo consolidado de usuarios y vigencias.
- **RF-10 (Historias de Éxito):** Registro de testimonios y transformaciones físicas.
- **RF-11 (Gobernanza de Sesiones):** Cierre de sesión y destrucción segura de cookies PHPSESSID.
- **RF-12 (Control Perimetral CSRF):** Validación de tokens unívocos en transacciones mutables.

### 2.2 Requisitos No Funcionales Críticos
- **RNF-01 (Seguridad Criptográfica):** Hashing de contraseñas mediante algoritmo Bcrypt con sal.
- **RNF-02 (Rendimiento y Tiempos de Respuesta):** Procesamiento de consultas SQL en menos de 200 ms.
- **RNF-03 (Integridad Referencial y ACID):** Consistencia transaccional estricta en MariaDB.
- **RNF-04 (Disponibilidad y Concurrencia):** Capacidad para operar de forma concurrente sin bloqueos de tabla.
- **RNF-05 (Compatibilidad de Interfaz):** Renderizado responsivo para dispositivos móviles y escritorio.
- **RNF-06 (Modularidad del Software):** Separación en capas (Core, Modelos, Repositorios, Servicios, Vistas).

---

## 3. Enlaces a los Artefactos del Modelo Conceptual

Los artefactos técnicos que componen este paquete analítico se encuentran organizados y disponibles en el repositorio oficial:

1. **Diagramas de Actividades (UML 2.5):** [`01-diagramas-actividades.md`](01-diagramas-actividades.md) (incluye especificación detallada de bifurcación concurrente en CU-01 y guardas exhaustivas en CU-04).
2. **Plantillas Extendidas de Casos de Uso:** [`02-plantillas-casos-uso.md`](02-plantillas-casos-uso.md) (flujos principales $\ge 6$ pasos, flujos alternos y excepciones para CU-01, CU-04 y CU-06).
3. **Modelo de Dominio Conceptual:** [`03-modelo-dominio.md`](03-modelo-dominio.md), fuente nativa [`03-modelo-dominio.drawio`](03-modelo-dominio.drawio) y vector [`03-modelo-dominio.svg`](03-modelo-dominio.svg) (8 clases, generalización y clase de asociación).
4. **Modelo Entidad-Relación (MER):** [`04-modelo-entidad-relacion.md`](04-modelo-entidad-relacion.md), fuente nativa [`04-modelo-entidad-relacion.drawio`](04-modelo-entidad-relacion.drawio) e imagen [`04-modelo-entidad-relacion.svg`](04-modelo-entidad-relacion.svg) (6 entidades, Pata de Gallo, entidad asociativa y entidad débil).
5. **Prototipos Iniciales y Mockups:** [`05-prototipo-mockup.md`](05-prototipo-mockup.md) (Wireframes de Registro/Login, Portal de Socio con Semáforo y Dashboard Admin).
6. **Matriz de Trazabilidad Integral (Anexo C):** [`08-matriz-trazabilidad-anexo-c.md`](08-matriz-trazabilidad-anexo-c.md).

---

## 4. Resultados de la Verificación y Aseguramiento de Calidad

Mediante la aplicación sistemática de la **Lista de Chequeo (Anexo B)** documentada en [`06-lista-chequeo-y-ajustes.md`](06-lista-chequeo-y-ajustes.md), se obtuvieron los siguientes resultados:

- **Total de Criterios Evaluados:** 15 criterios técnicos medibles.
- **Criterios Aprobados Inicialmente:** 10 / 15 (66.6 %).
- **Criterios Ajustados y Subsanados:** 5 / 15 (33.3 %).
- **Resultado de la Segunda Verificación:** **15 / 15 Criterios Aprobados (100 % de Cumplimiento)**.
- **Cobertura de Requisitos Funcionales:** 100 % (12 de 12 requisitos cubiertos en todos los niveles de modelado).

### Síntesis de Ajustes Principales (Anexo D)
1. **Semántica de Casos de Uso:** Se erradicaron operaciones CRUD elementales de BD, agrupándolas bajo metas reales del negocio.
2. **Corrección de Notación UML:** Se reorientó la flecha `<<include>>` hacia el caso incluido y se declararon puntos de extensión para `<<extend>>`.
3. **Completitud Lógica en Actividades:** Se modelaron todas las salidas posibles en decisiones condicionales (cobertura total de guardas).
4. **Purificación del Modelo de Dominio:** Se removieron métodos y atributos de bajo nivel de software, enfocando las clases exclusivamente en conceptos del negocio.
5. **Robustez Relacional en el MER:** Se implementó la entidad asociativa `ASIGNACIONES_ENTRENADOR` y se formalizó la entidad débil `HISTORIAS_EXITO`.

---

## 5. Conclusiones y Próximos Pasos (Transición hacia G2)

El modelo conceptual obtenido provee una base arquitectónica sólida, verificada y libre de ambigüedades. Las reglas de negocio de PowerTrack V1 se encuentran formalizadas, garantizando que el diseño técnico posterior (diagramas de clases de software, componentes, vistas de despliegue y normalización relacional en Guía 2) responda directamente a las necesidades del caso real de estudio.
