# PLANIFICACIÓN DETALLADA DEL PROYECTO (SEMANA 9 - 16)
**Universidad:** Escuela Politécnica Nacional (EPN)  
**Facultad:** Ingeniería de Sistemas - Carrera de Computación (RRA20)  
**Asignatura:** Ingeniería de Software I (ICCD512) - Paralelo GR1CC  
**Proyecto:** Sistema de Gestión de Citas en Bienestar Estudiantil (Grupo 7)  
**Responsable:** Alejandro López (Coordinador del Proyecto y Analista de Requerimientos)  
**Estándar Base:** ISO/IEC/IEEE 12207:2008  

---

Este documento establece el cronograma de trabajo, asignación de responsables, fechas límite internas, dependencias entre tareas y políticas de control de versiones para el desarrollo del Sistema de Gestión de Citas en Bienestar Estudiantil, alineado con el calendario académico 2026-B de la EPN y el estándar **ISO/IEC/IEEE 12207:2008**.

## 1. Cronograma Detallado por Fases (Semanas 9 a 16)

| ID | Fase / Actividad | Responsable | Semana / Fecha Límite | Dependencia | Entregable / Artefacto |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **F1.1** | Acta de Constitución y Cronograma Detallado (Sem. 9-16) | Alejandro López | Sem. 9 - 11 (14 dic 2026) | Ninguna | `01_Acta_Constitucion_Proyecto.md`, `02_Planificacion_Proyecto_Cronograma.md` |
| **F1.2** | Elaboración de Matriz de Gestión de Riesgos | Tamara Benavides | Sem. 11 (14 dic 2026) | F1.1 | `03_Matriz_Riesgos.md` en `/docs` y carpeta `/database` |
| **F1.3** | Configuración de GitHub, Ramas y Carpeta `/backend` | Fabio Pillajo | Sem. 11 (14 dic 2026) | F1.1 | Repo configurado (`main`/`dev`), `README.md` y `/backend` |
| **F1.4** | Estructura Base `/frontend` y Estandarización EPN | Christopher Criollo | Sem. 11 (14 dic 2026) | F1.3 | Base `/frontend` + Pull Request inicial a rama `dev` |
| **F2.1** | Levantamiento de Requerimientos (SRS Citas) | Alejandro López | Sem. 11 - 12 (19 dic 2026) | F1.1 | Documento SRS v1.0 (Estudiantes y Gestores) |
| **F2.2** | Diseño Lógico y Físico de Base de Datos | Tamara Benavides | Sem. 12 (20 dic 2026) | F2.1 | Diagrama ER y Script SQL en `/database` |
| **F3.1** | Elaboración de Presentación ISO/IEC/IEEE 12207 | Todo el Equipo | Sem. 12 - 13 (11 ene 2027) | F2.1, F2.2 | Diapositivas (`.pdf` y `.pptx`) subidas a Moodle 24h antes |
| **F3.2** | Jornada 3: Exposición y Revisión de Arquitectura | Todo el Equipo | Sem. 14 (13 ene 2027) | F3.1 | Defensa oral (40 min) y Diagrama de Arquitectura |
| **F4.1** | Desarrollo Backend, APIs y Confidencialidad | Fabio Pillajo y Tamara | Sem. 13 - 15 (18 ene 2027) | F2.2, F3.2 | Endpoints funcionales y control de acceso en `/backend` |
| **F4.2** | Desarrollo Frontend (Vistas Estudiante y Gestor) | Christopher Criollo | Sem. 13 - 15 (18 ene 2027) | F3.2 | Interfaz web navegable y conectada en `/frontend` |
| **F4.3** | Auditoría Técnica de Avance Funcional del MVP | Todo el Equipo | Sem. 15 (20 ene 2027) | F4.1, F4.2 | Prototipo funcional auditado y matriz de pruebas |
| **F5.1** | Pruebas Integrales, Corrección y Despliegue | Fabio y Christopher | Sem. 15 - 16 (25 ene 2027) | F4.3 | Sistema desplegado, pruebas en `/tests` y Manual |
| **F5.2** | Defensa Final del Prototipo (MVP) - Parte 2 | Todo el Equipo | Sem. 16 (27 ene 2027) | F5.1 | Entrega final del sistema y cierre de Aporte 2 |

---

## 2. Diagrama Visual de Hitos por Fase

| Fase del Proyecto | S9 | S10 | S11 | S12 | S13 | S14 | S15 | S16 |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **F1. Inicio, Planificación, Riesgos y Setup Git** | ██ | ██ | ██ | | | | | |
| **F2. Levantamiento SRS y Diseño de BD** | | | ██ | ██ | | | | |
| **F3. Exposición ISO 12207 y Arquitectura** | | | | ██ | ██ | ██ | | |
| **F4. Construcción y Auditoría del MVP** | | | | | ██ | ██ | ██ | |
| **F5. Pruebas, Despliegue y Defensa Final** | | | | | | | ██ | ██ |

---

## 3. Protocolo de Gestión de Configuración en Git
* **Rama `main`:** Contiene únicamente versiones estables y aprobadas para las entregas oficiales del curso.
* **Rama `dev`:** Rama de integración continua donde convergen los avances semanales tras revisión.
* **Ramas `feature/<tarea>`:** Cada integrante trabaja en su rama individual (ej. `feature/planificacion-alejandro`) y realiza *Pull Requests* hacia `dev`.
* **Trazabilidad de Commits:** Todos los miembros deben registrar commits semanales verificables desde la Semana 11.