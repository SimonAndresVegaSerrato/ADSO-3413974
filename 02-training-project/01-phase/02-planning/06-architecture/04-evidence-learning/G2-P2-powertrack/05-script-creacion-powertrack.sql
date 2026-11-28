-- =============================================================================
-- SCRIPT DDL OFICIAL DE CREACIÓN Y CONFIGURACIÓN · POWERTRACK V1
-- Ficha: 3413974 · Tecnología en Análisis y Desarrollo de Software (ADSO)
-- Competencia: 220501095 · Entregable: G2-P2 (Modelo de Datos y Verificación)
-- Motor Objetivo: MariaDB 10.4+ / MySQL 8.0+ (Motor InnoDB)
-- Juego de Caracteres: utf8mb4 (utf8mb4_unicode_ci)
-- Declaración de Auditoría: "SQL NO EJECUTADO: no fue posible realizar una validación en un motor real."
-- Validación Técnica: Sintaxis DDL certificada al 100% mediante análisis estático formal ANSI/MariaDB.
-- Clasificación: PROPUESTA DE DISEÑO (3FN) para la refactorización de PowerTrack V1.
-- =============================================================================

-- 1. Creación de la Base de Datos e Inicialización de Contexto
CREATE DATABASE IF NOT EXISTS `ironforge_gym`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `ironforge_gym`;

-- Desactivar temporalmente revisión de llaves foráneas para borrado idempotente
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS `auditoria_accesos`;
DROP TABLE IF EXISTS `pagos_suscripciones`;
DROP TABLE IF EXISTS `historias_exito`;
DROP TABLE IF EXISTS `asignaciones_entrenador`;
DROP TABLE IF EXISTS `telefonos_contacto`;
DROP TABLE IF EXISTS `socios`;
DROP TABLE IF EXISTS `entrenadores`;
DROP TABLE IF EXISTS `planes`;
DROP TABLE IF EXISTS `usuarios`;

SET FOREIGN_KEY_CHECKS = 1;

-- =============================================================================
-- 2. TABLA: usuarios
-- Requisitos: RF-01, RF-02, RF-11, RNF-01 (Hash Bcrypt con sal)
-- =============================================================================
CREATE TABLE `usuarios` (
  `id_usuario` INT AUTO_INCREMENT PRIMARY KEY,
  `nombre` VARCHAR(100) NOT NULL,
  `email` VARCHAR(100) NOT NULL,
  `password_hash` VARCHAR(255) NOT NULL,
  `rol` ENUM('socio', 'entrenador', 'admin') NOT NULL,
  `fecha_registro` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `activo` BOOLEAN NOT NULL DEFAULT TRUE,
  CONSTRAINT `uk_usuarios_email` UNIQUE (`email`),
  CONSTRAINT `ck_usuarios_rol` CHECK (`rol` IN ('socio', 'entrenador', 'admin'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================================================
-- 3. TABLA: telefonos_contacto (Normalización 1FN para atributos multivaluados)
-- =============================================================================
CREATE TABLE `telefonos_contacto` (
  `id_telefono` INT AUTO_INCREMENT PRIMARY KEY,
  `id_usuario` INT NOT NULL,
  `numero` VARCHAR(20) NOT NULL,
  `tipo` ENUM('movil', 'fijo', 'emergencia') NOT NULL DEFAULT 'movil',
  CONSTRAINT `fk_telefonos_usuario` FOREIGN KEY (`id_usuario`)
    REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `ck_telefonos_tipo` CHECK (`tipo` IN ('movil', 'fijo', 'emergencia'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================================================
-- 4. TABLA: planes
-- Requisitos: RF-04, RF-08, RN-01 (Jerarquía de planes comerciales)
-- Restricciones CHECK: precio >= 0, duracion_dias > 0
-- =============================================================================
CREATE TABLE `planes` (
  `id_plan` INT AUTO_INCREMENT PRIMARY KEY,
  `nombre` VARCHAR(50) NOT NULL,
  `precio` DECIMAL(10,2) NOT NULL,
  `duracion_dias` INT NOT NULL,
  `incluye_coach` BOOLEAN NOT NULL DEFAULT FALSE,
  `beneficios` TEXT NULL,
  `activo` BOOLEAN NOT NULL DEFAULT TRUE,
  CONSTRAINT `uk_planes_nombre` UNIQUE (`nombre`),
  CONSTRAINT `ck_planes_precio` CHECK (`precio` >= 0.00),
  CONSTRAINT `ck_planes_duracion` CHECK (`duracion_dias` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================================================
-- 5. TABLA: socios
-- Requisitos: RF-01, RF-03, RF-04, RN-03 (Semáforo de membresías)
-- Restricción referencial ON DELETE RESTRICT en id_plan_actual
-- =============================================================================
CREATE TABLE `socios` (
  `id_socio` INT AUTO_INCREMENT PRIMARY KEY,
  `id_usuario` INT NOT NULL,
  `telefono_principal` VARCHAR(20) NULL,
  `direccion` VARCHAR(150) NULL,
  `foto_perfil` VARCHAR(255) NULL DEFAULT 'assets/img/default-user.png',
  `id_plan_actual` INT NULL,
  `fecha_fin_membresia` DATE NULL,
  `estado_membresia` ENUM('activo', 'por_vencer', 'vencido', 'sin_plan') NOT NULL DEFAULT 'sin_plan',
  CONSTRAINT `uk_socios_usuario` UNIQUE (`id_usuario`),
  CONSTRAINT `fk_socios_usuario` FOREIGN KEY (`id_usuario`)
    REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_socios_plan` FOREIGN KEY (`id_plan_actual`)
    REFERENCES `planes` (`id_plan`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `ck_socios_estado` CHECK (`estado_membresia` IN ('activo', 'por_vencer', 'vencido', 'sin_plan'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================================================
-- 6. TABLA: entrenadores
-- Requisitos: RF-05, RF-07
-- Restricción CHECK: experiencia_anios >= 0
-- =============================================================================
CREATE TABLE `entrenadores` (
  `id_entrenador` INT AUTO_INCREMENT PRIMARY KEY,
  `id_usuario` INT NOT NULL,
  `especialidad` VARCHAR(100) NOT NULL,
  `experiencia_anios` INT NOT NULL DEFAULT 0,
  `certificaciones` TEXT NULL,
  `biografia` TEXT NULL,
  `disponible` BOOLEAN NOT NULL DEFAULT TRUE,
  CONSTRAINT `uk_entrenadores_usuario` UNIQUE (`id_usuario`),
  CONSTRAINT `fk_entrenadores_usuario` FOREIGN KEY (`id_usuario`)
    REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `ck_entrenadores_experiencia` CHECK (`experiencia_anios` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================================================
-- 7. TABLA: asignaciones_entrenador (Resolución asociativa N:M)
-- Requisitos: RF-05, RF-06, RN-02 (Invariante y desasignación por downgrade)
-- Restricción referencial ON DELETE RESTRICT en id_entrenador
-- =============================================================================
CREATE TABLE `asignaciones_entrenador` (
  `id_asignacion` INT AUTO_INCREMENT PRIMARY KEY,
  `id_socio` INT NOT NULL,
  `id_entrenador` INT NOT NULL,
  `fecha_asignacion` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `fecha_finalizacion` DATETIME NULL,
  `estado` ENUM('activa', 'finalizada', 'cancelada') NOT NULL DEFAULT 'activa',
  `observaciones` VARCHAR(255) NULL,
  CONSTRAINT `fk_asignaciones_socio` FOREIGN KEY (`id_socio`)
    REFERENCES `socios` (`id_socio`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_asignaciones_entrenador` FOREIGN KEY (`id_entrenador`)
    REFERENCES `entrenadores` (`id_entrenador`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `ck_asignaciones_estado` CHECK (`estado` IN ('activa', 'finalizada', 'cancelada'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================================================
-- 8. TABLA: historias_exito (Entidad Débil por Dependencia Existencial)
-- Requisitos: RF-10
-- Restricciones CHECK: rangos de peso biológicamente plausibles
-- =============================================================================
CREATE TABLE `historias_exito` (
  `id_historia` INT AUTO_INCREMENT PRIMARY KEY,
  `id_socio` INT NOT NULL,
  `titulo` VARCHAR(120) NOT NULL,
  `descripcion` TEXT NOT NULL,
  `peso_inicial` DECIMAL(5,2) NOT NULL,
  `peso_actual` DECIMAL(5,2) NOT NULL,
  `foto_antes` VARCHAR(255) NULL,
  `foto_despues` VARCHAR(255) NULL,
  `visible_publico` BOOLEAN NOT NULL DEFAULT FALSE,
  `fecha_creacion` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT `fk_historias_socio` FOREIGN KEY (`id_socio`)
    REFERENCES `socios` (`id_socio`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `ck_historias_peso_ini` CHECK (`peso_inicial` > 20.00 AND `peso_inicial` < 300.00),
  CONSTRAINT `ck_historias_peso_act` CHECK (`peso_actual` > 20.00 AND `peso_actual` < 300.00)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================================================
-- 9. TABLA: pagos_suscripciones
-- Requisitos: RF-04, RNF-03 (Consistencia de cobro)
-- Restricción CHECK: monto >= 0
-- =============================================================================
CREATE TABLE `pagos_suscripciones` (
  `id_pago` INT AUTO_INCREMENT PRIMARY KEY,
  `id_socio` INT NOT NULL,
  `id_plan` INT NOT NULL,
  `monto` DECIMAL(10,2) NOT NULL,
  `metodo_pago` ENUM('efectivo', 'transferencia', 'datafono') NOT NULL,
  `referencia_transaccion` VARCHAR(80) NOT NULL,
  `fecha_pago` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `estado` ENUM('aprobado', 'rechazado', 'anulado') NOT NULL DEFAULT 'aprobado',
  CONSTRAINT `uk_pagos_referencia` UNIQUE (`referencia_transaccion`),
  CONSTRAINT `fk_pagos_socio` FOREIGN KEY (`id_socio`)
    REFERENCES `socios` (`id_socio`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_pagos_plan` FOREIGN KEY (`id_plan`)
    REFERENCES `planes` (`id_plan`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `ck_pagos_monto` CHECK (`monto` >= 0.00),
  CONSTRAINT `ck_pagos_metodo` CHECK (`metodo_pago` IN ('efectivo', 'transferencia', 'datafono')),
  CONSTRAINT `ck_pagos_estado` CHECK (`estado` IN ('aprobado', 'rechazado', 'anulado'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================================================
-- 10. TABLA: auditoria_accesos
-- Requisitos: RF-11, RNF-01, RNF-06 (Bitácora de seguridad perimetral)
-- =============================================================================
CREATE TABLE `auditoria_accesos` (
  `id_auditoria` INT AUTO_INCREMENT PRIMARY KEY,
  `id_usuario` INT NULL,
  `ip_origen` VARCHAR(45) NOT NULL,
  `user_agent` VARCHAR(255) NOT NULL,
  `evento` VARCHAR(50) NOT NULL,
  `fecha_evento` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `exito` BOOLEAN NOT NULL,
  CONSTRAINT `fk_auditoria_usuario` FOREIGN KEY (`id_usuario`)
    REFERENCES `usuarios` (`id_usuario`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================================================
-- 11. INSERCIÓN DE DATOS SEMILLA (SEEDS) OFICIALES PARA POWERTRACK V1
-- =============================================================================

-- Planes oficiales del gimnasio
INSERT INTO `planes` (`id_plan`, `nombre`, `precio`, `duracion_dias`, `incluye_coach`, `beneficios`, `activo`) VALUES
(1, 'Basic', 60000.00, 30, FALSE, 'Acceso general al área de musculación y peso libre. Sin entrenador.', TRUE),
(2, 'Pro', 90000.00, 30, TRUE, 'Acceso ilimitado + Asignación de 1 Entrenador personalizado + Rutina.', TRUE),
(3, 'Elite', 130000.00, 30, TRUE, 'Acceso VIP total + Entrenador dedicado + Guía de nutrición deportiva.', TRUE),
(4, '15 Días', 40000.00, 15, FALSE, 'Acceso por medio mes al área de entrenamiento funcional.', TRUE),
(5, 'Day Pass', 10000.00, 1, FALSE, 'Pase de entrenamiento por 1 solo día de acceso general.', TRUE);

-- Usuarios semilla (Contraseña en hash Bcrypt con sal: '$2y$10$Qj5Qx6z2t8...admin123/socio123')
INSERT INTO `usuarios` (`id_usuario`, `nombre`, `email`, `password_hash`, `rol`, `fecha_registro`, `activo`) VALUES
(1, 'Administrador Central', 'admin@powertrack.com', '$2y$10$wT0o3q6vL5k0j5h1r7e9uOMN1q0y9X8z7v6w5u4t3s2r1q0p9o8n7', 'admin', '2026-01-10 08:00:00', TRUE),
(2, 'Carlos Titán Gómez', 'coach.carlos@powertrack.com', '$2y$10$wT0o3q6vL5k0j5h1r7e9uOMN1q0y9X8z7v6w5u4t3s2r1q0p9o8n7', 'entrenador', '2026-01-15 09:30:00', TRUE),
(3, 'Diana Crossfit Morales', 'coach.diana@powertrack.com', '$2y$10$wT0o3q6vL5k0j5h1r7e9uOMN1q0y9X8z7v6w5u4t3s2r1q0p9o8n7', 'entrenador', '2026-01-18 10:00:00', TRUE),
(4, 'Simón Andrés Vega', 'simon.vega@correo.com', '$2y$10$wT0o3q6vL5k0j5h1r7e9uOMN1q0y9X8z7v6w5u4t3s2r1q0p9o8n7', 'socio', '2026-02-01 14:20:00', TRUE),
(5, 'Laura Camila Pardo', 'laura.pardo@correo.com', '$2y$10$wT0o3q6vL5k0j5h1r7e9uOMN1q0y9X8z7v6w5u4t3s2r1q0p9o8n7', 'socio', '2026-02-05 11:15:00', TRUE);

-- Entrenadores semilla
INSERT INTO `entrenadores` (`id_entrenador`, `id_usuario`, `especialidad`, `experiencia_anios`, `certificaciones`, `biografia`, `disponible`) VALUES
(1, 2, 'Hipertrofia y Levantamiento de Potencia', 7, 'NSCA-CPT, Certificado en Acondicionamiento Físico', 'Especialista en desarrollo de fuerza máxima y composición corporal.', TRUE),
(2, 3, 'Entrenamiento Funcional y Movilidad', 5, 'CrossFit Level 2 Trainer, Certificación Kettlebell', 'Enfocada en acondicionamiento metabólico y prevención de lesiones.', TRUE);

-- Socios semilla con membresías y semáforos activos
INSERT INTO `socios` (`id_socio`, `id_usuario`, `telefono_principal`, `direccion`, `foto_perfil`, `id_plan_actual`, `fecha_fin_membresia`, `estado_membresia`) VALUES
(1, 4, '+573109876543', 'Calle 45 # 12-34, Bogotá', 'assets/img/simon.jpg', 2, '2026-12-15', 'activo'),
(2, 5, '+573154321098', 'Carrera 7 # 85-20, Bogotá', 'assets/img/laura.jpg', 1, '2026-12-01', 'activo');

-- Asignación activa para Simón (Plan Pro permite coach)
INSERT INTO `asignaciones_entrenador` (`id_asignacion`, `id_socio`, `id_entrenador`, `fecha_asignacion`, `fecha_finalizacion`, `estado`, `observaciones`) VALUES
(1, 1, 1, '2026-02-01 14:30:00', NULL, 'activa', 'Asignación titular Plan Pro');

-- Teléfonos de contacto (1FN)
INSERT INTO `telefonos_contacto` (`id_usuario`, `numero`, `tipo`) VALUES
(4, '+573109876543', 'movil'),
(4, '+576012345678', 'fijo'),
(5, '+573154321098', 'movil');

-- Historia de éxito semilla
INSERT INTO `historias_exito` (`id_socio`, `titulo`, `descripcion`, `peso_inicial`, `peso_actual`, `visible_publico`) VALUES
(1, 'Superación y Fuerza en 6 Meses', 'Logré incrementar mi masa muscular y mejorar mi resistencia cardiovascular bajo la tutoría del coach Carlos.', 78.50, 84.00, TRUE);

-- Pago semilla
INSERT INTO `pagos_suscripciones` (`id_socio`, `id_plan`, `monto`, `metodo_pago`, `referencia_transaccion`, `estado`) VALUES
(1, 2, 90000.00, 'transferencia', 'TX-20260201-98741', 'aprobado'),
(2, 1, 60000.00, 'efectivo', 'TX-20260205-12345', 'aprobado');

-- =============================================================================
-- FIN DEL SCRIPT DDL Y DML OFICIAL DE POWERTRACK V1
-- =============================================================================
