# A1 · Formato Propio de Ficha Técnica — PowerTrack V1

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Guía 3 · Producto 1 (G3-P1):** Especificaciones técnicas (`RAP 593060`)  
> **Autor:** `@SimonAndresVegaSerrato` · **Variante asignada:** B  
> **Estándar base de diseño:** Adaptación propia basada en **ISO/IEC 25010:2011** (atributos de calidad de producto software) e **IEEE 830 / ISO/IEC/IEEE 29148** (requisitos verificables y medibles), evitando marcas comerciales como requisito salvo compatibilidad técnica justificada.

---

## 1. Estructura Oficial del Formato (14 Campos Obligatorios)

Todas las fichas técnicas del artefacto **A2** (`02-fichas-tecnicas-diligenciadas.md`) utilizan exactamente esta plantilla de **14 campos**:

| N.º | Campo | Tipo / Contenido Exigido | Regla de Diligenciamiento |
|:---:|---|---|---|
| **1** | **Código de Ficha** | Identificador único (`FT-SW-XX` o `FT-HW-XX`) | Permite trazabilidad directa hacia el comparativo (`B1`) y el presupuesto (`B2`). |
| **2** | **Nombre Genérico del Bien o Servicio** | Denominación funcional sin marca comercial | Describe qué es el elemento sin exigir fabricante específico. |
| **3** | **Categoría / Tipo** | Software propio, Servicio Cloud, Hardware o Infraestructura | Clasifica el componente dentro de la arquitectura del proyecto. |
| **4** | **Versión y Fecha de Vigencia** | Versión documental y fecha (`AAAA-MM-DD`) | Controla actualizaciones tras negociaciones o cambios de alcance. |
| **5** | **Descripción Funcional y Alcance de Uso** | Propósito operativo dentro de PowerTrack V1 | Indica qué problema resuelve y en qué nodo del sistema opera. |
| **6** | **Requisito(s) y Variante Atendidos** | IDs de RF/RNF y parámetros de Variante B | Vincula la ficha con `120 usuarios`, `30 concurrentes`, `2 sedes` y `99,5 %`. |
| **7** | **Tabla de Características Técnicas Medibles** | Mínimo 6 características con **Parámetro \| Valor \| Unidad \| Método de Verificación** | Prohibidos adjetivos subjetivos (*«rápido»*, *«potente»*); todo atributo debe poder medirse objetivamente. |
| **8** | **Cantidad Requerida** | Valor numérico derivado de la variante | Justifica cuántas licencias, nodos o unidades físicas se requieren. |
| **9** | **Unidad de Medida** | Unidad estándar (`instancia`, `licencia`, `unidad`, `equipo`, `usuario`) | Define la unidad de contratación o adquisición comparable entre proveedores. |
| **10** | **Normas y Estándares Aplicables** | Leyes, decretos o estándares técnicos que debe cumplir | Remite al Referente Técnico (`A3`) aplicable a ese componente. |
| **11** | **Condiciones de Garantía y Soporte** | Plazo mínimo de garantía, cobertura y tiempos de atención | Define respaldo mínimo exigible al proveedor o al equipo de desarrollo. |
| **12** | **Compatibilidad e Interoperabilidad** | Protocolos, puertos, formatos y estándares de integración | Especifica requisitos de interfaz (ej. TLS 1.3, SQL InnoDB, USB HID, Gigabit Ethernet). |
| **13** | **Restricciones y Exclusiones** | Qué NO incluye o limitaciones obligatorias | Previene ambigüedades contractuales y marcas atadas sin justificación. |
| **14** | **Observaciones y Criterio de Aceptación** | Condición verificable para dar por recibido el bien o servicio | Indica cómo se firma el recibido a satisfacción en recepción/implantación. |

---

## 2. Plantilla Vacía Lista para Diligenciar

```markdown
## Ficha Técnica: [1. Código] — [2. Nombre Genérico]

| Campo | Especificación |
|---|---|
| **1. Código de Ficha** | FT-XX-00 |
| **2. Nombre Genérico** | [Sin marca comercial] |
| **3. Categoría / Tipo** | [Software / Servicio / Hardware / Infraestructura] |
| **4. Versión y Fecha** | v1.0 · [AAAA-MM-DD] |
| **5. Descripción Funcional** | [Uso dentro de la solución] |
| **6. Requisitos y Variante** | [RF/RNF y parámetros de variante] |
| **8. Cantidad Requerida** | [Número] |
| **9. Unidad de Medida** | [Unidad] |
| **10. Normas y Estándares** | [Leyes / ISO / WCAG] |
| **11. Garantía y Soporte** | [Plazo y cobertura] |
| **12. Compatibilidad** | [Estándares e interfaces abiertas] |
| **13. Restricciones / Exclusiones** | [Límites explícitos] |
| **14. Observaciones y Aceptación** | [Prueba de recepción] |

### 7. Características Técnicas Medibles (Mínimo 6)
| # | Característica | Valor Exigido | Unidad | Método de Verificación |
|---|---|---|---|---|
| 1 | | | | |
| 2 | | | | |
| 3 | | | | |
| 4 | | | | |
| 5 | | | | |
| 6 | | | | |
```
