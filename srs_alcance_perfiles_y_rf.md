# ESPECIFICACIÓN DE REQUERIMIENTOS DE SOFTWARE (SRS) — PARTE A
**Proyecto:** Sistema de Gestión de Citas en Bienestar Estudiantil (Grupo 7)  
**Universidad:** Escuela Politécnica Nacional (EPN)  
**Facultad:** Ingeniería de Sistemas - Carrera de Computación (RRA20)  
**Asignatura:** Ingeniería de Software I (ICCD512) - Paralelo GR1CC  
**Periodo Académico:** 2026-B  
**Estándar Base:** ISO/IEC/IEEE 12207:2008 (Cláusulas 7.2.6 - 7.2.8 y 7.3)  
**Responsable de esta sección:** Alejandro López  
**Equipo:** Alejandro López, Tamara Benavidez, Fabio Pillajo, Christopher Criollo  

---

## 1. Alcance del Producto Mínimo Viable (MVP)

El Prototipo Mínimo Viable (MVP) del **Sistema de Gestión de Citas en Bienestar Estudiantil** tiene como objetivo digitalizar y centralizar el agendamiento, control y seguimiento de citas médicas y psicológicas en la EPN, priorizando la **confidencialidad de la información sensible**, la **prevención de cruce de horarios** y la **trazabilidad de accesos**.

### 1.1 Incluye (Dentro del alcance del MVP)
* **Autenticación y control de acceso por roles (`usuarios`, `roles`):** Inicio de sesión diferenciado para Estudiante, Especialista y Gestor.
* **Gestión de disponibilidad horaria (`horarios`, `especialistas`):** Registro y actualización de bloques horarios de atención por especialidad (medicina general y psicología).
* **Agendamiento y cancelación de citas (`citas`, `estudiantes`):** Reserva de citas en bloques disponibles, consulta del estado de citas y cancelación controlada.
* **Registro de atención confidencial (`historial`):** Almacenamiento restringido de observaciones de atención médica o psicológica vinculadas a la cita.
* **Auditoría de acciones y accesos (`auditoria`):** Registro automático de eventos críticos (inicio de sesión, creación/cancelación de citas y consulta de historial) para respaldar el proceso de Auditoría del Software (ISO/IEC/IEEE 12207 - 7.2.7).

### 1.2 No incluye (Fuera del alcance del MVP)
* Integración directa con el sistema de historia clínica nacional (MSP) o recetas electrónicas.
* Telemedicina o videollamadas integradas dentro de la plataforma.
* Procesamiento de pagos en línea (el servicio de Bienestar Estudiantil es institucional y gratuito).

---

## 2. Perfiles de Usuario (Actores del Sistema)

| Perfil / Rol | Descripción | Permisos Principales en el MVP | Tablas Base Asociadas |
| :--- | :--- | :--- | :--- |
| **Estudiante** | Usuario de la comunidad estudiantil EPN que requiere atención médica o psicológica. | Iniciar sesión, consultar horarios disponibles, agendar y cancelar sus propias citas, y ver el estado de su agenda. | `usuarios`, `roles`, `estudiantes`, `horarios`, `citas` |
| **Especialista** | Profesional de salud (médico o psicólogo) de Bienestar Estudiantil encargado de brindar la atención. | Gestionar su disponibilidad horaria, visualizar únicamente las citas asignadas a su agenda y registrar/consultar el historial confidencial de atención. | `usuarios`, `roles`, `especialistas`, `horarios`, `citas`, `historial` |
| **Gestor** | Personal administrativo de Bienestar Estudiantil encargado de la coordinación operativa y control del sistema. | Administrar cuentas y roles, supervisar agendas generales, gestionar incidencias de citas y consultar registros de auditoría sin acceder al contenido clínico sensible. | `usuarios`, `roles`, `horarios`, `citas`, `auditoria` |

---

## 3. Requerimientos Funcionales (RF-01 a RF-06)

| ID | Nombre | Prioridad | Detalle | Tablas Relacionadas |
| :--- | :--- | :--- | :--- | :--- |
| **RF-01** | Autenticación y control de acceso por rol | Alta | El sistema debe permitir el inicio y cierre de sesión mediante credenciales válidas, restringiendo las vistas y operaciones según el rol asignado (`Estudiante`, `Especialista` o `Gestor`). | `usuarios`, `roles`, `auditoria` |
| **RF-02** | Gestión de disponibilidad horaria | Alta | El sistema debe permitir al `Especialista` y al `Gestor` registrar, editar y deshabilitar bloques de horarios de atención por fecha, hora de inicio/fin y especialidad, marcando automáticamente su estado (`disponible` / `ocupado`). | `especialistas`, `horarios`, `auditoria` |
| **RF-03** | Consulta de horarios disponibles | Alta | El sistema debe permitir al `Estudiante` visualizar en tiempo real los bloques horarios disponibles filtrados por especialidad y fecha, sin exponer datos personales de otros estudiantes. | `horarios`, `especialistas` |
| **RF-04** | Agendamiento de citas con validación anti-cruce | Alta | El sistema debe permitir al `Estudiante` reservar una cita en un bloque disponible, impidiendo mediante validaciones y restricciones de BD que un mismo horario sea reservado dos veces o que el estudiante tenga dos citas simultáneas. | `citas`, `estudiantes`, `horarios`, `auditoria` |
| **RF-05** | Cancelación y actualización de estado de citas | Media | El sistema debe permitir al `Estudiante` cancelar una cita programada (liberando nuevamente el bloque en `horarios`) y al `Especialista` o `Gestor` actualizar su estado (`pendiente`, `atendida`, `cancelada`). | `citas`, `horarios`, `auditoria` |
| **RF-06** | Registro confidencial de atención y auditoría | Alta | El sistema debe permitir únicamente al `Especialista` asignado registrar observaciones en el historial de la cita atendida, generando de forma automática un registro en la tabla de auditoría ante cada acceso, creación o modificación relevante. | `historial`, `citas`, `auditoria` |

---

## 4. Notas de Alineación para Integración (Semana 12)
* **Trazabilidad con RNF (`Fabio Pillajo`):** Los requerimientos `RF-01` y `RF-06` se vinculan directamente con los Requerimientos No Funcionales de seguridad/RBAC, confidencialidad e integridad (`RNF-01` a `RNF-04`).
* **Trazabilidad con Casos de Uso y Matriz (`Christopher Criollo`):** Los IDs `RF-01` a `RF-06` están listos para mapearse con los casos de uso clave (`CU-01`, `CU-02`) y las vistas del frontend.
* **Nomenclatura de BD (`Tamara Benavidez`):** Todas las referencias coinciden con las tablas acordadas (`usuarios`, `roles`, `estudiantes`, `especialistas`, `horarios`, `citas`, `historial`, `auditoria`).