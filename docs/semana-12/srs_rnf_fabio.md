# Especificación de Requerimientos No Funcionales (RNF)

## Información Institucional y del Documento
- **Institución:** Escuela Politécnica Nacional (EPN)
- **Facultad:** Facultad de Ingeniería de Sistemas
- **Asignatura:** ICCD512 - Ingeniería de Software I
- **Periodo Académico:** 2026-B
- **Proyecto:** Sistema de Gestión de Citas en Bienestar Estudiantil - Grupo 7
- **Responsable:** Fabio Dilan Pillajo Sotalin
- **Estándares de Referencia:** ISO/IEC/IEEE 12207:2008 (Procesos de ciclo de vida) e ISO/IEC/IEEE 29148 (Atributos de especificación de requerimientos)

## Matriz de Requerimientos No Funcionales (RNF-01 a RNF-04)

| ID | Categoría | Prioridad | Nombre | Descripción | Criterio de aceptación verificable | Método de verificación | Relación con tablas / SQL |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **RNF-01** | Seguridad y Privacidad | Alta | Control de acceso basado en roles (RBAC) y confidencialidad | El sistema debe restringir las operaciones según el perfil autenticado (`Estudiante`, `Especialista`, `Gestor`), almacenar contraseñas únicamente mediante hash criptográfico y proteger la confidencialidad de las solicitudes evitando el almacenamiento de historia clínica electrónica. | 1. El 100 % de las rutas protegidas rechaza accesos sin token válido o con rol no autorizado (HTTP 401/403).<br>2. Ninguna contraseña se almacena en texto plano.<br>3. No existen tablas ni columnas clínicas en el esquema. | Prueba de integración y seguridad; inspección de esquema SQL | `roles`, `usuarios`, `estudiantes`, `especialistas`, `citas`, `historial`, `auditoria` |
| **RNF-02** | Integridad de Datos | Alta | Prevención de cruces de horario y consistencia transaccional | La base de datos y el servidor deben garantizar la integridad referencial e impedir la doble reserva de un mismo especialista o estudiante en un mismo bloque horario, ejecutando las operaciones de reserva y cambio de estado dentro de transacciones atómicas. | 1. Intentar insertar dos citas activas (`Pendiente` o `Aprobada`) para el mismo `especialista_id` y `horario_id`, o para el mismo `estudiante_id` y `horario_id`, es rechazado por los índices únicos sobre columnas generadas.<br>2. Toda franja con `hora_fin <= hora_inicio` es rechazada por restricción `CHECK`. | Prueba automatizada de BD y pruebas funcionales de concurrencia | `horarios`, `citas`, `historial`, `estudiantes`, `especialistas` |
| **RNF-03** | Disponibilidad y Recuperación | Media | Respaldos y recuperación de la base de datos | La base de datos MySQL 8.0 debe contar con un procedimiento de respaldo periódico (`mysqldump`) y scripts reproducibles (`schema.sql` y `seed.sql`) que permitan restaurar la estructura y los datos operativos ante fallos sin pérdida de trazabilidad administrativa. | 1. La ejecución secuencial de `database/schema.sql` y `database/seed.sql` en una instancia limpia de MySQL 8.0 finaliza sin errores.<br>2. La restauración desde un respaldo lógico (`mysqldump`) recupera las 8 tablas base, sus restricciones y registros intactos. | Demostración en entorno limpio e inspección de logs | `roles`, `usuarios`, `estudiantes`, `especialistas`, `horarios`, `citas`, `historial`, `auditoria` |
| **RNF-04** | Usabilidad y Accesibilidad | Media | Usabilidad operativa y accesibilidad básica | La interfaz y los flujos de reserva, aprobación, finalización y cancelación de citas deben ser claros para estudiantes, especialistas y gestores, cumpliendo criterios básicos de accesibilidad web (contraste legible, etiquetas semánticas, navegación por teclado y mensajes de error descriptivos). | 1. Un estudiante completa la solicitud de cita en un máximo de 3 pasos desde la selección de área.<br>2. Los formularios y controles principales incluyen etiquetas descriptivas (`label`/`aria-label`) y mensajes de validación comprensibles ante conflictos de horario o estado. | Prueba de usabilidad y revisión de interfaz (UI) | `citas`, `horarios`, `especialistas`, `historial` |

## Notas de Trazabilidad y Alcance

- **Exclusión de Historia Clínica Electrónica (MVP):** Conforme al alcance definido para el producto mínimo viable, el sistema no almacena diagnósticos médicos, evoluciones, odontogramas ni expedientes psicológicos. La tabla `historial` registra exclusivamente la trazabilidad administrativa de los cambios de estado de cada cita (`Pendiente`, `Aprobada`, `Finalizada`, `Cancelada`).
- **Áreas de Atención Cubiertas:** El catálogo de especialistas y la gestión de horarios y citas contemplan únicamente las tres áreas habilitadas en Bienestar Estudiantil: `Medicina General`, `Odontología` y `Psicología`.
- **Trazabilidad Técnica:** Los requerimientos `RNF-01` a `RNF-04` están vinculados directamente a las restricciones `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `CHECK` e índices definidos en `database/schema.sql` y validados con los datos iniciales de `database/seed.sql`.
