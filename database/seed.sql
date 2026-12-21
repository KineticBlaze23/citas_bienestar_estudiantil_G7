-- ============================================================================
-- Sistema de Gestion de Citas en Bienestar Estudiantil - Grupo 7
-- Escuela Politecnica Nacional - ICCD512 - Periodo 2026-B
-- Archivo: database/seed.sql
-- Motor: MySQL 8.0 (InnoDB, utf8mb4)
-- Descripcion: Datos de prueba iniciales ejecutables inmediatamente despues
--              de schema.sql. Incluye 3 roles, 27 usuarios (20 estudiantes,
--              5 especialistas, 2 gestores), 20 horarios, 20 citas,
--              20 registros de historial y 20 registros de auditoria.
-- ============================================================================

-- 1. Roles del sistema (3 registros)
INSERT INTO roles (nombre, descripcion) VALUES
    ('Estudiante', 'Usuario estudiante que solicita y consulta sus citas en Bienestar Estudiantil.'),
    ('Especialista', 'Profesional de salud que gestiona su disponibilidad y atiende citas asignadas.'),
    ('Gestor', 'Administrador de Bienestar Estudiantil encargado de supervisar citas y reportes.');

-- 2. Usuarios de prueba (27 registros: 20 estudiantes, 5 especialistas, 2 gestores)
INSERT INTO usuarios (rol_id, identificacion, nombres, apellidos, correo, password_hash, activo) VALUES
    (1, '1723456701', 'Carlos Andres', 'Mendoza Ruiz', 'carlos.mendoza@epn.edu.ec', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', TRUE),
    (1, '1723456702', 'Lucia Fernanda', 'Vargas Paredes', 'lucia.vargas@epn.edu.ec', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', TRUE),
    (1, '1723456703', 'Mateo Sebastian', 'Quispe Lema', 'mateo.quispe@epn.edu.ec', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', TRUE),
    (1, '1723456704', 'Valentina Isabel', 'Castro Mora', 'valentina.castro@epn.edu.ec', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', TRUE),
    (1, '1723456705', 'Daniel Alejandro', 'Rojas Vega', 'daniel.rojas@epn.edu.ec', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', TRUE),
    (1, '1723456706', 'Camila Alejandra', 'Flores Diaz', 'camila.flores@epn.edu.ec', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', TRUE),
    (1, '1723456707', 'Juan Pablo', 'Herrera Silva', 'juan.herrera@epn.edu.ec', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', TRUE),
    (1, '1723456708', 'Paula Andrea', 'Ortega Leon', 'paula.ortega@epn.edu.ec', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', TRUE),
    (1, '1723456709', 'Andres Felipe', 'Guerrero Cruz', 'andres.guerrero@epn.edu.ec', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', TRUE),
    (1, '1723456710', 'Gabriela Estefania', 'Paredes Luna', 'gabriela.paredes@epn.edu.ec', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', TRUE),
    (1, '1723456711', 'Sebastian David', 'Vera Molina', 'sebastian.vera@epn.edu.ec', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', TRUE),
    (1, '1723456712', 'Natalia Carolina', 'Jaramillo Paz', 'natalia.jaramillo@epn.edu.ec', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', TRUE),
    (1, '1723456713', 'Kevin Mauricio', 'Benitez Soto', 'kevin.benitez@epn.edu.ec', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', TRUE),
    (1, '1723456714', 'Domenica Belen', 'Cardenas Rios', 'domenica.cardenas@epn.edu.ec', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', TRUE),
    (1, '1723456715', 'Luis Fernando', 'Almeida Ponce', 'luis.almeida@epn.edu.ec', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', TRUE),
    (1, '1723456716', 'Maria Jose', 'Zambrano Mera', 'maria.zambrano@epn.edu.ec', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', TRUE),
    (1, '1723456717', 'Bryan Alexander', 'Tapia Acosta', 'bryan.tapia@epn.edu.ec', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', TRUE),
    (1, '1723456718', 'Estefania Nicole', 'Bravo Cabrera', 'estefania.bravo@epn.edu.ec', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', TRUE),
    (1, '1723456719', 'Cristian Eduardo', 'Carrillo Nunez', 'cristian.carrillo@epn.edu.ec', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', TRUE),
    (1, '1723456720', 'Andrea Michelle', 'Espinoza Salas', 'andrea.espinoza@epn.edu.ec', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', TRUE),
    (2, '1711223344', 'Elena Patricia', 'Salazar Gomez', 'elena.salazar@epn.edu.ec', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', TRUE),
    (2, '1711223355', 'Marco Antonio', 'Cevallos Torres', 'marco.cevallos@epn.edu.ec', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', TRUE),
    (2, '1711223366', 'Sofia Valeria', 'Naranjo Ortiz', 'sofia.naranjo@epn.edu.ec', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', TRUE),
    (2, '1711223377', 'Ricardo Xavier', 'Proano Velasco', 'ricardo.proano@epn.edu.ec', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', TRUE),
    (2, '1711223388', 'Veronica Lucia', 'Montalvo Ibarra', 'veronica.montalvo@epn.edu.ec', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', TRUE),
    (3, '1709988776', 'Diego Javier', 'Morales Herrera', 'diego.morales@epn.edu.ec', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', TRUE),
    (3, '1709988777', 'Carmen Beatriz', 'Reyes Andrade', 'carmen.reyes@epn.edu.ec', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', TRUE);

-- 3. Estudiantes (20 registros)
INSERT INTO estudiantes (usuario_id, codigo_unico, carrera, semestre, telefono) VALUES
    (1,  '202410001', 'Ingenieria de Sistemas', 5, '0991234501'),
    (2,  '202320002', 'Ingenieria Civil', 7, '0991234502'),
    (3,  '202410003', 'Ingenieria Electronica', 4, '0991234503'),
    (4,  '202210004', 'Ingenieria Mecanica', 8, '0991234504'),
    (5,  '202510005', 'Ingenieria de Software', 2, '0991234505'),
    (6,  '202310006', 'Matematica Aplicada', 6, '0991234506'),
    (7,  '202420007', 'Fisica', 3, '0991234507'),
    (8,  '202220008', 'Ingenieria Quimica', 9, '0991234508'),
    (9,  '202410009', 'Ingenieria de Sistemas', 5, '0991234509'),
    (10, '202310010', 'Economia', 6, '0991234510'),
    (11, '202510011', 'Ingenieria de Software', 1, '0991234511'),
    (12, '202210012', 'Ingenieria Ambiental', 8, '0991234512'),
    (13, '202410013', 'Ingenieria Electrica', 4, '0991234513'),
    (14, '202320014', 'Ingenieria Civil', 7, '0991234514'),
    (15, '202110015', 'Geologia', 10, '0991234515'),
    (16, '202420016', 'Ingenieria Agroindustrial', 3, '0991234516'),
    (17, '202310017', 'Ingenieria de Sistemas', 6, '0991234517'),
    (18, '202510018', 'Ingenieria de Software', 2, '0991234518'),
    (19, '202220019', 'Ingenieria Mecanica', 9, '0991234519'),
    (20, '202410020', 'Matematica Aplicada', 5, '0991234520');

-- 4. Especialistas (5 registros cubriendo Medicina General, Odontologia y Psicologia)
INSERT INTO especialistas (usuario_id, area_atencion, registro_profesional, consultorio, activo) VALUES
    (21, 'Medicina General', 'MSP-MG-10421', 'Consultorio 101', TRUE),
    (22, 'Odontología', 'MSP-OD-20815', 'Consultorio 102', TRUE),
    (23, 'Psicología', 'MSP-PS-30944', 'Consultorio 201', TRUE),
    (24, 'Medicina General', 'MSP-MG-10890', 'Consultorio 103', TRUE),
    (25, 'Psicología', 'MSP-PS-31205', 'Consultorio 202', TRUE);

-- 5. Horarios de disponibilidad (20 registros)
INSERT INTO horarios (especialista_id, fecha, hora_inicio, hora_fin, disponible) VALUES
    (1, '2026-12-21', '08:00:00', '08:30:00', FALSE),
    (1, '2026-12-21', '08:30:00', '09:00:00', TRUE),
    (1, '2026-12-21', '09:00:00', '09:30:00', FALSE),
    (1, '2026-12-21', '09:30:00', '10:00:00', FALSE),
    (2, '2026-12-21', '08:00:00', '08:30:00', FALSE),
    (2, '2026-12-21', '08:30:00', '09:00:00', FALSE),
    (2, '2026-12-21', '09:00:00', '09:30:00', FALSE),
    (2, '2026-12-21', '09:30:00', '10:00:00', TRUE),
    (3, '2026-12-21', '10:00:00', '10:45:00', FALSE),
    (3, '2026-12-21', '11:00:00', '11:45:00', FALSE),
    (3, '2026-12-22', '10:00:00', '10:45:00', FALSE),
    (3, '2026-12-22', '11:00:00', '11:45:00', TRUE),
    (4, '2026-12-22', '08:00:00', '08:30:00', FALSE),
    (4, '2026-12-22', '08:30:00', '09:00:00', FALSE),
    (4, '2026-12-22', '09:00:00', '09:30:00', FALSE),
    (4, '2026-12-22', '09:30:00', '10:00:00', TRUE),
    (5, '2026-12-23', '14:00:00', '14:45:00', FALSE),
    (5, '2026-12-23', '15:00:00', '15:45:00', FALSE),
    (5, '2026-12-23', '16:00:00', '16:45:00', FALSE),
    (5, '2026-12-23', '17:00:00', '17:45:00', TRUE);

-- 6. Citas (20 registros en los cuatro estados: Pendiente, Aprobada, Finalizada, Cancelada)
INSERT INTO citas (estudiante_id, especialista_id, horario_id, estado, motivo_general) VALUES
    (1,  1, 1,  'Pendiente',  'Evaluacion medica general de rutina'),
    (2,  1, 2,  'Cancelada',  'Consulta general reprogramada por el estudiante'),
    (3,  1, 3,  'Aprobada',   'Certificado medico para actividad deportiva'),
    (4,  1, 4,  'Finalizada', 'Control de salud general de semestre'),
    (5,  2, 5,  'Pendiente',  'Revision odontologica preventiva'),
    (6,  2, 6,  'Aprobada',   'Limpieza dental programada'),
    (7,  2, 7,  'Finalizada', 'Evaluacion odontologica inicial'),
    (8,  2, 8,  'Cancelada',  'Cancelacion por cruce con examen parcial'),
    (9,  3, 9,  'Pendiente',  'Orientacion psicopedagogica inicial'),
    (10, 3, 10, 'Aprobada',   'Seguimiento de adaptacion academica'),
    (11, 3, 11, 'Finalizada', 'Asesoria en tecnicas de estudio'),
    (12, 3, 12, 'Cancelada',  'Reprogramacion solicitada por el estudiante'),
    (13, 4, 13, 'Pendiente',  'Consulta medica general por malestar leve'),
    (14, 4, 14, 'Aprobada',   'Control general de ingreso'),
    (15, 4, 15, 'Finalizada', 'Atencion general completada'),
    (16, 4, 16, 'Cancelada',  'Inasistencia notificada con anticipacion'),
    (17, 5, 17, 'Pendiente',  'Solicitud de orientacion psicologica'),
    (18, 5, 18, 'Aprobada',   'Sesion de apoyo emocional programada'),
    (19, 5, 19, 'Finalizada', 'Orientacion vocacional finalizada'),
    (20, 5, 20, 'Cancelada',  'Cita cancelada por cambio de horario academico');

-- 7. Historial administrativo de cambios de estado (20 registros, sin datos clinicos)
INSERT INTO historial (cita_id, usuario_id, estado_anterior, estado_nuevo, observacion_administrativa) VALUES
    (1,  1,  NULL,         'Pendiente',  'Solicitud registrada por el estudiante.'),
    (2,  2,  NULL,         'Pendiente',  'Solicitud registrada por el estudiante.'),
    (2,  2,  'Pendiente',  'Cancelada',  'Cancelacion solicitada con anticipacion.'),
    (3,  3,  NULL,         'Pendiente',  'Solicitud registrada por el estudiante.'),
    (3,  26, 'Pendiente',  'Aprobada',   'Cita confirmada por gestion administrativa.'),
    (4,  4,  NULL,         'Pendiente',  'Solicitud registrada por el estudiante.'),
    (4,  21, 'Pendiente',  'Aprobada',   'Cita confirmada por el especialista.'),
    (4,  21, 'Aprobada',   'Finalizada', 'Asistencia completada en horario programado.'),
    (5,  5,  NULL,         'Pendiente',  'Solicitud registrada por el estudiante.'),
    (6,  6,  NULL,         'Pendiente',  'Solicitud registrada por el estudiante.'),
    (6,  26, 'Pendiente',  'Aprobada',   'Cita confirmada por gestion administrativa.'),
    (7,  7,  NULL,         'Pendiente',  'Solicitud registrada por el estudiante.'),
    (7,  22, 'Pendiente',  'Finalizada', 'Atencion completada y cerrada en sistema.'),
    (8,  8,  NULL,         'Pendiente',  'Solicitud registrada por el estudiante.'),
    (8,  8,  'Pendiente',  'Cancelada',  'Cancelacion registrada por el estudiante.'),
    (9,  9,  NULL,         'Pendiente',  'Solicitud registrada por el estudiante.'),
    (10, 27, 'Pendiente',  'Aprobada',   'Cita aprobada por gestor de Bienestar.'),
    (11, 23, 'Aprobada',   'Finalizada', 'Cierre administrativo de cita atendida.'),
    (12, 12, 'Pendiente',  'Cancelada',  'Cancelacion solicitada por el estudiante.'),
    (18, 25, 'Pendiente',  'Aprobada',   'Confirmacion de disponibilidad por especialista.');

-- 8. Auditoria de acciones relevantes del sistema (20 registros)
INSERT INTO auditoria (usuario_id, accion, tabla_afectada, registro_id, detalle) VALUES
    (26, 'CREACION_HORARIOS',  'horarios',  1,  'Carga inicial de franjas horarias para Medicina General.'),
    (26, 'CREACION_HORARIOS',  'horarios',  5,  'Carga inicial de franjas horarias para Odontologia.'),
    (27, 'CREACION_HORARIOS',  'horarios',  9,  'Carga inicial de franjas horarias para Psicologia.'),
    (1,  'CREACION_CITA',      'citas',     1,  'Registro de cita en estado Pendiente.'),
    (2,  'CANCELACION_CITA',   'citas',     2,  'Cancelacion de cita por parte del estudiante.'),
    (26, 'APROBACION_CITA',    'citas',     3,  'Cambio de estado de Pendiente a Aprobada.'),
    (21, 'FINALIZACION_CITA',  'citas',     4,  'Cierre administrativo de cita atendida.'),
    (5,  'CREACION_CITA',      'citas',     5,  'Registro de cita odontologica en estado Pendiente.'),
    (26, 'APROBACION_CITA',    'citas',     6,  'Confirmacion administrativa de cita odontologica.'),
    (22, 'FINALIZACION_CITA',  'citas',     7,  'Cierre administrativo de cita odontologica.'),
    (8,  'CANCELACION_CITA',   'citas',     8,  'Cancelacion de cita por cruce academico.'),
    (9,  'CREACION_CITA',      'citas',     9,  'Registro de cita psicologica en estado Pendiente.'),
    (27, 'APROBACION_CITA',    'citas',     10, 'Confirmacion administrativa de cita psicologica.'),
    (23, 'FINALIZACION_CITA',  'citas',     11, 'Cierre administrativo de cita psicologica.'),
    (12, 'CANCELACION_CITA',   'citas',     12, 'Cancelacion de cita por el estudiante.'),
    (13, 'CREACION_CITA',      'citas',     13, 'Registro de cita medica en estado Pendiente.'),
    (26, 'APROBACION_CITA',    'citas',     14, 'Confirmacion de cita medica general.'),
    (24, 'FINALIZACION_CITA',  'citas',     15, 'Cierre administrativo de atencion medica.'),
    (16, 'CANCELACION_CITA',   'citas',     16, 'Cancelacion anticipada de cita.'),
    (25, 'APROBACION_CITA',    'citas',     18, 'Confirmacion de sesion por especialista.');
