# Patrones de Diseño Aplicados (A3) · PowerTrack V1

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Fase:** 02-Planeación · **Actividad:** 06-architecture  
> **Producto:** G2-P1 — Artefactos de diseño de la solución  
> **Caso de Estudio:** POWERTRACK V1 (SIGGS / IronForge Gym)  
> **Criterio de Evaluación:** Criterio 3 de `Rubricas_G2.md` (RAP 593103)

---

## 1. Introducción y Selección de Patrones GoF

Para resolver problemas recurrentes de arquitectura, flexibilidad algorítmica y gestión eficiente de recursos en **PowerTrack V1**, se seleccionaron y formalizaron **3 patrones de diseño reconocidos por el Gang of Four (GoF)**:

1. **Patrón de Comportamiento:** **Estrategia (Strategy Pattern)** — Distinto de Singleton.
2. **Patrón Creacional:** **Singleton (Instancia Única)**.
3. **Patrón Estructural / Acceso a Datos:** **Repositorio (Repository Pattern)**.

---

## 2. Patrón 1 (Comportamiento): Estrategia (Strategy)

### 2.1 Problema Concreto del Negocio en PowerTrack V1
En el gimnasio IronForge, la vigencia temporal y el cálculo del semáforo de alerta varían radicalmente según la categoría comercial del plan:
- **Planes Estándar (`Basic`, `15 Días`, `Day Pass`):** El cálculo de días restantes es lineal y estricto; si el socio no renueva, el semáforo cambia a rojo al vencer el último día sin días de gracia.
- **Planes Premium (`Pro`, `Elite`):** Otorgan un beneficio de fidelización consistente en **2 días hábiles de cortesía** antes de bloquear el acceso y detonar la desasignación del entrenador, y generan alertas amarillas con 7 días de anticipación (en lugar de los 5 días convencionales).

Implementar estas reglas mediante condicionales anidados (`if-elseif-else` o `switch`) dentro de la clase `PlanMembresia` provocaría código espagueti de alta complejidad ciclomática, violando el principio de Responsabilidad Única y obligando a modificar la clase principal cada vez que la gerencia lance una promoción comercial.

### 2.2 Por qué se Eligió este Patrón
El patrón **Strategy** desacopla la familia de algoritmos de cálculo de vigencia y evaluación cromática del semáforo, encapsulando cada variación en una clase independiente bajo una interfaz común (`IEstrategiaCalculoVigencia`). De este modo, el contexto (`PlanMembresia`) delega la ejecución algorítmica a la estrategia inyectada en su inicialización, permitiendo intercambiar o agregar nuevas lógicas de cálculo en tiempo de ejecución sin alterar el código existente.

### 2.3 Clases que lo Implementan
- **Interfaz Estrategia:** `IEstrategiaCalculoVigencia` (declara `calcularFechaFin(...)` y `evaluarSemaforo(...)`).
- **Estrategia Concreta A:** `EstrategiaVigenciaEstandar` (aplica lógica estricta para `Basic`, `15 Días` y `Day Pass`).
- **Estrategia Concreta B:** `EstrategiaVigenciaPremium` (aplica días de cortesía y umbral de alerta preventiva de 7 días para `Pro` y `Elite`).
- **Contexto:** `PlanMembresia` (mantiene una referencia a `IEstrategiaCalculoVigencia` e invoca sus métodos polimórficos).

### 2.4 Qué Mejora en Mantenibilidad y Calidad
1. **Principio Abierto/Cerrado (OCP):** Es posible introducir nuevas modalidades contractuales (por ejemplo, `EstrategiaVigenciaConvenioCorporativo` o `EstrategiaVigenciaEstudiante`) creando una nueva clase que implemente la interfaz, sin modificar ni recompilar `PlanMembresia`.
2. **Facilidad de Pruebas Unitarias:** Cada estrategia de cálculo puede someterse a pruebas automatizadas de caja negra de forma aislada mediante PHPUnit o scripts de test, validando fechas límite y condiciones de borde sin necesidad de instanciar la base de datos completa.

---

## 3. Patrón 2 (Creacional): Singleton

### 3.1 Problema Concreto del Caso en PowerTrack V1
PowerTrack V1 opera en un servidor Apache con PHP bajo arquitectura monolítica modular. Cuando múltiples controladores y servicios (`AuthGuard`, `SocioRepository`, `AdminController`, `PlanService`) atienden una sola petición HTTP o peticiones concurrentes de socios consultando su estado, abrir una nueva conexión a MariaDB en cada script satura rápidamente el límite de conexiones del motor (`max_connections`), consumiendo memoria excesiva y provocando bloqueos de conexión ("Too many connections").

### 3.2 Por qué se Eligió este Patrón
El patrón **Singleton** garantiza que durante el ciclo de vida de la ejecución del script exista una y solo una instancia de la conexión a la base de datos MariaDB (`mysqli`), proveyendo un punto de acceso global unificado y evitando la duplicación de conexiones TCP en memoria.

### 3.3 Clases que lo Implementan
- **Clase Singleton:** `DatabaseConnection` (`src/Core/DatabaseConnection.php`).
- **Mecanismos de Control:**
  - Constructor privado (`private function __construct()`) que impide la instanciación externa con `new`.
  - Propiedad estática privada (`private static ?DatabaseConnection $instancia = null`).
  - Método factor estático público (`public static function getInstancia(): DatabaseConnection`) que inicializa la conexión solo la primera vez que se requiere (carga perezosa o *lazy loading*).
  - Bloqueo de clonación (`private function __clone()`) y deserialización (`public function __wakeup()`) para prevenir copias duplicadas.

### 3.4 Qué Mejora en Mantenibilidad y Calidad
1. **Optimización de Recursos:** Se reduce a 1 el número de conexiones físicas abiertas por hilo de petición HTTP.
2. **Centralización de la Configuración:** Los parámetros de host, usuario, base de datos (`ironforge_gym`), puerto (3306) y juego de caracteres (`utf8mb4`) se gestionan en un único archivo perimetral.

---

## 4. Patrón 3 (Acceso a Datos / Estructural): Repositorio (Repository)

### 4.1 Problema Concreto del Caso en PowerTrack V1
En el código legado preliminar, las sentencias SQL (`SELECT`, `INSERT`, `UPDATE`) se encontraban dispersas dentro de los archivos de presentación HTML/PHP (`perfil.php`, `actualizar_plan.php`), mezclando la lógica de negocio con detalles de infraestructura de bajo nivel.

### 4.2 Por qué se Eligió este Patrón
El patrón **Repository** actúa como una colección de objetos de dominio en memoria, intermediando entre la capa de dominio (`Socio`, `PlanMembresia`) y la capa de acceso a datos (`DatabaseConnection`).

### 4.3 Clases que lo Implementan
- `SocioRepository`: Implementa operaciones orientadas a objetos como `buscarPorId(id)`, `guardar(socio)` y `actualizarPlan(idSocio, idPlan)`, utilizando sentencias preparadas contra SQL injection.

### 4.4 Qué Mejora en Mantenibilidad
Permite cambiar el motor relacional de persistencia o aplicar mocks durante pruebas sin tocar una sola regla de negocio de los socios.

---

## 5. Cuadro Comparativo de Patrones GoF en PowerTrack V1

| Patrón | Clasificación GoF | Problema Concreto en PowerTrack V1 | Clases Involucradas | Beneficio Principal de Mantenibilidad |
|---|---|---|---|---|
| **Strategy** | Comportamiento | Lógica diferenciada de semáforo y cortesía entre planes estándar y premium | `IEstrategiaCalculoVigencia`, `EstrategiaVigenciaEstandar`, `EstrategiaVigenciaPremium`, `PlanMembresia` | Extensibilidad sin alterar la clase de dominio (cumple OCP). |
| **Singleton** | Creacional | Sobrecarga de conexiones TCP al servidor MariaDB bajo concurrencia | `DatabaseConnection` | Control estricto de recursos y centralización de credenciales. |
| **Repository** | Acceso a Datos / Estructural | Mezcla de sentencias SQL en vistas de usuario | `SocioRepository`, `DatabaseConnection`, `Socio` | Desacoplamiento total entre lógica de negocio y persistencia física. |
