# Especificación de Requerimientos de Software (SRS) — Parte A

## Información Institucional y del Documento
- *Institución:* Escuela Politécnica Nacional (EPN)
- *Facultad:* Facultad de Ingeniería de Sistemas
- *Carrera:* Carrera de Computación (RRA20)
- *Asignatura:* ICCD512 - Ingeniería de Software I (Paralelo GR1CC)
- *Periodo Académico:* 2026-B
- *Proyecto:* Sistema de Gestión de Citas en Bienestar Estudiantil - Grupo 7
- *Equipo:* David Alejandro López Meza, Tamara Judith Benavidez Salazar, Fabio Dilan Pillajo Sotalín, Christopher Alexander Criollo Paredes
- *Responsable:* David Alejandro López Meza (Coordinador del Proyecto y Analista de Requerimientos)
- *Estándares de Referencia:* ISO/IEC/IEEE 12207:2008 (Cláusulas 7.2.6 - 7.2.8 y 7.3) e ISO/IEC/IEEE 29148 (Atributos de especificación de requerimientos)

---

## 1. Alcance del Producto Mínimo Viable (MVP)

El Prototipo Mínimo Viable (MVP) del *Sistema de Gestión de Citas en Bienestar Estudiantil* tiene como objetivo digitalizar y centralizar el agendamiento, control y seguimiento administrativo de citas en las áreas de *Medicina General, **Odontología* y *Psicología* de la EPN, priorizando la *confidencialidad de las solicitudes y datos personales, la **prevención de cruce de horarios* y la *trazabilidad administrativa de accesos y cambios de estado*.

(Nota frente al Acta de Constitución de la Semana 9: en la Semana 12 se consolida y ratifica el alcance operativo del MVP con las tres áreas de atención habilitadas en MySQL 8.0 y la exclusión explícita de historia clínica electrónica.)

### 1.1 Incluye (Dentro del alcance del MVP)
- *Autenticación y control de acceso por roles (usuarios, roles):* Inicio de sesión diferenciado para Estudiante, Especialista y Gestor, con contraseñas almacenadas mediante hash criptográfico (password_hash).
- *Gestión de disponibilidad horaria (horarios, especialistas):* Registro y actualización de franjas horarias de atención por area_atencion (Medicina General, Odontología y Psicología), controladas mediante el campo booleano disponible.
- *Agendamiento y cancelación de citas (citas, estudiantes):* Reserva de citas en bloques disponibles (estado inicial Pendiente), consulta del estado de la agenda, cancelación controlada y prevención anti-cruce mediante columnas generadas e índices únicos en base de datos.
- *Trazabilidad administrativa de citas (historial):* Registro de cambios de estado (Pendiente, Aprobada, Finalizada, Cancelada) y observaciones administrativas (observacion_administrativa) vinculadas a la cita y al usuario que ejecuta el cambio, sin almacenar contenido clínico.
- *Auditoría de acciones y accesos (auditoria):* Registro automático de eventos críticos (inicios de sesión, creación/cancelación de citas, cambios de estado y acciones relevantes) para respaldar el proceso de Auditoría del Software (ISO/IEC/IEEE 12207 - 7.2.7).

### 1.2 No incluye (Fuera del alcance del MVP)
- *Historia clínica electrónica (HCE):* Diagnósticos médicos, evoluciones clínicas, odontogramas ni expedientes psicológicos. La tabla historial se limita exclusivamente a la trazabilidad administrativa.
- Integración directa con el sistema de historia clínica nacional (MSP), recetas electrónicas o sistemas institucionales externos (SAEw / correo institucional).
- Telemedicina o videollamadas integradas dentro de la plataforma.
- Notificaciones por canales externos de pago (SMS o WhatsApp).
- Procesamiento de pagos en línea (el servicio de Bienestar Estudiantil es institucional y gratuito).

---

## 2. Perfiles de Usuario (Actores del Sistema)

| Perfil / Rol | Descripción | Permisos Principales en el MVP | Tablas Base Asociadas |
| :--- | :--- | :--- | :--- |
| *Estudiante* | Usuario de la comunidad estudiantil EPN que requiere atención en Medicina General, Odontología o Psicología. | Iniciar sesión, consultar horarios disponibles (disponible = TRUE), agendar y cancelar sus propias citas activas (Pendiente o Aprobada), y ver el estado de su agenda. | usuarios, roles, estudiantes, horarios, citas |
| *Especialista* | Profesional de salud (Medicina General, Odontología o Psicología) de Bienestar Estudiantil encargado de brindar la atención. | Gestionar su disponibilidad horaria, visualizar únicamente las citas asignadas a su agenda, actualizar el estado de sus citas (Aprobada, Finalizada, Cancelada) y registrar/consultar la trazabilidad administrativa en historial (sin historia clínica). | usuarios, roles, especialistas, horarios, citas, historial |
| *Gestor* | Personal administrativo de Bienestar Estudiantil encargado de la coordinación operativa y control del sistema. | Administrar cuentas y roles, supervisar agendas generales, gestionar incidencias y cambios de estado de citas, y consultar registros de auditoria. | usuarios, roles, horarios, citas, historial, auditoria |

---

## 3. Requerimientos Funcionales (RF-01 a RF-06)

| ID | Nombre | Prioridad | Detalle | Tablas Relacionadas |
| :--- | :--- | :--- | :--- | :--- |
| *RF-01* | Autenticación y control de acceso por rol | Alta | El sistema debe permitir el inicio y cierre de sesión mediante credenciales válidas verificadas contra password_hash, restringiendo las vistas y operaciones según el rol asignado (Estudiante, Especialista o Gestor). | usuarios, roles, auditoria |
| *RF-02* | Gestión de disponibilidad horaria | Alta | El sistema debe permitir al Especialista y al Gestor registrar, editar y habilitar/deshabilitar bloques en horarios por fecha, hora_inicio, hora_fin (CHECK (hora_fin > hora_inicio)) y area_atencion, controlando su disponibilidad mediante el campo booleano disponible (TRUE / FALSE) e impidiendo franjas idénticas mediante restricción UNIQUE. | especialistas, horarios, auditoria |
| *RF-03* | Consulta de horarios disponibles | Alta | El sistema debe permitir al Estudiante visualizar los bloques horarios con disponible = TRUE, filtrados por area_atencion (Medicina General, Odontología, Psicología) y fecha, sin exponer datos personales de otros estudiantes. | horarios, especialistas |
| *RF-04* | Agendamiento de citas con validación anti-cruce | Alta | El sistema debe permitir al Estudiante reservar una cita en un bloque disponible (estado inicial Pendiente y motivo_general opcional no clínico), impidiendo mediante índices únicos sobre columnas generadas (horario_activo_especialista, estudiante_activo_horario) que un mismo especialista o estudiante tenga dos citas activas en el mismo bloque horario. | citas, estudiantes, horarios, auditoria |
| *RF-05* | Cancelación y actualización de estado de citas | Media | El sistema debe permitir al Estudiante cancelar una cita activa (Pendiente o Aprobada, pasando a Cancelada y liberando el bloque con horarios.disponible = TRUE) y al Especialista o Gestor actualizar su estado (Pendiente, Aprobada, Finalizada, Cancelada). (La reprogramación se realiza cancelando la cita activa y reservando un nuevo bloque). | citas, horarios, historial, auditoria |
| *RF-06* | Registro de historial administrativo y auditoría | Alta | El sistema debe registrar en historial cada cambio de estado (estado_anterior, estado_nuevo) y su observacion_administrativa opcional vinculada al usuario responsable (sin datos clínicos), generando además de forma automática un evento en auditoria ante cada acción o acceso relevante. | historial, citas, auditoria |

---

## 4. Notas de Alineación para Integración (Semana 12)
- *Trazabilidad con RNF (docs/semana-12/srs_rnf_fabio.md y srs_interfaces_casos.md):* Los requerimientos RF-01 a RF-06 se vinculan directamente con RNF-01 a RNF-04 (RBAC, integridad anti-cruce, respaldos y usabilidad) y se complementan con RNF-05 (responsividad web de frontend).
- *Trazabilidad con Casos de Uso y Matriz (docs/semana-12/srs_interfaces_casos.md):* Los IDs RF-01 a RF-06 se mapean directamente con los casos de uso CU-01 a CU-05 y las vistas base en /frontend.
- *Nomenclatura de BD (database/schema.sql, database/seed.sql y database/diccionario_datos.md):* Todas las referencias coinciden exactamente con las 8 tablas implementadas en MySQL 8.0 (roles, usuarios, estudiantes, especialistas, horarios, citas, historial, auditoria).
- *Reglas previstas para backend (Semanas 13–15):* Verificar dentro de la transacción de reserva que citas.especialista_id coincida con horarios.especialista_id y validar la ausencia de franjas horarias traslapadas para un mismo especialista.