# Sistema de Gestion de Citas en Bienestar Estudiantil - Grupo 7

Prototipo funcional web para la gestion y agendamiento confidencial de citas medicas, odontologicas y psicologicas en la unidad de Bienestar Estudiantil de la Facultad de Ingenieria de Sistemas, desarrollado bajo los procesos del ciclo de vida del software del estandar internacional **ISO/IEC/IEEE 12207:2008**.

## Datos Institucionales y Academicos

| Parametro | Detalle |
| :--- | :--- |
| **Institucion** | Escuela Politecnica Nacional (EPN) |
| **Facultad** | Facultad de Ingenieria de Sistemas |
| **Carrera** | Computacion |
| **Asignatura** | Ingenieria de Software I (Codigo: ICCD512) |
| **Periodo Academico** | 2026-B - Paralelo GR1CC |
| **Docente Titular** | Ing. Marcos Raul Cordova Bayas |
| **Estandar Metodologico** | ISO/IEC/IEEE 12207:2008 |
| **Duracion del Proyecto** | 8 Semanas (Semana 9 a Semana 16) |

## Problema y Objetivo del Sistema

El proceso actual de solicitud y asignacion de citas en Bienestar Estudiantil presenta cuellos de botella operativos, filas de espera, baja visibilidad de horarios y riesgos en la confidencialidad de las solicitudes. 

El objetivo del sistema es proveer una plataforma web centralizada que automatice el agendamiento y aplique validaciones estrictas en el servidor para impedir cruces de horarios entre especialistas, reservas duplicadas por un mismo estudiante y exceso de cupos disponibles.

## Alcance del Minimo Producto Viable (MVP)

### Incluido en el alcance
- **Gestion de Usuarios y Roles:** Registro e inicio de sesion seguro con control de acceso diferenciado para Administrador/Gestor y Usuario/Estudiante.
- **Gestion de Catalogos y Disponibilidad:** Operaciones CRUD para especialistas, areas de atencion (Medicina General, Odontologia, Psicologia) y franjas horarias.
- **Agendamiento y Validaciones de Negocio:** Reserva, reprogramacion y cancelacion en linea con bloqueo automatico en servidor ante conflictos de horario o duplicidad.
- **Historial y Reportes Basicos:** Consulta del estado de solicitudes (Pendiente, Aprobada, Finalizada, Cancelada) y reporte resumen de atenciones por especialidad y rango de fechas.

### Excluido del alcance
- Almacenamiento de Historia Clinica Electronica (diagnosticos medicos, evoluciones, odontogramas o expedientes psicologicos).
- Envio de notificaciones mediante canales externos de pago (SMS o WhatsApp).
- Integracion directa en tiempo real con bases de datos productivas externas de la EPN (como SAEw o correo institucional).

## Equipo de Trabajo y Distribucion de Roles

| Integrante | Rol Asignado | Responsabilidades Principales |
| :--- | :--- | :--- |
| **David Alejandro Lopez Meza** | Coordinador del Proyecto y Analista de Requerimientos | Organizacion del equipo, seguimiento del cronograma, levantamiento de necesidades, documentacion de requerimientos (SRS) y reglas de negocio. |
| **Tamara Judith Benavidez Salazar** | Disenadora del Sistema y Responsable de Base de Datos | Elaboracion de diagramas del sistema, arquitectura, diseno logico y fisico de la base de datos relacional y matriz de riesgos. |
| **Christopher Alexander Criollo Paredes** | Desarrollador Frontend y Disenador UI/UX | Diseno de prototipos navegables (mockups) e implementacion de las interfaces web, formularios y vistas de disponibilidad. |
| **Fabio Dilan Pillajo Sotalin** | Desarrollador Backend y Responsable de Pruebas (QA) | Configuracion del repositorio Git, implementacion de la logica del servidor, autenticacion, validaciones de negocio y ejecucion de pruebas. |

## Estructura del Repositorio

```text
citas_bienestar_estudiantil_G7/
├── .gitignore          # Exclusiones de control de versiones
├── README.md           # Documentacion general del proyecto
├── backend/            # Arquitectura por capas del servidor y reglas de negocio
│   └── src/
│       ├── config/         # Configuracion y conexion a base de datos
│       ├── controllers/    # Controladores de peticiones HTTP
│       ├── middlewares/    # Autenticacion y autorizacion por roles
│       ├── models/         # Entidades y acceso a datos
│       ├── routes/         # Definicion de endpoints REST
│       └── services/       # Validaciones de negocio y control de cruces
├── database/           # Diagramas y scripts SQL de la base de datos
├── docs/               # Entregables documentales por hitos semanales
│   ├── semana-09/          # Acta de Constitucion del Proyecto
│   └── semana-11/          # Cronograma de Planificacion y Matriz de Riesgos
├── frontend/           # Prototipos UI/UX e interfaz web cliente
└── tests/              # Casos de prueba funcionales, de integracion y seguridad
```
