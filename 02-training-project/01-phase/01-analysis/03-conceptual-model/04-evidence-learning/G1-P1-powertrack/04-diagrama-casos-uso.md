# MODELO FUNCIONAL: DIAGRAMA DE CASOS DE USO UML

> **Guía 1 · Producto 1 (G1-P1) · Artefacto (d)**  
> **Programa:** Análisis y Desarrollo de Software (ADSO) · Ficha 3413974  
> **Proyecto:** POWERTRACK V1 (SIGGS / IronForge Gym)  
> **Autor:** Simón Andrés Vega Serrato (GitHub: `SimonAndresVegaSerrato`)  
> **Criterio Rúbrica:** C4 (RAP 592373 · Peso 40 %)

---

## 1. Definición de Actores del Sistema

Los actores modelados se sitúan estrictamente fuera de la frontera del sistema, interactuando con los límites de la aplicación:

1. **Socio / Miembro (Actor Primario):** Cliente activo o potencial del gimnasio *IronForge Gym*. Accede al portal para registrarse, renovar su membresía, autogestionar su perfil, vincular a su entrenador personal y publicar historias de transformación.
2. **Administrador (Actor Primario):** Personal de gerencia del gimnasio. Gestiona el catálogo de socios, audita métricas financieras y operativas en vivo, actualiza estados y administra entrenadores.
3. **Entrenador (Actor Primario):** Profesional deportivo. Consulta la lista de atletas que lo tienen asignado y gestiona su cupo disponible.
4. **Sistema PowerTrack (Actor Secundario / Automatismo Interno):** Ejecuta la desasignación automática de entrenador cuando ocurre una degradación de plan.

---

## 2. Catálogo de Casos de Uso y Justificación de Relaciones (UML 2.5)

Todos los casos de uso siguen el estándar canónico de nombrado: **Verbo en infinitivo + Objeto de negocio**:

| ID Caso de Uso | Nombre del Caso de Uso | Actor Iniciador | Descripción y Propósito |
|---|---|---|---|
| **CU-01** | **Registrar socio en el sistema** | Socio / Visitante | Permite a un nuevo usuario darse de alta suministrando sus datos de identidad, credenciales y plan inicial. |
| **CU-02** | **Autenticar usuario multirrol** | Socio, Admin, Entrenador | Valida las credenciales de acceso contra la base de datos y establece la sesión con permisos RBAC. |
| **CU-03** | **Gestionar perfil personal** | Socio | Permite visualizar días restantes de membresía, semáforo de estado y cargar fotografía de perfil. |
| **CU-04** | **Actualizar plan de membresía** | Socio | Permite renovar o cambiar la categoría del plan (`Basic`, `Pro`, `Elite`, `Day Pass`, `15 Días`). |
| **CU-05** | **Publicar historia de transformación** | Socio | Permite redactar un testimonio de progreso físico (20 a 1000 caracteres) sujeto a sanitización. |
| **CU-06** | **Asignar entrenador personal** | Socio (Planes Pro/Elite) | Permite vincular a un coach deportivo disponible según la especialidad y cupo. |
| **CU-07** | **Desasignar entrenador por cambio de plan** | Sistema / Automático | Remueve la vinculación del coach de forma automática al detectar una membresía básica. |
| **CU-08** | **Consultar atletas asignados** | Entrenador | Permite al coach visualizar el padrón de socios que entrenan bajo su dirección. |
| **CU-09** | **Consultar dashboard y métricas** | Administrador | Consolida indicadores de socios activos, entrenadores en servicio e ingresos brutos proyectados. |
| **CU-10** | **Administrar catálogo de socios** | Administrador | Permite buscar, filtrar, cambiar membresías manualmente o alternar el estado operativo de los socios. |

### Justificación de Relaciones Avanzadas (Conforme a Sección 7 de Rubricas_G1):

1. **Relación `<<include>>` (CU-04 $\rightarrow$ CU-02):**  
   *Justificación:* Actualizar el plan de membresía exige **siempre y de manera obligatoria** que el socio cuente con una sesión autenticada y válida en el sistema; la flecha se dirige desde el caso base (CU-04) hacia el caso incluido (CU-02).
2. **Relación `<<include>>` (CU-03 $\rightarrow$ CU-02):**  
   *Justificación:* Gestionar el perfil personal requiere **siempre** la validación previa de la identidad del usuario para asegurar la confidencialidad de sus datos.
3. **Relación `<<include>>` (CU-09 $\rightarrow$ CU-02) y (CU-10 $\rightarrow$ CU-02):**  
   *Justificación:* Las funciones administrativas exigen **siempre** verificación de credenciales con rol `admin`.
4. **Relación `<<extend>>` (CU-06 $\rightarrow$ CU-04):**  
   *Justificación:* Asignar entrenador personal es un flujo **condicional y opcional** que solo se dispara en el punto de extensión `[Plan Seleccionado Permite Entrenador: Pro o Elite]`; la flecha va desde el caso que extiende (CU-06) hacia el caso base (CU-04).
5. **Relación `<<extend>>` (CU-07 $\rightarrow$ CU-04):**  
   *Justificación:* Desasignar entrenador es una acción **condicional** que se ejecuta únicamente si el socio tenía entrenador y desciende a un plan básico (`Basic`, `Day Pass`, `15 Días`); la flecha va desde el caso extensor (CU-07) hacia el caso base (CU-04).

---

## 3. Diagrama de Casos de Uso en Notación Mermaid

```mermaid
flowchart LR
    subgraph Actores_Externos["Actores Fuera de la Frontera"]
        Socio["fa:fa-user Socio / Miembro"]
        Admin["fa:fa-user-tie Administrador"]
        Coach["fa:fa-dumbbell Entrenador"]
    end

    subgraph Frontera_PowerTrack["Frontera del Sistema: POWERTRACK V1 (IronForge Gym)"]
        CU01(["CU-01: Registrar socio en el sistema"])
        CU02(["CU-02: Autenticar usuario multirrol"])
        CU03(["CU-03: Gestionar perfil personal"])
        CU04(["CU-04: Actualizar plan de membresía"])
        CU05(["CU-05: Publicar historia de transformación"])
        CU06(["CU-06: Asignar entrenador personal"])
        CU07(["CU-07: Desasignar entrenador por cambio de plan"])
        CU08(["CU-08: Consultar atletas asignados"])
        CU09(["CU-09: Consultar dashboard y métricas"])
        CU10(["CU-10: Administrar catálogo de socios"])
    end

    %% Asociaciones de Actores
    Socio --> CU01
    Socio --> CU02
    Socio --> CU03
    Socio --> CU04
    Socio --> CU05

    Coach --> CU02
    Coach --> CU08

    Admin --> CU02
    Admin --> CU09
    Admin --> CU10

    %% Relaciones Include (Base --> Incluido)
    CU03 -. "<<include>>" .-> CU02
    CU04 -. "<<include>>" .-> CU02
    CU08 -. "<<include>>" .-> CU02
    CU09 -. "<<include>>" .-> CU02
    CU10 -. "<<include>>" .-> CU02

    %% Relaciones Extend (Extensor --> Base con condición)
    CU06 -. "<<extend>>\n[Condición: Plan Pro o Elite]" .-> CU04
    CU07 -. "<<extend>>\n[Condición: Degrada a Básico]" .-> CU04
```

---

## 4. Disponibilidad de Fuentes y Visualización

* **Fuente Editable Oficial (.drawio):** [`04-diagrama-casos-uso.drawio`](04-diagrama-casos-uso.drawio)
* **Imagen Exportada Nítida (.svg):** [`04-diagrama-casos-uso.svg`](04-diagrama-casos-uso.svg)
* **Visualización en Markdown:** Diagrama Mermaid renderizable de forma nativa en navegadores y visores de GitHub.
