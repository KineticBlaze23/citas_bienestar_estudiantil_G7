# SRS — Interfaces Externas, Reutilización, Casos de Uso y Trazabilidad

**Proyecto:** Sistema de Gestión de Citas en Bienestar Estudiantil (Grupo 7)

**Asignatura:** Ingeniería de Software I (ICCD512) — EPN (2026-B)

**Responsable:** Christopher Alexander Criollo Paredes (Desarrollador Frontend y Control de Calidad Documental)

**Procesos ISO/IEC/IEEE 12207:2008:** Ingeniería de Dominio (7.3.1) y Gestión del Programa de Reutilización (7.3.3)

---

## 1. Descripción de Interfaces Externas

### 1.1 Interfaces de Usuario (`/frontend`)
La interfaz web base está estructurada en HTML, CSS y JavaScript nativo, separada por rol de usuario para mantener claridad en el acceso y facilitar su mantenimiento:

* **Portal de acceso e inicio (`frontend/index.html`):** Punto de entrada del sistema y acceso a la autenticación diferenciada para estudiantes, especialistas y gestores.
* **Portal del estudiante (`frontend/estudiante.html`):** Vista destinada al rol Estudiante para consultar disponibilidad horaria, agendar citas médicas o psicológicas, visualizar su historial de citas y cancelar o reprogramar turnos.
* **Portal de gestión y atención (`frontend/gestor.html`):** Vista orientada a los roles Especialista y Gestor/Administrador para administrar agendas y bloques horarios, consultar citas asignadas, registrar la atención manteniendo la confidencialidad y revisar trazabilidad/auditoría.
* **Hoja de estilos global (`frontend/css/styles.css`):** Define la paleta visual, distribución responsiva y reglas de presentación consistentes entre las vistas del sistema.
* **Lógica de interacción (`frontend/js/app.js`):** Centraliza validaciones del lado del cliente, gestión de eventos de formularios y el futuro consumo de endpoints REST del backend.

### 1.2 Interfaces de Software y Comunicación
* **Comunicación Frontend ↔ Backend:** Intercambio de datos en formato JSON sobre HTTP/HTTPS (API REST alojada en `/backend`). En producción se exige cifrado en tránsito (TLS) y verificación de permisos por rol (RBAC).
* **Control de errores hacia el usuario:** Las respuestas de error del servidor (por ejemplo, intento de reserva en horario ya ocupado o acceso sin autorización HTTP 403) deben mostrarse mediante mensajes claros sin exponer detalles internos de la base de datos.

### 1.3 Requisitos de Usabilidad y Responsividad
* **RNF-04 (Usabilidad):** Navegación intuitiva en menos de 3 pasos para agendar o cancelar una cita.
* **RNF-05 (Responsividad):** Adaptación visual correcta tanto en escritorio como en dispositivos móviles desde las mismas vistas base (`index.html`, `estudiante.html`, `gestor.html`).

---

## 2. Componentes Reutilizables e Ingeniería de Dominio (ISO 7.3.1 / 7.3.3)

Para evitar código duplicado y facilitar la evolución del MVP en las Semanas 14 y 15, se identifican los siguientes componentes reutilizables del dominio de agendamiento:

| Componente reutilizable | Propósito | Vistas / módulos donde se reutiliza |
| :--- | :--- | :--- |
| **Selector / validador de bloques horarios** | Mostrar franjas disponibles y validar que no existan cruces ni reservas duplicadas en cliente antes de enviar la petición. | `estudiante.html`, `gestor.html` |
| **Módulo de notificaciones y alertas UI** | Emitir mensajes estandarizados de confirmación, advertencia y error (cita agendada, cupo ocupado, sesión expirada, acceso denegado). | `index.html`, `estudiante.html`, `gestor.html` |
| **Validaciones de formulario comunes** | Comprobar campos obligatorios, formato de correo institucional y rangos de fecha/hora válidos desde `app.js`. | `index.html`, `estudiante.html`, `gestor.html` |

---

## 3. Casos de Uso Principales

| Código | Nombre | Actor(es) | Flujo Normal | Flujo Alterno / Excepción |
| :--- | :--- | :--- | :--- | :--- |
| **CU-01** | Iniciar sesión y validar rol | Estudiante, Especialista, Gestor | 1. El usuario ingresa sus credenciales en `index.html`. 2. El sistema autentica contra `usuarios`. 3. Redirige a `estudiante.html` o `gestor.html` según el rol. | **Credenciales inválidas:** se rechaza el acceso y se muestra una alerta sin revelar si existe el correo. |
| **CU-02** | Configurar disponibilidad horaria | Especialista, Gestor | 1. Accede a `gestor.html`. 2. Define o edita bloques de atención en `horarios`. 3. El sistema guarda los bloques válidos y los habilita para reserva. | **Cruce con bloque existente / feriado:** el sistema bloquea el guardado y solicita ajustar el intervalo. |
| **CU-03** | Reservar cita | Estudiante | 1. Desde `estudiante.html` elige tipo de atención, especialista y bloque libre. 2. Confirma la reserva. 3. El sistema verifica disponibilidad, registra la cita en `citas` y notifica confirmación. | **Bloque ocupado simultáneamente:** la restricción de BD rechaza el duplicado, notifica al estudiante y sugiere elegir otro horario libre. |
| **CU-04** | Cancelar o reprogramar cita | Estudiante, Gestor | 1. Consulta la cita activa. 2. Solicita cancelar o cambiar de bloque indicando el motivo. 3. El sistema libera el cupo en `horarios`, actualiza `citas` y registra el cambio. | **Fuera de plazo o cita ya atendida:** el sistema impide la cancelación/reprogramación e informa la regla vigente. |
| **CU-05** | Atender cita y auditar acceso confidencial | Especialista, Gestor | 1. El especialista abre la cita asignada en `gestor.html`. 2. Registra la nota de atención confidencial. 3. El sistema guarda el registro y crea la entrada correspondiente en `auditoria`. | **Acceso sin rol autorizado:** el backend responde HTTP 403, bloquea la visualización y registra el intento en `auditoria`. |

---

## 4. Matriz de Trazabilidad Preliminar

*(Nota: confirmar IDs finales con `srs_parte_alejandro.md`, `diccionario_datos.md` y `schema.sql` antes de la compilación definitiva en Overleaf.)*

| Requerimiento (RF) | Caso de Uso (CU) | Tabla(s) / BD | Vista / Módulo |
| :--- | :--- | :--- | :--- |
| **RF-01** (Autenticación por rol) | `CU-01` | `usuarios` | `frontend/index.html` + `app.js` / API Auth |
| **RF-02** (Gestión de horarios) | `CU-02` | `horarios` | `frontend/gestor.html` + API Horarios |
| **RF-03** (Agendar cita sin cruce) | `CU-03` | `horarios`, `citas` | `frontend/estudiante.html` + API Citas |
| **RF-04** (Cancelar / reprogramar) | `CU-04` | `horarios`, `citas` | `frontend/estudiante.html`, `frontend/gestor.html` |
| **RF-05** (Registro de atención confidencial) | `CU-05` | `citas` *(o tabla de historial)* | `frontend/gestor.html` + API Atención |
| **RF-06** (Auditoría de accesos) | `CU-05` | `auditoria`, `usuarios` | Backend middleware + vista Gestor |