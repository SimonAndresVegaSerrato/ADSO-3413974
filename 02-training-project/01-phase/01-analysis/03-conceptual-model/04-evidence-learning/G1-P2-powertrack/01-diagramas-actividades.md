# MODELO DE PROCESOS: DIAGRAMAS DE ACTIVIDADES UML

> **Guía 1 · Producto 2 (G1-P2) · Artefacto (a)**  
> **Programa:** Análisis y Desarrollo de Software (ADSO) · Ficha 3413974  
> **Proyecto:** POWERTRACK V1 (SIGGS / IronForge Gym)  
> **Autor:** Simón Andrés Vega Serrato (GitHub: `SimonAndresVegaSerrato`)  
> **Criterio Rúbrica:** C1 (RAP 592373 · Peso 15 %)

---

## 1. Diagrama de Actividades 1: Proceso de Registro de Socio (CU-01)

Este diagrama modela la lógica transaccional de inscripción de un nuevo miembro en el gimnasio *IronForge Gym*, distribuyendo las responsabilidades en tres calles (*swimlanes*): **Socio / Aspirante**, **Sistema PowerTrack (Controlador)** y **Servicio de Persistencia (Base de Datos)**.

### Características Técnicas del Diagrama:
- **Decisiones con guardas completas entre corchetes:** `[Datos válidos y completos]`, `[Campos obligatorios vacíos o formato erróneo]`, `[Documento o correo ya registrado]`, `[Identidad única y disponible]`.
- **Ramas alternas y excepciones:** Se visualiza la excepción de rechazo por duplicidad y el flujo alterno de corrección de datos en pantalla.
- **Concurrencia:** Durante la persistencia, se ejecuta en paralelo (bifurcación *fork*) el cifrado del hash de contraseña y la inicialización de la fecha de vencimiento según el plan, reuniéndose en una barra de unión (*join*).

```mermaid
flowchart TD
    subgraph Lane_Socio["Calle: Socio / Aspirante"]
        Inicio([● Inicio]) --> A1[Diligenciar formulario de inscripción]
        A1 --> A2[Seleccionar plan inicial y enviar solicitud]
        A3_Err[Visualizar mensaje de error en pantalla] --> A1
        Fin_Exito([◉ Registro Exitoso: Redirigir a Login])
    end

    subgraph Lane_Sistema["Calle: Sistema PowerTrack (Controlador / Dominio)"]
        A2 --> D1{¿Validación de formato?}
        D1 -- "[Datos inválidos o campos vacíos]" --> A3_Err
        D1 -- "[Datos válidos y completos]" --> D2{¿Verificación de unicidad?}
        
        %% Concurrencia
        Fork1[== Fork: Procesamiento Concurrente ==]
        D2 -- "[Identidad única y disponible]" --> Fork1
        Fork1 --> P1[Generar hash Bcrypt de contraseña]
        Fork1 --> P2[Calcular vigencia según plan seleccionado]
        P1 --> Join1[== Join: Sincronización ==]
        P2 --> Join1
        
        Join1 --> P3[Construir objeto Socio con estado 'activo']
        P4_Notif[Generar mensaje de confirmación] --> Fin_Exito
    end

    subgraph Lane_BD["Calle: Persistencia (Base de Datos)"]
        D2 -. "[Consultar documento y correo]" .-> BD_Check[(Verificar duplicados)]
        BD_Check -. "[Documento o correo existente]" .-> D2
        P3 --> BD_Save[(Insertar registro en tabla 'registros')]
        BD_Save --> P4_Notif
    end
```

---

## 2. Diagrama de Actividades 2: Actualización de Plan y Reglas de Entrenador (CU-04 / CU-07)

Este diagrama representa el caso crítico de modificación de membresía, implementando la regla de negocio **RN-02** (invariante de asignación obligatoria de coach en planes superiores y desasignación automática al descender a básico).

### Características Técnicas del Diagrama:
- **Guardas de decisión:** `[Plan Pro o Elite seleccionado]`, `[Plan Básico, Day Pass o 15 Días]`, `[Socio tenía entrenador previamente]`, `[Socio no tenía entrenador]`.
- **Concurrencia:** No aplica ejecución paralela en este flujo dado que la validación de la membresía y la posterior actualización de la asignación del entrenador son dependientes en secuencia transaccional estricta (se justifica por escrito según la sección 5.1.a de las rúbricas).

```mermaid
flowchart TD
    subgraph Lane_Socio2["Calle: Socio / Miembro Autenticado"]
        Inicio2([● Inicio]) --> B1[Acceder a la sección de membresía en Perfil]
        B1 --> B2[Seleccionar nueva categoría de plan y confirmar cambio]
        B3_SelCoach[Seleccionar entrenador personal disponible del catálogo] --> B4[Confirmar asignación de entrenador]
        Fin_Exito2([◉ Plan Actualizado Exitosamente])
    end

    subgraph Lane_Sistema2["Calle: Sistema PowerTrack (Lógica de Aplicación)"]
        B2 --> D_Auth{¿Sesión activa?}
        D_Auth -- "[Sesión expirada o inválida]" --> RedirLogin([Redirigir a Login])
        D_Auth -- "[Sesión válida]" --> D_Plan{¿Categoría de Plan?}
        
        D_Plan -- "[Plan Pro o Elite]" --> B3_SelCoach
        D_Plan -- "[Plan Básico, Day Pass o 15 Días]" --> D_CoachPrev{¿Tenía coach asignado?}
        
        D_CoachPrev -- "[Sí tenía coach]" --> Desasig[Ejecutar CU-07: Desasignar entrenador automáticamente]
        D_CoachPrev -- "[No tenía coach]" --> Recalc[Recalcular fecha de vencimiento según plan]
        
        B4 --> Vincul[Vincular asignación de coach y verificar cupo]
        Vincul --> Recalc
        Desasig --> Recalc
        
        Recalc --> ActualizBD[Persistir nuevo plan y vigencia]
        ActualizBD --> Fin_Exito2
    end
```

---

## 3. Coherencia entre Diagramas de Actividades y Plantillas Extendidas

En cumplimiento del criterio de evaluación C1 y las reglas de arbitraje de la sección 7:
1. La excepción `[Datos inválidos o duplicados]` del Diagrama 1 corresponde exactamente a la **Excepción 4a** de la plantilla extendida `CU-01`.
2. La bifurcación condicional hacia `[Plan Básico, Day Pass o 15 Días]` y el disparo de la desasignación de coach del Diagrama 2 se mapea fielmente en el **Flujo Alterno 3a** de la plantilla extendida `CU-04`.
