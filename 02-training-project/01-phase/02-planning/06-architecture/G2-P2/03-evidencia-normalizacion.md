# Evidencia de Normalización Paso a Paso (B3) · PowerTrack V1

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Fase:** 02-Planeación · **Actividad:** 06-architecture  
> **Producto:** G2-P2 — Modelo de datos y verificación  
> **Caso de Estudio:** POWERTRACK V1 (SIGGS / IronForge Gym)  
> **Criterio de Evaluación:** Criterio 3 de `Rubricas_G2.md` (RAP 593102 · 15 %)

---

## 1. Fundamentos Teóricos de la Normalización

La normalización es el proceso formal de descomposición de esquemas relacionales para eliminar la redundancia de datos y prevenir anomalías de inserción, actualización y borrado. 

En **PowerTrack V1**, se documenta a continuación el proceso riguroso paso a paso desde **Forma No Normalizada (0FN)** hasta **Tercera Forma Normal (3FN)** sobre dos estructuras de datos reales del gimnasio:

1. **Caso 1 (Llave Compuesta y Dependencia Parcial - 2FN):** Tabla desnormalizada de asignación de entrenadores a socios.
2. **Caso 2 (Dependencia Transitiva - 3FN):** Tabla desnormalizada de suscripciones de planes y liquidación tarifaria de socios.

---

## 2. Caso 1: Normalización con Llave Compuesta (Eliminación de Dependencias Parciales)

### 2.1 Estado Inicial en Forma No Normalizada (0FN)
En el diseño legado preliminar del sistema, las asignaciones se capturaban en una única estructura plana:

```text
asignacion_socio_coach_detalle (
    id_socio, 
    id_entrenador, 
    nombre_socio, 
    telefonos_socio, 
    email_socio, 
    nombre_coach, 
    especialidad_coach, 
    fecha_asignacion, 
    fecha_finalizacion, 
    estado_asignacion
)
```
- **Llave Primaria Candidata:** Compuesta por `(id_socio, id_entrenador)`.
- **Problema en 0FN:** La columna `telefonos_socio` contiene múltiples números de contacto separados por comas (no atómica), y existe redundancia masiva de nombres y especialidades.

---

### 2.2 Paso 1: Aplicación de Primera Forma Normal (1FN)
- **Definición de 1FN:** Todos los atributos deben ser atómicos (valores indivisibles) y no deben existir grupos repetitivos ni atributos multivaluados en una sola celda.
- **Defecto Detectado:** `telefonos_socio` almacena cadenas como `"+57 3109876543, 6012345678"`.
- **Acción Realizada:** Se extrae el atributo multivaluado hacia una tabla independiente `telefonos_contacto(id_telefono, id_usuario, numero, tipo)`.
- **Dependencias Funcionales en 1FN:**
  - `(id_socio, id_entrenador) -> fecha_asignacion, fecha_finalizacion, estado_asignacion`
  - `id_socio -> nombre_socio, email_socio`
  - `id_entrenador -> nombre_coach, especialidad_coach`
- **Resultado en 1FN:**
  ```text
  asignacion_1fn (
      id_socio [PK], 
      id_entrenador [PK], 
      nombre_socio, 
      email_socio, 
      nombre_coach, 
      especialidad_coach, 
      fecha_asignacion, 
      fecha_finalizacion, 
      estado_asignacion
  )
  telefonos_contacto (id_telefono [PK], id_usuario [FK], numero, tipo)
  ```

---

### 2.3 Paso 2: Aplicación de Segunda Forma Normal (2FN)
- **Definición de 2FN:** El esquema debe estar en 1FN y **ningún atributo no primario debe depender funcionalmente de una parte de la llave primaria compuesta** (eliminación de dependencias parciales).
- **Violación Detectada:**
  - `nombre_socio` y `email_socio` dependen únicamente de `id_socio`, no de `(id_socio, id_entrenador)`.
  - `nombre_coach` y `especialidad_coach` dependen únicamente de `id_entrenador`, no de la combinación.
  - Las dependencias funcionales parciales son:
    $$\text{DF}_1: \text{id\_socio} \rightarrow \text{nombre\_socio, email\_socio}$$
    $$\text{DF}_2: \text{id\_entrenador} \rightarrow \text{nombre\_coach, especialidad\_coach}$$
- **Acción Realizada:** Se descomponen los atributos parciales en sus respectivas entidades maestras (`socios` y `entrenadores`), dejando en la tabla intermedia únicamente los atributos que dependen de la llave completa.
- **Resultado en 2FN:**
  1. `socios (id_socio [PK], id_usuario [FK], ...)`
  2. `entrenadores (id_entrenador [PK], id_usuario [FK], especialidad, ...)`
  3. `asignaciones_entrenador (id_asignacion [PK], id_socio [FK], id_entrenador [FK], fecha_asignacion, fecha_finalizacion, estado, observaciones)`
  *(Se sustituye la PK compuesta por un subrogado `id_asignacion` para facilitar la indexación y auditoría).*

---

### 2.4 Paso 3: Aplicación de Tercera Forma Normal (3FN)
- **Definición de 3FN:** El esquema debe estar en 2FN y **no deben existir dependencias transitivas** entre atributos no clave (es decir, $X \rightarrow Y$ y $Y \rightarrow Z$, donde $Z$ depende transitivamente de $X$).
- **Evaluación en `asignaciones_entrenador`:**
  - `id_asignacion -> id_socio, id_entrenador, fecha_asignacion, fecha_finalizacion, estado`
  - Ningún atributo no clave determina a otro atributo no clave.
- **Estado Final:** La estructura se encuentra en **Tercera Forma Normal (3FN)** plena.

---

## 3. Caso 2: Normalización con Dependencia Transitiva (Eliminación en 3FN)

### 3.1 Estado Inicial en Forma No Normalizada (0FN)
Se analiza la estructura preliminar de suscripción y facturación del gimnasio:

```text
socio_suscripcion_plan (
    id_socio, 
    nombre_socio, 
    email_socio, 
    id_plan, 
    nombre_plan, 
    precio_plan, 
    duracion_dias, 
    categoria_tarifa, 
    descuento_categoria, 
    fecha_inicio, 
    fecha_fin
)
```
- **Llave Primaria:** `id_socio`.

---

### 3.2 Paso 1 y Paso 2 (1FN y 2FN)
- Todos los atributos son atómicos (cumple 1FN).
- Al no tener clave primaria compuesta, la tabla cumple trivialmente 2FN (no pueden existir dependencias parciales de una llave de un solo atributo).

---

### 3.3 Paso 3: Detección y Eliminación de Dependencia Transitiva (3FN)
- **Definición de 3FN:** Todo atributo no primario debe depender **directa y únicamente de la clave primaria**, no de otro atributo no clave.
- **Análisis de Dependencias Funcionales:**
  $$\text{DF}_1: \text{id\_socio} \rightarrow \text{id\_plan, fecha\_inicio, fecha\_fin}$$
  $$\text{DF}_2: \text{id\_plan} \rightarrow \text{nombre\_plan, precio\_plan, duracion\_dias, categoria\_tarifa}$$
  $$\text{DF}_3: \text{categoria\_tarifa} \rightarrow \text{descuento\_categoria}$$
- **Dependencia Transitiva Identificada:**
  $$\text{id\_socio} \rightarrow \text{id\_plan} \rightarrow \text{categoria\_tarifa} \rightarrow \text{descuento\_categoria}$$
  La columna `descuento_categoria` no depende del socio, sino de `categoria_tarifa`, y esta a su vez de `id_plan`.
- **Anomalías que Provocaba:**
  - *Anomalía de Inserción:* No se podía registrar una nueva categoría tarifaria sin tener un socio suscrito a ella.
  - *Anomalía de Modificación:* Si el descuento de una categoría cambiaba, había que actualizar cientos de registros de socios.
  - *Anomalía de Borrado:* Si se eliminaba al último socio de una categoría, se perdía la información del descuento.
- **Acción de Normalización:** Se descompone la relación en 3 tablas atómicas:
  1. `planes (id_plan [PK], nombre, precio, duracion_dias, incluye_coach, categoria_tarifa, activo)`
  2. `socios (id_socio [PK], id_usuario, id_plan_actual [FK], fecha_fin_membresia, estado_membresia)`
  3. `pagos_suscripciones (id_pago [PK], id_socio [FK], id_plan [FK], monto, metodo_pago, referencia_transaccion, fecha_pago, estado)`

---

## 4. Resumen Comparativo de Dependencias Funcionales

| Caso Analizado | Tipo de Dependencia que Violaba la Norma | Dependencia Funcional Escrita | Acción de Descomposición Aplicada | Resultado Final en 3FN |
|---|---|---|---|---|
| **Caso 1: Asignaciones de Coach** | Dependencia Parcial (Violación de 2FN sobre Llave Compuesta) | `id_socio -> nombre_socio`<br>`id_entrenador -> especialidad` | Descomposición en entidades maestras `socios`, `entrenadores` y tabla intermedia `asignaciones_entrenador`. | Cero dependencias parciales; atributos no clave dependen de la clave completa. |
| **Caso 2: Planes y Tarifas** | Dependencia Transitiva (Violación de 3FN) | `id_socio -> id_plan -> categoria -> descuento` | Segregación del catálogo comercial en la tabla `planes`, eliminando el arrastre de datos descriptivos hacia el socio. | Cero dependencias transitivas; todo atributo no clave depende solo de la PK. |

---

## 5. Declaración sobre Desnormalización

El esquema final de **PowerTrack V1** se encuentra normalizado estrictamente hasta la **Tercera Forma Normal (3FN)**. 

No se aplicó ninguna desnormalización artificial (como duplicar nombres de planes o nombres de socios dentro de las tablas de transacciones), dado que el volumen transaccional proyectado para un gimnasio (cientos a miles de registros) se procesa en tiempos inferiores a 10 ms mediante índices B-Tree en MariaDB InnoDB, priorizando la integridad referencial y la consistencia matemática de los datos sobre optimizaciones prematuras.
