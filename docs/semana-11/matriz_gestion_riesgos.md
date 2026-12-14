# Matriz de Gestión de Riesgos

## Proyecto

Sistema de gestión de citas en Bienestar Estudiantil.

## Responsable

Tamara Benavidez - Diseñadora del sistema y responsable de BD.

## Objetivo

Identificar los riesgos que podrían afectar el desarrollo del proyecto y establecer acciones para prevenirlos o reducir sus consecuencias.

## Escala de valoración

- Probabilidad: 1 = Baja, 2 = Media, 3 = Alta.
- Impacto: 1 = Bajo, 2 = Medio, 3 = Alto.
- Nivel de riesgo: Probabilidad × Impacto.
- Clasificación: 1–2 Bajo, 3–4 Medio, 6–9 Alto.

## Identificación y evaluación de riesgos

| Código | Riesgo | Probabilidad | Impacto | Nivel |
| ------ | ------ | ----------- | ------- | ----- |
| R01 | Información desactualizada sobre la disponibilidad de los especialistas. | 3 | 3 | 9 - Alto |
| R02 | Problemas de integración entre los módulos del sistema. | 2 | 3 | 6 - Alto |
| R03 | Pérdida de información por errores en la base de datos. | 2 | 3 | 6 - Alto |
| R04 | Errores en el diseño de la base de datos que provoquen registros duplicados o inconsistencias. | 2 | 3 | 6 - Alto |
| R05 | Acceso no autorizado a información confidencial de los estudiantes. | 2 | 3 | 6 - Alto |
| R06 | Retrasos por falta de experiencia en las tecnologías seleccionadas. | 3 | 2 | 6 - Alto |

## Acciones de prevención y contingencia

| Código | Prevención | Contingencia |
| ------ | --------- | ------------ |
| R01 | Mantener actualizados los horarios y validar la disponibilidad antes de reservar. | Corregir los horarios y coordinar la reprogramación de las citas afectadas. |
| R02 | Definir cómo se comunicarán los módulos y realizar integraciones progresivas. | Revisar las interfaces, corregir errores y repetir las pruebas. |
| R03 | Realizar copias de seguridad y comprobar las operaciones de la base de datos. | Recuperar la información desde la última copia de seguridad disponible y verificarla. |
| R04 | Revisar el modelo de datos, las claves primarias, foráneas y restricciones. | Corregir la estructura y los registros afectados, y ejecutar nuevas pruebas. |
| R05 | Establecer permisos según los roles y limitar el acceso a información confidencial. | Revisar los permisos, identificar el acceso indebido y aplicar las correcciones necesarias. |
| R06 | Distribuir las tareas según los conocimientos del equipo y compartir documentación. | Reorganizar las actividades y brindar apoyo para recuperar el tiempo previsto. |

## Seguimiento

La matriz será revisada durante el desarrollo del proyecto. Si aparecen nuevos riesgos o cambian los existentes, se actualizará su valoración y las acciones correspondientes.
