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
* **Portal del estudiante (`frontend/estudiante.html`):** Vista destinada al rol Estudiante para consultar disponibilidad horaria por área de atención (`Medicina General`, `Odontología` y `Psicología`), agendar citas, visualizar el estado de su agenda y cancelar citas programadas.
* **Portal de gestión y atención (`frontend/gestor.html`):** Vista orientada a los roles Especialista y Gestor para administrar agendas y bloques horarios, consultar citas asignadas, actualizar estados de cita, registrar observaciones administrativas en `historial` y revisar registros en `auditoria`.
* **Hoja de estilos global (`frontend/css/styles.css`):** Define la paleta visual, distribución responsiva y reglas de presentación consistentes entre las vistas del sistema.
* **Lógica de interacción (`frontend/js/app.js`):** Centraliza validaciones del lado del cliente, gestión de eventos de formularios y el consumo futuro de endpoints REST del backend.

### 1.2 Interfaces de Software y Comunicación
* **Comunicación Frontend ↔ Backend:** Intercambio de datos en formato JSON sobre HTTP/HTTPS (API REST alojada en `/backend`). En producción se exige cifrado en tránsito (TLS) y verificación de permisos por rol (RBAC).
* **Control de errores hacia el usuario:** Las respuestas de error del servidor (por ejemplo, intento de reserva en horario ya ocupado, falta de autenticación HTTP 401 o acceso sin rol autorizado HTTP 403) deben mostrarse mediante mensajes claros sin exponer detalles internos de la base de datos.

### 1.3 Requisitos de Usabilidad y Responsividad
* **RNF-04 (Usabilidad):** Navegación intuitiva en un máximo de 3 pasos desde la selección de área para solicitar o cancelar una cita (alineado con `srs_rnf_fabio.md`).
* **RNF-05 (Responsividad — adicional de frontend):** Adaptación visual correcta tanto en escritorio como en dispositivos móviles desde las mismas vistas base (`index.html`, `estudiante.html`, `gestor.html`), complementando los requerimientos `RNF-01` a `RNF-04`.

---

## 2. Componentes Reutilizables e Ingeniería de Dominio (ISO 7.3.1 / 7.3.3)

Para evitar código duplicado y facilitar la evolución del MVP en las Semanas 14 y 15, se identifican los siguientes componentes reutilizables del dominio de agendamiento:

| Componente reutilizable | Propósito | Vistas / módulos donde se reutiliza |
| :--- | :--- | :--- |
| **Selector / validador de bloques horarios** | Mostrar franjas disponibles y validar que no existan cruces ni reservas duplicadas en cliente antes de enviar la petición. | `estudiante.html`, `gestor.html` |
| **Módulo de notificaciones y alertas UI** | Emitir mensajes estandarizados de confirmación, advertencia y error (cita agendada, cupo ocupado, sesión expirada, HTTP 401/403). | `index.html`, `estudiante.html`, `gestor.html` |
| **Validaciones de formulario comunes** | Comprobar campos obligatorios, formato de correo institucional y rangos de fecha/hora válidos (`hora_fin > hora_inicio`) desde `app.js`. | `index.html`, `estudiante.html`, `gestor.html` |

---

## 3. Casos de Uso Principales

| Código | Nombre | Actor(es) | Flujo Normal | Flujo Alterno / Excepción |
| :--- | :--- | :--- | :--- | :--- |
| **CU-01** | Iniciar sesión y validar rol | Estudiante, Especialista, Gestor | 1. El usuario ingresa sus credenciales en `index.html`. 2. El sistema autentica contra `usuarios` y `roles`. 3. Redirige a `estudiante.html` o `gestor.html` según el rol. | **Credenciales inválidas:** se rechaza el acceso (HTTP 401) y se muestra una alerta sin revelar si existe el correo. |
| **CU-02** | Configurar disponibilidad horaria | Especialista, Gestor | 1. Accede a `gestor.html`. 2. Define o edita bloques de atención en `horarios` (campo booleano `disponible`). 3. El sistema guarda los bloques válidos y los habilita para reserva. | **Rango inválido (`hora_fin <= hora_inicio`) o bloque duplicado:** la restricción `CHECK`/`UNIQUE` bloquea el guardado y solicita ajustar el intervalo. |
| **CU-03** | Reservar cita | Estudiante | 1. Desde `estudiante.html` elige área de atención (`Medicina General`, `Odontología` o `Psicología`), especialista y bloque libre. 2. Confirma la reserva. 3. El sistema verifica disponibilidad, registra la cita en `citas` (`estado = 'Pendiente'`) y notifica confirmación. | **Bloque ocupado simultáneamente:** los índices únicos de BD sobre columnas generadas rechazan el duplicado, notifican al estudiante y sugieren otro horario libre. |
| **CU-04** | Cancelar o reprogramar cita | Estudiante, Gestor | 1. Consulta la cita activa (`Pendiente` o `Aprobada`). 2. Solicita cancelar indicando el motivo. 3. El sistema cambia el estado a `Cancelada`, libera el cupo en `horarios` (`disponible = TRUE`) y registra el cambio en `historial`. *(La reprogramación se realiza cancelando la cita actual y reservando un nuevo bloque).* | **Cita ya `Finalizada` o `Cancelada`:** el sistema impide la modificación e informa la regla vigente. |
| **CU-05** | Actualizar estado de cita y auditar acceso | Especialista, Gestor | 1. Abre la cita asignada en `gestor.html`. 2. Actualiza el estado (`Aprobada`/`Finalizada`) y registra `observacion_administrativa` en `historial` (sin historia clínica). 3. El sistema genera automáticamente el registro en `auditoria`. | **Acceso sin rol autorizado:** el backend responde HTTP 403, bloquea la operación y registra el intento en `auditoria`. |

---

## 4. Matriz de Trazabilidad

Alineada con `docs/semana-12/srs_parte_alejandro_alcance_perfiles_y_rf.md`, `docs/semana-12/srs_rnf_fabio.md` y `database/schema.sql` (MySQL 8.0).

| Requerimiento (RF) | RNF Relacionado | Caso de Uso (CU) | Tabla(s) / BD | Vista / Módulo |
| :--- | :--- | :--- | :--- | :--- |
| **RF-01** (Autenticación por rol) | `RNF-01` | `CU-01` | `usuarios`, `roles`, `auditoria` | `frontend/index.html` + `app.js` / API Auth |
| **RF-02** (Gestión de disponibilidad horaria) | `RNF-02`, `RNF-03` | `CU-02` | `especialistas`, `horarios`, `auditoria` | `frontend/gestor.html` + API Horarios |
| **RF-03** (Consulta de horarios disponibles) | `RNF-04`, `RNF-05` | `CU-03` | `horarios`, `especialistas` | `frontend/estudiante.html` |
| **RF-04** (Agendamiento con validación anti-cruce) | `RNF-02`, `RNF-04` | `CU-03` | `citas`, `estudiantes`, `horarios`, `auditoria` | `frontend/estudiante.html` + API Citas |
| **RF-05** (Cancelación y actualización de estado) | `RNF-02`, `RNF-04` | `CU-04` | `citas`, `horarios`, `historial`, `auditoria` | `frontend/estudiante.html`, `frontend/gestor.html` |
| **RF-06** (Registro de historial y auditoría) | `RNF-01`, `RNF-03` | `CU-05` | `historial`, `citas`, `auditoria` | `frontend/gestor.html` + middleware backend |