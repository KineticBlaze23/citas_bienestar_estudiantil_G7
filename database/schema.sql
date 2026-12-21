-- ============================================================================
-- Sistema de Gestion de Citas en Bienestar Estudiantil - Grupo 7
-- Escuela Politecnica Nacional - ICCD512 - Periodo 2026-B
-- Archivo: database/schema.sql
-- Motor: MySQL 8.0 
-- Descripcion: Definicion del esquema relacional base (8 tablas) con
--              restricciones de integridad, control anti-cruce e indices.
--              Excluye historia clinica electronica conforme al alcance MVP.
-- ============================================================================

-- 1. Tabla de roles del sistema 
-- Almacena los perfiles de acceso permitidos: Estudiante, Especialista y Gestor.
CREATE TABLE roles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(30) NOT NULL UNIQUE,
    descripcion VARCHAR(150) NOT NULL,
    CONSTRAINT chk_roles_nombre CHECK (nombre IN ('Estudiante', 'Especialista', 'Gestor'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2. Tabla de usuarios
-- Centraliza credenciales de autenticacion, identificacion y estado de cuenta.
CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    rol_id INT NOT NULL,
    identificacion VARCHAR(20) NOT NULL UNIQUE,
    nombres VARCHAR(80) NOT NULL,
    apellidos VARCHAR(80) NOT NULL,
    correo VARCHAR(120) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    creado_en DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_usuarios_rol FOREIGN KEY (rol_id)
        REFERENCES roles (id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3. Tabla de estudiantes
-- Extiende la informacion academica basica de los usuarios con rol Estudiante.
CREATE TABLE estudiantes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL UNIQUE,
    codigo_unico VARCHAR(20) NOT NULL UNIQUE,
    carrera VARCHAR(100) NOT NULL,
    semestre SMALLINT NOT NULL,
    telefono VARCHAR(20) NULL,
    CONSTRAINT chk_estudiantes_semestre CHECK (semestre BETWEEN 1 AND 12),
    CONSTRAINT fk_estudiantes_usuario FOREIGN KEY (usuario_id)
        REFERENCES usuarios (id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 4. Tabla de especialistas
-- Registra a los profesionales de Bienestar Estudiantil y su area de atencion.
CREATE TABLE especialistas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL UNIQUE,
    area_atencion VARCHAR(30) NOT NULL,
    registro_profesional VARCHAR(50) NOT NULL UNIQUE,
    consultorio VARCHAR(30) NOT NULL,
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT chk_especialistas_area CHECK (
        area_atencion IN ('Medicina General', 'Odontología', 'Psicología')
    ),
    CONSTRAINT fk_especialistas_usuario FOREIGN KEY (usuario_id)
        REFERENCES usuarios (id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 5. Tabla de horarios
-- Define las franjas horarias de disponibilidad por cada especialista.
CREATE TABLE horarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    especialista_id INT NOT NULL,
    fecha DATE NOT NULL,
    hora_inicio TIME NOT NULL,
    hora_fin TIME NOT NULL,
    disponible BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT chk_horarios_rango CHECK (hora_fin > hora_inicio),
    CONSTRAINT uq_horarios_especialista_bloque UNIQUE (especialista_id, fecha, hora_inicio, hora_fin),
    CONSTRAINT fk_horarios_especialista FOREIGN KEY (especialista_id)
        REFERENCES especialistas (id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 6. Tabla de citas
-- Gestiona las reservas de citas entre estudiantes y especialistas sin datos clinicos.
-- Incluye columnas generadas para garantizar unicidad anti-cruce en citas activas.
CREATE TABLE citas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    estudiante_id INT NOT NULL,
    especialista_id INT NOT NULL,
    horario_id INT NOT NULL,
    estado VARCHAR(20) NOT NULL DEFAULT 'Pendiente',
    motivo_general VARCHAR(200) NULL,
    creado_en DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    horario_activo_especialista INT GENERATED ALWAYS AS (
        CASE WHEN estado IN ('Pendiente', 'Aprobada') THEN horario_id ELSE NULL END
    ) STORED,
    estudiante_activo_horario INT GENERATED ALWAYS AS (
        CASE WHEN estado IN ('Pendiente', 'Aprobada') THEN estudiante_id ELSE NULL END
    ) STORED,
    CONSTRAINT chk_citas_estado CHECK (
        estado IN ('Pendiente', 'Aprobada', 'Finalizada', 'Cancelada')
    ),
    CONSTRAINT uq_citas_especialista_horario_activo UNIQUE (especialista_id, horario_activo_especialista),
    CONSTRAINT uq_citas_estudiante_horario_activo UNIQUE (horario_id, estudiante_activo_horario),
    CONSTRAINT fk_citas_estudiante FOREIGN KEY (estudiante_id)
        REFERENCES estudiantes (id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_citas_especialista FOREIGN KEY (especialista_id)
        REFERENCES especialistas (id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_citas_horario FOREIGN KEY (horario_id)
        REFERENCES horarios (id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 7. Tabla de historial
-- Registra la trazabilidad administrativa de cambios de estado de cada cita.
CREATE TABLE historial (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cita_id INT NOT NULL,
    usuario_id INT NOT NULL,
    estado_anterior VARCHAR(20) NULL,
    estado_nuevo VARCHAR(20) NOT NULL,
    observacion_administrativa VARCHAR(255) NULL,
    fecha_cambio DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_historial_estado_anterior CHECK (
        estado_anterior IS NULL OR estado_anterior IN ('Pendiente', 'Aprobada', 'Finalizada', 'Cancelada')
    ),
    CONSTRAINT chk_historial_estado_nuevo CHECK (
        estado_nuevo IN ('Pendiente', 'Aprobada', 'Finalizada', 'Cancelada')
    ),
    CONSTRAINT fk_historial_cita FOREIGN KEY (cita_id)
        REFERENCES citas (id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_historial_usuario FOREIGN KEY (usuario_id)
        REFERENCES usuarios (id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 8. Tabla de auditoria
-- Registra las acciones relevantes ejecutadas en el sistema para control y trazabilidad.
CREATE TABLE auditoria (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NULL,
    accion VARCHAR(80) NOT NULL,
    tabla_afectada VARCHAR(50) NOT NULL,
    registro_id INT NULL,
    detalle VARCHAR(255) NULL,
    fecha_evento DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_auditoria_usuario FOREIGN KEY (usuario_id)
        REFERENCES usuarios (id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- Indices de busqueda frecuente
-- ============================================================================

CREATE INDEX idx_usuarios_rol_id ON usuarios (rol_id);
CREATE INDEX idx_usuarios_correo ON usuarios (correo);
CREATE INDEX idx_usuarios_identificacion ON usuarios (identificacion);

CREATE INDEX idx_especialistas_area_atencion ON especialistas (area_atencion);

CREATE INDEX idx_horarios_especialista_fecha ON horarios (especialista_id, fecha);
CREATE INDEX idx_horarios_fecha ON horarios (fecha);

CREATE INDEX idx_citas_estudiante_id ON citas (estudiante_id);
CREATE INDEX idx_citas_especialista_id ON citas (especialista_id);
CREATE INDEX idx_citas_horario_id ON citas (horario_id);
CREATE INDEX idx_citas_estado ON citas (estado);
CREATE INDEX idx_citas_creado_en ON citas (creado_en);

CREATE INDEX idx_historial_cita_id ON historial (cita_id);
CREATE INDEX idx_historial_fecha_cambio ON historial (fecha_cambio);

CREATE INDEX idx_auditoria_usuario_id ON auditoria (usuario_id);
CREATE INDEX idx_auditoria_fecha_evento ON auditoria (fecha_evento);
