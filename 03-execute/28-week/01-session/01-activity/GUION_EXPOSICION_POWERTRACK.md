# Guion Completo de Exposición y Sustentación — PowerTrack V1 (G1 · G2 · G3)

> **Proyecto:** PowerTrack V1 (SIGGS / IronForge Gym) — Ficha 3413974 (`@SimonAndresVegaSerrato`)  
> **Apoyo visual:** `presentacion-sustentacion-powertrack.html` (12 diapositivas · tecla `N` muestra notas)  
> **Duración sugerida:** `8 a 10 minutos` exposición completa + `3 minutos` verificación oral

---

## Parte 1 · Guion Hablado Diapositiva por Diapositiva

### Diapositiva 1 · Portada (0:00 – 0:30)
> «Buenos días. Soy Simón Vega, aprendiz de la ficha 3413974. Hoy presento **PowerTrack V1**, el sistema integral de gestión para el gimnasio *IronForge Gym*, mostrando cómo conectamos el análisis conceptual de la Guía 1, el diseño de software y base de datos de la Guía 2 y la propuesta técnica validada de la Guía 3 bajo la **Variante B**: 120 usuarios totales, 30 concurrentes en hora pico, 2 sedes y 99,5 % de disponibilidad.»

### Diapositiva 2 · El Problema y los Beneficios (0:30 – 1:20)
> «Hoy el gimnasio controla socios y pagos de forma dispersa. Eso genera cuatro problemas: primero, **fugas de ingresos** porque pasan personas con la membresía vencida; segundo, **desorden con los entrenadores**, porque se asignan coaches a planes que no lo incluyen; tercero, **riesgos legales** con contraseñas débiles y sin política de datos personales; y cuarto, que al tener **dos sedes**, gerencia no ve los números consolidados en tiempo real.  
> Con PowerTrack V1 resolvemos los cuatro: recepción valida en menos de 200 milisegundos con un **semáforo automático** (verde, amarillo o rojo), el sistema bloquea automáticamente entrenador en planes básicos (`RN-02`), las claves van con **Bcrypt** y gerencia ve todo en un solo tablero.»

### Diapositiva 3 · Qué Reutilicé vs. Qué Construí Nuevo (1:20 – 2:10)
> «Para esta entrega partí de mi propio trabajo del año en `C:\xampp\htdocs\POWERTRACK` y mi repositorio: reutilicé los **12 requisitos funcionales**, las **6 reglas de negocio** de G1, el **Monolito Modular en 5 capas** y el modelo normalizado **3FN** de G2.  
> ¿Qué ajusté y qué construí desde cero en G3? Adapté la arquitectura de un servidor local a un despliegue **multi-sede en la nube**, separé la normativa interna del proyecto de las leyes reales de Colombia y construí desde cero las **4 fichas técnicas medibles**, el **dimensionamiento de 8 licencias**, el **comparativo de 6 proveedores**, el **presupuesto con fórmulas vivas**, el **cronograma con ruta crítica** y el **acta de validación con versión 1.1**.»

### Diapositiva 4 · Modelo Conceptual y Base de Datos 3FN (2:10 – 2:55)
> «En el modelo de datos, el código legado original trabajaba con una tabla plana llamada `registros`. Para cumplir ingeniería de software en G2-P2, normalizamos eso a **Tercera Forma Normal en 9 tablas** sobre **MariaDB InnoDB**, garantizando llaves foráneas y transacciones ACID. Así, si un socio baja de plan `Pro` a `Basic`, la desasignación del entrenador ocurre de forma atómica sin dejar datos huérfanos.»

### Diapositiva 5 · Arquitectura en 5 Capas y Patrones GoF (2:55 – 3:40)
> «La aplicación sigue un **Monolito Modular en 5 capas** sin salto de capas: las vistas nunca tocan la base de datos. Usamos dos patrones GoF concretos: **Strategy** para calcular de forma polimórfica las vigencias de cada plan (`Day Pass` 1 día, `15 Días`, mensual 30 días, anual 365 días), y **Singleton** en `DatabaseConnection` para centralizar la conexión `mysqli`. Elegimos monolito modular y no microservicios porque para un equipo pequeño y 30 usuarios concurrentes, microservicios solo agregarían latencia y costo innecesario.»

### Diapositiva 6 · Fichas Técnicas y Marco Legal (3:40 – 4:35)
> «En el Producto 1 diseñé un formato propio de **14 campos** y 4 fichas sin amarrar marcas comerciales: nuestro software PowerTrack V1, el servicio cloud VPS, las 2 terminales compactas de recepción y los 2 kits de UPS 650 VA más lector QR USB.  
> En el referente legal separé las reglas internas del proyecto de las 5 normas vigentes verificadas: **Ley 1581 de 2012 y Decreto 1074 de 2015** (distinguiendo que subir backups cifrados a la nube es una **transmisión** con un encargado y no una transferencia comercial a terceros), **Ley 23 de 1982** y **Decisión Andina 351** (para ceder por escrito los derechos patrimoniales al cliente), **WCAG 2.2 / ISO 25010** y **Ley 1273 de 2009**.»

### Diapositiva 7 · Licencias y Capacidad Variante B (4:35 – 5:25)
> «En licenciamiento revisé las dependencias reales del código: PHP 8.2 y `mysqli/mysqlnd` usan **PHP License 3.01**, Bcrypt es permisiva y las fuentes son **SIL OFL-1.1**. Un punto clave: **MariaDB es GPLv2** (copyleft), pero no contagia nuestro código propietario porque corre como servicio separado por protocolo TCP en `127.0.0.1:3306`. Por eso PowerTrack V1 se entrega bajo **licencia propietaria** con cesión patrimonial escrita al gimnasio.  
> En capacidad, para 120 usuarios y 30 concurrentes estimamos ~145 GB/mes de tráfico (menos del 4 % de los 4 TB del VPS) y 27,2 GB de almacenamiento acumulado a 3 años.»

### Diapositiva 8 · Despliegue Cloud y Comparativo TCO 36 Meses (5:25 – 6:20)
> «Comparamos 3 alternativas reales por categoría contra las mismas fichas a 36 meses. En nube ganó **DigitalOcean** (`4,75/5`, TCO `$5.267.200`) frente a Linode por integración nativa con Spaces S3 y frente a Hetzner porque Hetzner en Europa tiene latencia de ~175 ms desde Colombia.  
> En equipos para las 2 sedes ganó **Lenovo ThinkCentre nuevo** (`$5.080.000` TCO a 3 años). Aunque el reacondicionado cuesta `$1.100.000` menos al inicio, solo da 3 a 6 meses de garantía y al sumarle mantenimientos y reemplazos en operación de 17 horas diarias sube a `$5.420.000` a 3 años.»

### Diapositiva 9 · Presupuesto con Fórmulas y Flujo (6:20 – 7:15)
> «El presupuesto está hecho con fórmulas vivas separando software, hardware, directos e indirectos y ligado a los nodos del diagrama. El desarrollo suma **340 horas PERT** (`$15.820.000`), más licencias, hardware de las 2 sedes (`$4.640.000`), nube, indirectos y soporte da un subtotal base de **`$29.598.400`**.  
> La **contingencia de `$2.540.000` (`8,58 %`)** sale exactamente de sumar los valores esperados de los 5 riesgos cubiertos (`R1` a `R5`). Aplicamos **margen del 15 % sobre el precio** (`= Costo / (1 - 0,15)`) y el **IVA del 19 % al final**: la versión 1.0 queda en **`$44.993.760 COP`** Año 1, más de 25 millones por debajo del tope de `$70.000.000`.»

### Diapositiva 10 · Cronograma EDT y Riesgos (7:15 – 7:55)
> «El proyecto dura **10 semanas** organizadas en **12 tareas EDT** con ruta crítica única (`T1→T2→T5→T6→T7→T9→T11→T12`). La compra de equipos y el aprovisionamiento del VPS tienen 4 semanas de holgura en paralelo para no atrasar el código. Controlamos 6 riesgos cuantificados: migración 3FN, caída de red, cambio de tarifas, seguridad web, despacho de hardware y adopción en Sede Norte.»

### Diapositiva 11 · Negociación, Acta y Versión 1.1 (7:55 – 8:50)
> «Para validar con la contraparte declaramos objetivo, posición mínima y **MAAN** (si exigían funciones fuera de alcance al mismo precio, pasaríamos a software core sin hardware o a Fase V2). En el acta del **4 de diciembre** registramos 4 sugerencias: **aceptamos** bajar el RPO de `24 h` a `6 h` (`+$640k` base) y bajar la respuesta del tablero de `1.500 ms` a `1.000 ms` (`+$220k`); **negociamos** `+4 h` de capacitación nocturna sin mover las 10 semanas (`+$220k`); y **rechazamos técnicamente** incluir pasarela Stripe y biometría en V1 porque subiría ~$18,5M y +6 semanas, dejándolo para V2.  
> Así la **Propuesta v1.1** cierra en **`$46.505.760 COP` (IVA incluido)** con ANS medibles y $23,4 millones libres bajo el tope.»

### Diapositiva 12 · Cierre (8:50 – 9:15)
> «En conclusión, PowerTrack V1 es técnica, jurídica y financieramente viable para las dos sedes de IronForge Gym, cumple al 100 % la Variante B y protege tanto la inversión del cliente como la calidad de ingeniería. Quedo atento a sus preguntas.»

---

## Parte 2 · Respuestas Relámpago para la Verificación Oral (3 Minutos)

| Pregunta típica del instructor | Qué responder directo y dónde señalar |
|---|---|
| **¿De dónde salió `$15.820.000` o qué pasa si sube una tarifa?** | «Sale de `Esfuerzo_Talento` en `06-estimacion-economica-preliminar.xlsx`: 10 módulos estimados por PERT `=(O+4M+P)/6` que suman `340` horas. Si cambia la tarifa o las horas, toda la hoja 12/36 meses y el presupuesto B2 se recalculan solos porque están enlazados con fórmulas.» |
| **¿Cómo calculó la contingencia y por qué dio `8,58 %`?** | «En `Parametros_y_Riesgos` de `02-presupuesto-powertrack.xlsx`: multipliqué Probabilidad × Impacto en 6 riesgos y sumé solo los 5 que decidimos cubrir con reserva (`R1` a `R5` = `$2.540.000`), lo que equivale al `8,58 %` del subtotal (`$29.598.400`), sin forzar porcentajes.» |
| **¿Cómo calculó el margen del 15 % y dónde aplicó el IVA?** | «Usé margen sobre el precio con la fórmula `= Costo / (1 - 0,15)`, que no es lo mismo que recargo (`× 1,15`). Y según el Anexo D, el IVA del `19 %` se aplica al final sobre el precio de venta ya con contingencia.» |
| **¿Por qué MariaDB (GPLv2) no contagia su licencia propietaria?** | «Porque MariaDB corre como demonio independiente en `127.0.0.1:3306` y PHP se conecta por TCP usando `mysqli/mysqlnd` bajo `PHP License 3.01`. No enlazamos código GPLv2 dentro de nuestros scripts.» |
| **¿Por qué descartó los equipos reacondicionados o a Hetzner?** | «Hetzner está en Europa (~175 ms RTT) y afecta la meta de `<= 200 ms` frente a DigitalOcean US-East (~70 ms). Y el PC reacondicionado solo trae 3–6 meses de garantía: su TCO a 36 meses sube a `$5.420.000` por mantenimientos vs `$5.080.000` del Lenovo nuevo.» |
| **¿Qué sugerencia rechazó en el acta y por qué?** | «Rechacé `S4` (pasarela de pagos automática con webhooks y torniquetes biométricos en V1) porque rompe el alcance congelado V1, exige PCI-DSS y hardware adicional (`+$18,5M` y `+6 semanas`), proponiéndolo como Fase V2.» |
