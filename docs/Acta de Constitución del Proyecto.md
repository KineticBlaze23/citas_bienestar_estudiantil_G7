# ACTA DE CONSTITUCIÓN DEL PROYECTO
**Universidad:** Escuela Politécnica Nacional (EPN)  
**Facultad:** Ingeniería de Sistemas - Carrera de Computación (RRA20)  
**Asignatura:** Ingeniería de Software I (ICCD512) - Paralelo GR1CC  
**Periodo Académico:** 2026-B  
**Docente:** Ing. Marcos Raúl Córdova Bayas  
**Equipo Asignado:** Grupo 7  
**Dominio del Proyecto:** Sistema de Gestión de Citas en Bienestar Estudiantil  
**Estándar Base:** ISO/IEC/IEEE 12207:2008 (Cláusulas 7.2.6 - 7.2.8 y 7.3)  
**Fecha de Emisión:** 14 de diciembre de 2026 (Semana 11)  

---

## 1. Propósito y Justificación del Proyecto
Desarrollar un Prototipo Mínimo Viable (MVP) para la gestión y agendamiento de citas médicas y psicológicas en el departamento de Bienestar Estudiantil de la Escuela Politécnica Nacional (EPN). El proyecto se ejecuta bajo los lineamientos del estándar internacional **ISO/IEC/IEEE 12207:2008**, aplicando rigurosamente los **Procesos de Apoyo al Software Parte B (Cláusulas 7.2.6 a 7.2.8)** y los **Procesos de Reutilización (Cláusula 7.3)** para garantizar la confidencialidad de los datos sensibles, el control de incidencias y la reutilización de componentes.

---

## 2. Alcance Funcional del Producto (MVP)
* Agendamiento, consulta y cancelación de citas médicas y psicológicas para el rol **Estudiante**.
* Administración de agendas, disponibilidad horaria y registro de atención para el rol **Gestor / Profesional** de Bienestar Estudiantil.
* Control estricto de confidencialidad de historiales y citas mediante auditorías de acceso y trazabilidad.
* Validación automática de disponibilidad para evitar cruce de horarios y duplicidad de reservas.
* Implementación de componentes reutilizables (gestión de turnos, notificaciones y validaciones) alineados a la ingeniería de dominio.

---

## 3. Estructura del Equipo y Asignación de Roles
| Integrante | Rol en el Proyecto | Responsabilidad Técnica Principal | Procesos ISO/IEC/IEEE 12207:2008 |
| :--- | :--- | :--- | :--- |
| **Alejandro López** | Coordinador del Proyecto y Analista de Requerimientos | Planificación detallada (Sem. 9-16), levantamiento de requerimientos (SRS) y coordinación general. | Revisión del Software (7.2.6) |
| **Tamara Benavides** | Diseñadora del Sistema y Responsable de BD | Matriz de gestión de riesgos, diseño lógico/físico de BD y confidencialidad de registros. | Auditoría del Software (7.2.7) |
| **Fabio Pillajo** | Desarrollador Backend y Responsable de Pruebas | Administración del repositorio GitHub, lógica de negocio en `/backend`, APIs y ejecución de pruebas. | Resolución de Problemas (7.2.8) y Gestión de Activos de Reutilización (7.3.2) |
| **Christopher Criollo** | Desarrollador Frontend y Control de Calidad Documental | Interfaz web en `/frontend` (Estudiante y Gestor), componentes reutilizables y estandarización documental EPN. | Ingeniería de Dominio (7.3.1) y Gestión Programa de Reutilización (7.3.3) |

---

## 4. Hitos Oficiales del Proyecto (Calendario Académico 2026-B)
| Semana / Fecha | Hito Académico | Entregables Verificables |
| :--- | :--- | :--- |
| **Sem. 11 (Lun 14 dic 2026)** | Asignación oficial y arranque técnico | Acta de Constitución, Cronograma (Sem. 9-16), Matriz de Riesgos y estructura base en Git. |
| **Sem. 12 (Lun 21 dic 2026)** | Revisión de avance parcial | Documento SRS de Citas en Bienestar Estudiantil y diseño lógico/físico de Base de Datos. |
| **Sem. 14 (Mié 13 ene 2027)** | Jornada 3 de Exposiciones y Defensas | Presentación (`.pdf` y `.pptx` 24h antes), defensa oral (40 min) y revisión de arquitectura. |
| **Sem. 15 (Mié 20 ene 2027)** | Auditoría técnica de avance del MVP | Prototipo funcional del módulo de citas y lineamientos de matriz de pruebas. |
| **Sem. 16 (Mié 27 ene 2027)** | Defensa Final del Prototipo (MVP) | Sistema desplegado, evidencia de pruebas, manual de usuario y cierre de Aporte 2. |