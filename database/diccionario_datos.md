# Diccionario de Datos — Sistema de Gestión de Citas en Bienestar Estudiantil

**Proyecto:** Grupo 7 — ICCD512 Ingeniería de Software I (EPN, 2026-B)  
**Motor de Base de Datos:** MySQL 8.0   
**Fuente de verdad:** `database/schema.sql`  
**Alcance:** 8 tablas relacionales. Excluye historia clínica electrónica conforme al MVP.

## 1. Tabla `roles`
Almacena los perfiles de acceso permitidos en el sistema.

| Columna | Tipo | Clave | Nulo | Restricciones / Descripción |
| :--- | :--- | :--- | :--- | :--- |
| `id` | `INT AUTO_INCREMENT` | PK | NO | Identificador único del rol. |
| `nombre` | `VARCHAR(30)` | UQ | NO | `CHECK (nombre IN ('Estudiante', 'Especialista', 'Gestor'))`. |
| `descripcion` | `VARCHAR(150)` | — | NO | Descripción funcional del perfil. |

## 2. Tabla `usuarios`
Centraliza credenciales de autenticación, identificación y estado de cuenta.

| Columna | Tipo | Clave | Nulo | Restricciones / Descripción |
| :--- | :--- | :--- | :--- | :--- |
| `id` | `INT AUTO_INCREMENT` | PK | NO | Identificador único del usuario. |
| `rol_id` | `INT` | FK | NO | Referencia a `roles(id)` (`ON UPDATE CASCADE`, `ON DELETE RESTRICT`). |
| `identificacion` | `VARCHAR(20)` | UQ | NO | Cédula o documento de identificación. |
| `nombres` | `VARCHAR(80)` | — | NO | Nombres del usuario. |
| `apellidos` | `VARCHAR(80)` | — | NO | Apellidos del usuario. |
| `correo` | `VARCHAR(120)` | UQ | NO | Correo electrónico único. |
| `password_hash` | `VARCHAR(255)` | — | NO | Hash criptográfico de contraseña (nunca texto plano). |
| `activo` | `BOOLEAN` | — | NO | `DEFAULT TRUE`. |
| `creado_en` | `DATETIME` | — | NO | `DEFAULT CURRENT_TIMESTAMP`. |

## 3. Tabla `estudiantes`
Extiende la información académica básica de los usuarios con rol `Estudiante`.

| Columna | Tipo | Clave | Nulo | Restricciones / Descripción |
| :--- | :--- | :--- | :--- | :--- |
| `id` | `INT AUTO_INCREMENT` | PK | NO | Identificador único del estudiante. |
| `usuario_id` | `INT` | FK, UQ | NO | Referencia 1:1 a `usuarios(id)` (`ON UPDATE CASCADE`, `ON DELETE CASCADE`). |
| `codigo_unico` | `VARCHAR(20)` | UQ | NO | Código único institucional del estudiante. |
| `carrera` | `VARCHAR(100)` | — | NO | Carrera que cursa. |
| `semestre` | `SMALLINT` | — | NO | `CHECK (semestre BETWEEN 1 AND 12)`. |
| `telefono` | `VARCHAR(20)` | — | SÍ | Teléfono de contacto opcional. |

## 4. Tabla `especialistas`
Registra a los profesionales de Bienestar Estudiantil y su área de atención.

| Columna | Tipo | Clave | Nulo | Restricciones / Descripción |
| :--- | :--- | :--- | :--- | :--- |
| `id` | `INT AUTO_INCREMENT` | PK | NO | Identificador único del especialista. |
| `usuario_id` | `INT` | FK, UQ | NO | Referencia 1:1 a `usuarios(id)` (`ON UPDATE CASCADE`, `ON DELETE CASCADE`). |
| `area_atencion` | `VARCHAR(30)` | — | NO | `CHECK IN ('Medicina General', 'Odontología', 'Psicología')`. |
| `registro_profesional` | `VARCHAR(50)` | UQ | NO | Número de registro profesional. |
| `consultorio` | `VARCHAR(30)` | — | NO | Consultorio o sala asignada. |
| `activo` | `BOOLEAN` | — | NO | `DEFAULT TRUE`. |

## 5. Tabla `horarios`
Define las franjas horarias de disponibilidad por cada especialista.

| Columna | Tipo | Clave | Nulo | Restricciones / Descripción |
| :--- | :--- | :--- | :--- | :--- |
| `id` | `INT AUTO_INCREMENT` | PK | NO | Identificador único de la franja horaria. |
| `especialista_id` | `INT` | FK, UQ* | NO | Referencia a `especialistas(id)` (`ON DELETE CASCADE`). |
| `fecha` | `DATE` | UQ* | NO | Fecha del bloque de atención. |
| `hora_inicio` | `TIME` | UQ* | NO | Hora de inicio de la franja. |
| `hora_fin` | `TIME` | UQ* | NO | Hora de fin (`CHECK (hora_fin > hora_inicio)`). |
| `disponible` | `BOOLEAN` | — | NO | `DEFAULT TRUE`. Indica si la franja está libre. |

*\*`UQ`: `uq_horarios_especialista_bloque (especialista_id, fecha, hora_inicio, hora_fin)`.*

## 6. Tabla `citas`
Gestiona las reservas de citas entre estudiantes y especialistas sin datos clínicos.

| Columna | Tipo | Clave | Nulo | Restricciones / Descripción |
| :--- | :--- | :--- | :--- | :--- |
| `id` | `INT AUTO_INCREMENT` | PK | NO | Identificador único de la cita. |
| `estudiante_id` | `INT` | FK | NO | Referencia a `estudiantes(id)` (`ON DELETE RESTRICT`). |
| `especialista_id` | `INT` | FK | NO | Referencia a `especialistas(id)` (`ON DELETE RESTRICT`). |
| `horario_id` | `INT` | FK | NO | Referencia a `horarios(id)` (`ON DELETE RESTRICT`). |
| `estado` | `VARCHAR(20)` | — | NO | `DEFAULT 'Pendiente'`; `CHECK IN ('Pendiente', 'Aprobada', 'Finalizada', 'Cancelada')`. |
| `motivo_general` | `VARCHAR(200)` | — | SÍ | Motivo general no clínico. |
| `creado_en` | `DATETIME` | — | NO | `DEFAULT CURRENT_TIMESTAMP`. |
| `actualizado_en` | `DATETIME` | — | NO | `DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP`. |
| `horario_activo_especialista` | `INT (GENERATED STORED)` | UQ* | SÍ | Vale `horario_id` si estado es `Pendiente` o `Aprobada`; `NULL` en otro caso. |
| `estudiante_activo_horario` | `INT (GENERATED STORED)` | UQ* | SÍ | Vale `estudiante_id` si estado es `Pendiente` o `Aprobada`; `NULL` en otro caso. |

*\*`UQ`: `uq_citas_especialista_horario_activo (especialista_id, horario_activo_especialista)` y `uq_citas_estudiante_horario_activo (horario_id, estudiante_activo_horario)`.*

## 7. Tabla `historial`
Registra la trazabilidad administrativa de cambios de estado de cada cita.

| Columna | Tipo | Clave | Nulo | Restricciones / Descripción |
| :--- | :--- | :--- | :--- | :--- |
| `id` | `INT AUTO_INCREMENT` | PK | NO | Identificador único del registro de historial. |
| `cita_id` | `INT` | FK | NO | Referencia a `citas(id)` (`ON DELETE CASCADE`). |
| `usuario_id` | `INT` | FK | NO | Usuario que realizó el cambio; referencia a `usuarios(id)` (`ON DELETE RESTRICT`). |
| `estado_anterior` | `VARCHAR(20)` | — | SÍ | `NULL` o estado válido (`Pendiente`, `Aprobada`, `Finalizada`, `Cancelada`). |
| `estado_nuevo` | `VARCHAR(20)` | — | NO | Estado válido (`Pendiente`, `Aprobada`, `Finalizada`, `Cancelada`). |
| `observacion_administrativa` | `VARCHAR(255)` | — | SÍ | Nota administrativa del cambio de estado (sin contenido clínico). |
| `fecha_cambio` | `DATETIME` | — | NO | `DEFAULT CURRENT_TIMESTAMP`. |

## 8. Tabla `auditoria`
Registra las acciones relevantes ejecutadas en el sistema para control y trazabilidad.

| Columna | Tipo | Clave | Nulo | Restricciones / Descripción |
| :--- | :--- | :--- | :--- | :--- |
| `id` | `INT AUTO_INCREMENT` | PK | NO | Identificador único del evento. |
| `usuario_id` | `INT` | FK | SÍ | Referencia a `usuarios(id)` (`ON DELETE SET NULL`). |
| `accion` | `VARCHAR(80)` | — | NO | Tipo de acción ejecutada. |
| `tabla_afectada` | `VARCHAR(50)` | — | NO | Nombre de la tabla afectada. |
| `registro_id` | `INT` | — | SÍ | ID del registro involucrado. |
| `detalle` | `VARCHAR(255)` | — | SÍ | Descripción breve del evento. |
| `fecha_evento` | `DATETIME` | — | NO | `DEFAULT CURRENT_TIMESTAMP`. |