# MATRIZ DE TRAZABILIDAD: REQUISITOS → CASOS DE USO

> **Guía 1 · Producto 1 (G1-P1) · Artefacto (e)**  
> **Programa:** Análisis y Desarrollo de Software (ADSO) · Ficha 3413974  
> **Proyecto:** POWERTRACK V1 (SIGGS / IronForge Gym)  
> **Autor:** Simón Andrés Vega Serrato (GitHub: `SimonAndresVegaSerrato`)  
> **Criterio Rúbrica:** C3 (RAP 592373 · Peso 15 %)

---

## 1. Distinción entre Requisitos Funcionales y No Funcionales

Para dar cumplimiento riguroso al criterio C3 del programa, los requisitos del sistema **POWERTRACK V1** se clasifican formalmente en:
* **Requisitos Funcionales (RF):** Comportamientos, servicios, transformaciones de datos y respuestas operativas que el software debe proveer a los actores del gimnasio.
* **Requisitos No Funcionales (RNF):** Atributos de calidad, restricciones tecnológicas, estándares de seguridad, rendimiento y normativas que condicionan la solución sin representar una función explícita.

---

## 2. Matriz de Cobertura de Requisitos Funcionales (100 % Cobertura)

Se evalúa la totalidad de los 12 Requisitos Funcionales de PowerTrack V1 frente a los 10 Casos de Uso diseñados en el modelo funcional UML:

| ID Requisito | Descripción del Requisito Funcional (SRS V1) | Caso de Uso UML Asociado | Actor Principal | Prioridad MoSCoW | Estado de Cobertura |
|---|---|---|---|:---:|:---:|
| **RF-01** | El sistema debe permitir el autoregistro de nuevos socios capturando documento, nombres, correo, teléfono, fecha de nacimiento, contraseña, objetivo y selección de plan inicial. | **CU-01: Registrar socio en el sistema** | Socio / Visitante | Must Have | **Cubierto (100 %)** |
| **RF-02** | El sistema debe autenticar usuarios mediante credenciales encriptadas (correo y clave), reconociendo perfiles multirrol (`admin`, `entrenador`, `miembro`). | **CU-02: Autenticar usuario multirrol** | Administrador, Entrenador, Socio | Must Have | **Cubierto (100 %)** |
| **RF-03** | El socio debe poder consultar y actualizar la información de su perfil personal, días restantes de vigencia, semáforo de estado y foto de perfil (JPG/PNG). | **CU-03: Gestionar perfil personal** | Socio / Miembro | Must Have | **Cubierto (100 %)** |
| **RF-04** | El socio debe poder actualizar o renovar su plan de suscripción (`Basic`, `Pro`, `Elite`, `Day Pass`, `15 Días`), recalculando su vigencia de forma atómica. | **CU-04: Actualizar plan de membresía** | Socio / Miembro | Must Have | **Cubierto (100 %)** |
| **RF-05** | El socio debe poder redactar y publicar historias de transformación física de 20 a 1000 caracteres con sanitización de texto. | **CU-05: Publicar historia de transformación** | Socio / Miembro | Should Have | **Cubierto (100 %)** |
| **RF-06** | El sistema debe permitir asignar un entrenador personal exclusivamente a socios con planes vigentes `Pro` o `Elite`, respetando el cupo operativo del instructor. | **CU-06: Asignar entrenador personal** | Socio, Administrador | Must Have | **Cubierto (100 %)** |
| **RF-07** | El sistema debe remover automáticamente la asignación de entrenador cuando el socio descienda a un plan básico (`Basic`, `Day Pass`, `15 Días`). | **CU-07: Desasignar entrenador por cambio de plan** | Sistema (Automático) | Must Have | **Cubierto (100 %)** |
| **RF-08** | El entrenador debe poder consultar su panel operativo con la lista de atletas asignados, especialidades y control de cupo disponible. | **CU-08: Consultar atletas asignados** | Entrenador | Must Have | **Cubierto (100 %)** |
| **RF-09** | El administrador debe poder visualizar en tiempo real un dashboard con socios activos, socios totales, entrenadores en servicio e ingresos brutos proyectados. | **CU-09: Consultar dashboard y métricas** | Administrador | Must Have | **Cubierto (100 %)** |
| **RF-10** | El administrador debe poder gestionar integralmente el padrón de socios (búsqueda por nombre/documento, cambio de plan, renovación y desactivación). | **CU-10: Administrar catálogo de socios** | Administrador | Must Have | **Cubierto (100 %)** |
| **RF-11** | El sistema debe proveer cierre seguro de sesión, invalidando la sesión en el servidor y destruyendo las cookies de sesión del cliente. | **CU-02: Autenticar usuario multirrol** *(Flujo de salida)* | Administrador, Entrenador, Socio | Must Have | **Cubierto (100 %)** |
| **RF-12** | La barra de navegación debe consultar vía endpoint JSON el estado y color de membresía del usuario activo sin recargar la interfaz completa. | **CU-03: Gestionar perfil personal** *(Subflujo de navegación)* | Socio / Miembro | Should Have | **Cubierto (100 %)** |

* **Total Requisitos Funcionales del Alcance V1:** 12.
* **Total Requisitos Cubiertos por Casos de Uso:** 12.
* **Porcentaje de Cobertura Funcional:** **100 %** (Supera ampliamente el mínimo del 90 % exigido por la rúbrica).

---

## 3. Mapeo y Justificación de Requisitos No Funcionales (RNF)

Los Requisitos No Funcionales no se modelan como burbujas de caso de uso aisladas (evitando el antipatrón de crear "Casos de uso técnicos"), sino como restricciones de calidad transversales que rigen la ejecución de los casos de uso:

| ID RNF | Requisito No Funcional | Métrica / Criterio Verificable | Casos de Uso Impactados | Estrategia de Cumplimiento en el Modelo |
|---|---|---|---|---|
| **RNF-01** | **Seguridad en Contraseñas** | Encriptación Bcrypt (`PASSWORD_BCRYPT`) con costo $\ge 10$. Cero texto plano. | CU-01, CU-02 | El flujo de CU-01 encripta la clave antes de invocar la persistencia; CU-02 verifica con `password_verify()`. |
| **RNF-02** | **Protección contra Inyecciones y XSS** | Consultas preparadas con `mysqli` y sanitización de texto con `htmlspecialchars()`. | Todos los CUs | La capa de infraestructura encapsula el acceso a datos sin concatenación de SQL; CU-05 sanitiza testimonios. |
| **RNF-03** | **Seguridad Transaccional CSRF** | Validación de token criptográfico de un solo uso en cada mutación POST. | CU-01, CU-04, CU-05, CU-06, CU-10 | Incluido como precondición y validación obligatoria en cada controlador HTTP antes de invocar la lógica. |
| **RNF-04** | **Tiempos de Respuesta** | Latencia de carga de métricas y catálogo inferior a 1.5 s para 30 usuarios concurrentes. | CU-09, CU-10 | Consultas agregadas con índices sobre `estado`, `plan` y llaves foráneas en MariaDB. |
| **RNF-05** | **Modularidad Arquitectónica** | Separación estricta en 5 capas desacopladas (Presentación, Controller, App, Domain, Infra). | Todos los CUs | Casos de uso modelados como clases de aplicación independientes de la interfaz gráfica y de la base de datos. |
| **RNF-06** | **Diseño Responsivo y Accesibilidad** | Conformidad con WCAG 2.1 AA y adaptabilidad móvil en tema oscuro (*Dark Gym*). | CU-01, CU-03, CU-04, CU-05, CU-09 | Prototipos diseñados con contrastes superiores a 4.5:1 y grillas CSS fluidas. |
