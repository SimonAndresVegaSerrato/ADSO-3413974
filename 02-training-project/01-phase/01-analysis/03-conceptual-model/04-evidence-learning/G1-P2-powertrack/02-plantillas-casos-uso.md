# PLANTILLAS EXTENDIDAS DE CASOS DE USO (ANEXO A)

> **Guía 1 · Producto 2 (G1-P2) · Artefacto (b)**  
> **Programa:** Análisis y Desarrollo de Software (ADSO) · Ficha 3413974  
> **Proyecto:** POWERTRACK V1 (SIGGS / IronForge Gym)  
> **Autor:** Simón Andrés Vega Serrato (GitHub: `SimonAndresVegaSerrato`)  
> **Criterio Rúbrica:** C2 (RAP 592373 · Peso 15 %)

---

## Plantilla 1: CU-01 · Registrar Socio en el Sistema

| Campo | Especificación y Contenido |
|---|---|
| **Identificador y Nombre** | **CU-01 · Registrar socio en el sistema** |
| **Requisitos que Atiende** | RF-01 (Registro de socios), RNF-01 (Hash Bcrypt de clave), RNF-02 (Sanitización y sentencias preparadas). |
| **Actor Primario / Secundarios** | **Primario:** Socio / Aspirante. **Secundarios:** Sistema de Persistencia. |
| **Objetivo del Actor** | Darse de alta en la plataforma del gimnasio para adquirir una membresía y acceder a los servicios deportivos. |
| **Precondiciones** | El aspirante cuenta con un documento de identidad válido y una cuenta de correo electrónico no registrada previamente. |
| **Disparador** | El usuario hace clic en el enlace «Crear cuenta / Registrarse» de la página principal. |
| **Flujo Principal (6+ pasos)** | 1. El actor solicita el formulario de registro en la interfaz pública.<br>2. El sistema despliega el formulario solicitando tipo y número de documento, nombre completo, correo, teléfono, fecha de nacimiento, contraseña, objetivo físico y catálogo de planes.<br>3. El actor diligencia todos los campos obligatorios, selecciona el plan inicial de su preferencia y presiona «Registrarme».<br>4. El sistema valida el formato de los datos y verifica que el correo y el documento no existan en el padrón de socios.<br>5. El sistema calcula la fecha de vencimiento según la duración del plan seleccionado (1, 15, 30 o 365 días).<br>6. El sistema encripta la contraseña de forma irreversible mediante hash robusto.<br>7. El sistema registra el nuevo socio en estado «activo» y genera un mensaje de confirmación.<br>8. El sistema redirige al nuevo socio a la pantalla de inicio de sesión. |
| **Flujos Alternos** | **3a. Campos incompletos o formato inválido:**<br>3a.1. El sistema detecta que faltan datos obligatorios o que el correo no tiene un formato válido.<br>3a.2. El sistema mantiene los datos ingresados en el formulario, resalta los campos con error y solicita su corrección.<br>3a.3. El actor corrige la información y el caso continúa en el paso 3. |
| **Excepciones** | **4a. Identidad duplicada en el sistema:**<br>4a.1. El sistema detecta que el número de documento o el correo electrónico ya se encuentran registrados en la base de datos.<br>4a.2. El sistema cancela la operación de guardado y emite un mensaje de alerta: *«El documento o correo suministrado ya posee una cuenta activa. Por favor inicie sesión o contacte a recepción»*.<br>4a.3. El caso de uso finaliza sin crear el registro. |
| **Postcondiciones** | El socio queda registrado con membresía activa y fecha de vencimiento calculada, listo para autenticarse. |
| **Reglas de Negocio** | RN-01 (Jerarquía de planes), RN-03 (Cálculo de vigencias), RN-05 (Hash seguro), RN-06 (Unicidad de documento y correo). |
| **Pantalla del Prototipo** | Mockup Pantalla 1: Formulario de Registro e Inicio de Sesión (`05-prototipo-mockup.md#pantalla-1`). |

---

## Plantilla 2: CU-04 · Actualizar Plan de Membresía

| Campo | Especificación y Contenido |
|---|---|
| **Identificador y Nombre** | **CU-04 · Actualizar plan de membresía** |
| **Requisitos que Atiende** | RF-04 (Cambio y renovación de membresía), RF-06 (Asignación de entrenador), RF-07 (Desasignación por cambio a plan básico). |
| **Actor Primario / Secundarios** | **Primario:** Socio / Miembro Autenticado. **Secundarios:** Administrador (en caso de gestión asistida). |
| **Objetivo del Actor** | Cambiar su categoría de suscripción o renovar su periodo de vigencia para continuar disfrutando de las instalaciones del gimnasio. |
| **Precondiciones** | El socio ha iniciado sesión previamente en el sistema (`<<include>> CU-02`) y accede a su panel de control. |
| **Disparador** | El socio selecciona la opción «Cambiar / Renovar Plan» en la sección de membresía de su perfil. |
| **Flujo Principal (6+ pasos)** | 1. El actor solicita la actualización de su plan de entrenamiento.<br>2. El sistema consulta y despliega los planes vigentes (`Basic`, `Pro`, `Elite`, `Day Pass`, `15 Días`), sus tarifas, beneficios y la membresía actual.<br>3. El actor selecciona un plan de categoría superior (`Pro` o `Elite`) y confirma la solicitud.<br>4. El sistema valida que el plan seleccionado otorga el derecho a entrenador personal.<br>5. El sistema invoca como extensión (`<<extend>> CU-06`) el selector de entrenadores disponibles.<br>6. El actor selecciona su entrenador preferido y confirma la asignación.<br>7. El sistema recalcula la nueva fecha de vencimiento a partir de la vigencia previa o la fecha actual.<br>8. El sistema actualiza el registro del socio con la nueva categoría, extiende la vigencia y asocia al entrenador.<br>9. El sistema emite un mensaje de éxito y refresca la barra de estado del perfil. |
| **Flujos Alternos** | **3a. Socio desciende a un plan básico (`Basic`, `Day Pass` o `15 Días`):**<br>3a.1. El actor selecciona un plan que no admite entrenador personal.<br>3a.2. El sistema detecta si el socio tenía un coach asignado actualmente.<br>3a.3. El sistema ejecuta como extensión (`<<extend>> CU-07`) la desasignación automática del entrenador, liberando el cupo del coach.<br>3a.4. El sistema notifica: *«Su nuevo plan no incluye entrenador personal. Se ha actualizado su membresía satisfactoriamente»*.<br>3a.5. El caso continúa en el paso 7 del flujo principal. |
| **Excepciones** | **4a. Sesión expirada durante la transacción:**<br>4a.1. La sesión del socio caduca por inactividad antes de confirmar el cambio.<br>4a.2. El sistema detecta la falta de credenciales de autenticación válidas.<br>4a.3. El sistema redirige a la pantalla de login con el mensaje: *«Su sesión ha expirado por seguridad. Inicie sesión nuevamente»*.<br>4a.4. El caso finaliza sin aplicar modificaciones a la membresía. |
| **Postcondiciones** | La membresía del socio queda actualizada con la nueva fecha de vencimiento y el vínculo del entrenador ajustado según la regla RN-02. |
| **Reglas de Negocio** | RN-01 (Jerarquía de planes), RN-02 (Invariante de entrenador), RN-03 (Cálculo de vigencias). |
| **Pantalla del Prototipo** | Mockup Pantalla 2: Panel de Perfil del Socio y Membresía (`05-prototipo-mockup.md#pantalla-2`). |

---

## Plantilla 3: CU-06 · Asignar Entrenador Personal

| Campo | Especificación y Contenido |
|---|---|
| **Identificador y Nombre** | **CU-06 · Asignar entrenador personal** |
| **Requisitos que Atiende** | RF-06 (Asignación y control de entrenador), RF-08 (Gestión de cupos del coach). |
| **Actor Primario / Secundarios** | **Primario:** Socio / Miembro. **Secundarios:** Entrenador (Receptor de la asignación). |
| **Objetivo del Actor** | Elegir y vincular a un entrenador de planta calificado para que dirija su plan de entrenamiento físico. |
| **Precondiciones** | El socio posee una membresía activa en plan `Pro` o `Elite`. |
| **Disparador** | El sistema activa el punto de extensión en `CU-04` o el socio presiona «Elegir Entrenador» en su panel. |
| **Flujo Principal (6+ pasos)** | 1. El sistema consulta en la base de datos el catálogo de entrenadores con estado «activo».<br>2. El sistema filtra y presenta la lista de entrenadores indicando nombre, especialidad deportiva y cupos disponibles.<br>3. El actor examina los perfiles y selecciona al entrenador deseado.<br>4. El sistema comprueba que el entrenador seleccionado no haya superado su cupo máximo de atletas (límite: 15 socios).<br>5. El sistema registra la vinculación en la entidad asociativa de asignaciones con fecha actual y estado «activa».<br>6. El sistema descuenta un cupo disponible en la capacidad operativa del entrenador.<br>7. El sistema confirma la asignación en la interfaz del socio y actualiza el panel del entrenador. |
| **Flujos Alternos** | **4a. Entrenador sin cupo disponible:**<br>4a.1. El sistema detecta que el entrenador elegido alcanzó su cupo máximo.<br>4a.2. El sistema informa: *«El entrenador seleccionado no dispone de cupos en este momento. Por favor seleccione otro profesional de la lista»*.<br>4a.3. El actor selecciona otro coach y el caso continúa en el paso 3. |
| **Excepciones** | **3a. Pérdida sobrevenida de elegibilidad de plan:**<br>3a.1. Durante el proceso, el sistema detecta que el plan del socio expiró o fue cancelado.<br>3a.2. El sistema rechaza la asignación con la excepción: *«Se requiere una membresía Pro o Elite activa para contar con entrenador personal»*.<br>3a.3. El caso finaliza sin efectuar la asignación. |
| **Postcondiciones** | Se crea el registro de asignación entre el socio y el entrenador; el cupo del entrenador se incrementa en uno. |
| **Reglas de Negocio** | RN-01 (Beneficios de plan), RN-02 (Invariante de entrenador personal). |
| **Pantalla del Prototipo** | Mockup Pantalla 2: Panel de Perfil y Modal de Asignación de Coach (`05-prototipo-mockup.md#pantalla-2`). |
