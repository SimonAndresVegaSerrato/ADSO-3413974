# Vista de Despliegue del Software (A6) · PowerTrack V1

> **Programa:** Tecnología en Análisis y Desarrollo de Software (ADSO) — Ficha 3413974  
> **Fase:** 02-Planeación · **Actividad:** 06-architecture  
> **Producto:** G2-P1 — Artefactos de diseño de la solución  
> **Caso de Estudio:** POWERTRACK V1 (SIGGS / IronForge Gym)  
> **Criterio de Evaluación:** Criterio 6 de `Rubricas_G2.md` (RAP 593103)

---

## 1. Topología Física y Condiciones de Implantación

La vista de despliegue representa la asignación física de los artefactos de software sobre los nodos de hardware y entornos de ejecución que sustentan la operación de **PowerTrack V1**. La infraestructura está configurada para garantizar disponibilidad del 99.5 % durante la jornada del gimnasio, aislamiento perimetral de la base de datos y cifrado obligatorio de datos en tránsito.

---

## 2. Diagrama de Despliegue en Notación Mermaid

```mermaid
flowchart LR
    subgraph NODO_CLIENTE [«device»\nNodo Cliente: Dispositivo de Usuario]
        NAV[«execution environment»\nNavegador Web Moderno]
        subgraph ART_CLIENTE [Artefactos en Cliente]
            SPA[Vistas Renderizadas HTML5]
            CSS[Hojas de Estilo CSS3]
            JS[Scripts de Validación JS]
        end
        NAV --- ART_CLIENTE
    end

    subgraph NODO_APP [«device»\nNodo Servidor Web y de Aplicaciones]
        SRV_WEB[«execution environment»\nApache 2.4 Web Server + mod_ssl]
        SRV_PHP[«execution environment»\nPHP 8.2+ Runtime Engine]
        subgraph ART_APP [Artefactos de Aplicación]
            MONOLITO[Monolito Modular PowerTrack V1\n(src/, php/, vendor/)]
            AUTOLOAD[Autocargador PSR-4]
            CORE_SEC[Core: AuthGuard, CsrfManager]
            CONN_POOL[DatabaseConnection Singleton]
        end
        SRV_WEB --- SRV_PHP
        SRV_PHP --- ART_APP
    end

    subgraph NODO_DB [«device»\nNodo Servidor de Base de Datos]
        SRV_SQL[«execution environment»\nMotor MariaDB 10.4+ / InnoDB]
        subgraph ART_DB [Artefactos de Persistencia]
            DB_SCHEMA[(Base de Datos: ironforge_gym)]
            IBD_FILES[Archivos de Tablas .ibd]
            REDO_LOG[Logs Transaccionales ACID]
            BACKUP[Script de Respaldo Diario cron]
        end
        SRV_SQL --- ART_DB
    end

    %% Enlaces y Protocolos
    NODO_CLIENTE -- "HTTPS (TLS 1.3)\nPuerto TCP 443\n[Cifrado de Extremo a Extremo]" --> NODO_APP
    NODO_APP -- "TCP / IP Interno\nPuerto 3306 (bind: 127.0.0.1)\n[Sin exposición pública]" --> NODO_DB
```

---

## 3. Matriz de Nodos, Artefactos, Protocolos y Decisiones RNF

| Nodo | Entorno de Ejecución | Artefactos Alojados | Protocolo y Puerto | Decisión Arquitectónica frente a RNF |
|---|---|---|---|---|
| **Nodo 1: Cliente** | Dispositivo móvil o PC de escritorio con navegador (Chrome, Edge, Firefox, Safari) | Vistas HTML5 responsivas, estilos CSS, assets gráficos locales, cookies de sesión segura (`PHPSESSID` con flags `HttpOnly; Secure; SameSite=Lax`). | **HTTPS (TLS 1.3) sobre puerto TCP 443** hacia el Servidor de Aplicaciones. | **Responde a RNF-06 (Seguridad en Tránsito):** Cifra el 100 % del tráfico entre el socio y el gimnasio, evitando ataques de intercepción de credenciales (*Man-in-the-Middle*) en la red Wi-Fi del gimnasio. |
| **Nodo 2: Servidor de Aplicación** | Servidor XAMPP / Linux Debian con Apache 2.4 y PHP 8.2+ | Módulos de aplicación (`src/Modules/`), entidades de dominio (`src/Domain/`), repositorios (`src/Repositories/`), Core de seguridad (`src/Core/`), certificado SSL/TLS. | Escucha entrante: **TCP 443 (HTTPS)**.<br>Saliente hacia datos: **TCP 3306**. | **Responde a RNF-02 (Rendimiento) y RNF-05 (Modularidad):** Opcache habilitado en PHP para acelerar la ejecución en memoria; centralización del acceso en `DatabaseConnection` bajo patrón Singleton. |
| **Nodo 3: Servidor de Base de Datos** | Servidor MariaDB 10.4+ con motor transaccional InnoDB | Base de datos `ironforge_gym`, tablas relacionales, índices B-Tree, registros *redo/undo log*, tareas de backup programadas. | **TCP sobre puerto 3306** exclusivo para red local interna (`bind-address = 127.0.0.1`). | **Responde a RNF-03 (Integridad ACID) y RNF-06 (Seguridad de Red):** La base de datos no tiene IP pública; se rechaza cualquier intento de conexión que no provenga de la dirección local de la aplicación. |

---

## 4. Estrategia de Continuidad Operativa y Respaldos

Para dar cumplimiento a la disponibilidad exigida por **RNF-04**:
1. **Respaldos Automatizados (Backup Diario):** Tarea programada (`mysqldump` nocturno a las 11:30 p. m.) que genera un archivo SQL comprimido con timestamp en un directorio protegido independiente del servidor web.
2. **Procedimiento de Restauración:** Documentado y ensayado mediante script de recuperación que reconstituye la base de datos `ironforge_gym` en menos de 10 minutos ante fallos de hardware.
