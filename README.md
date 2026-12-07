# Sistema de Gestión Veterinaria

**Trabajo Práctico Integrador — Base de Datos II**  
Tecnicatura Universitaria en Programación — UTN, Facultad Regional General Pacheco  
**Grupo 18 — Ciclo lectivo 2026**

**Integrantes:**
- Zulema Estela Cruz Ignacio — Legajo 28059
- Rodrigo Nicolás Martínez — Legajo 28057

## Descripción

Desarrollamos una base de datos para organizar la información y las operaciones de una veterinaria. Nuestro sistema permite relacionar a las personas responsables con sus mascotas, registrar veterinarios y especialidades, administrar turnos y atenciones, y llevar un registro de servicios, estudios, medicamentos y pagos.

Diseñamos el modelo relacional utilizando claves primarias y foráneas para mantener la integridad de los datos. También incorporamos restricciones, vistas, procedimientos almacenados y triggers para representar distintas reglas de funcionamiento de la veterinaria.

## Tecnologías

- **SQL Server 2022** y lenguaje **T-SQL**.
- **Visual Studio Code** para trabajar con los scripts SQL.
- **Docker** para ejecutar SQL Server durante el desarrollo.
- **diagrams.net (draw.io)** para el diagrama entidad-relación.

## Organización de los archivos

| Archivo | Contenido |
|---|---|
| `01_Tablas.sql` | Crea la base `GestionVeterinariaGrupo18` y sus 15 tablas, con relaciones y restricciones. |
| `02_Vistas.sql` | Define las tres vistas de turnos, ventas de medicamentos y estudios por animal. |
| `03_ProcedimientosAlmacenados.sql` | Contiene cuatro procedimientos para registrar turnos, consultar turnos, informar pagos y registrar pagos de atenciones. |
| `04_Triggers.sql` | Incluye el descuento automático de stock y la baja lógica de animales. |
| `05_Datos_Ejemplo.sql` | Carga los datos de ejemplo y sus relaciones. |
| `06_Pruebas/` | Contiene consultas y pruebas de vistas, procedimientos y triggers. |

## Funcionalidades implementadas

- Registro de personas, mascotas, veterinarios y especialidades.
- Gestión de turnos y atenciones veterinarias.
- Asociación de varios servicios a una misma atención, conservando el precio aplicado.
- Registro de estudios, prescripciones y ventas de medicamentos.
- Cálculo del saldo pendiente de una atención y registro de su pago.
- Reportes de turnos por veterinario y de pagos confirmados por período.
- Descuento automático del stock cuando se registra una venta.
- Baja lógica de animales para conservar su información e historial.

## Cómo ejecutar el proyecto

Para reproducir la base desde cero, utilizamos una instancia de **SQL Server** y ejecutamos estos scripts en el orden indicado:

1. `01_Tablas.sql`
2. `02_Vistas.sql`
3. `03_ProcedimientosAlmacenados.sql`
4. `04_Triggers.sql`
5. `05_Datos_Ejemplo.sql`

El primer script crea la base de datos **`GestionVeterinariaGrupo18`**. Por eso, este orden está pensado para una base que todavía no exista. La carga de ejemplos también está preparada para ejecutarse una vez sobre esa base nueva.

Después de cargar los datos, podemos utilizar los archivos de **`06_Pruebas/`** para consultar los registros y comprobar los procedimientos y triggers. Las pruebas que realizan cambios utilizan transacciones con `ROLLBACK` para revertirlos.

## Datos de ejemplo

Preparamos registros de responsables, mascotas, veterinarios, especialidades, turnos y atenciones, junto con servicios, estudios, medicamentos, prescripciones, ventas y pagos. La carga inicial incluye **4 mascotas, 4 veterinarios y 4 atenciones**; también permite mostrar varias especialidades por veterinario y varios servicios asociados a una atención.

## Diagrama entidad-relación

El modelo está compuesto por **15 tablas** relacionadas mediante claves primarias y foráneas.

[Consultar el DER interactivo](https://viewer.diagrams.net/?tags=%7B%7D&lightbox=1&viewer-ui=classic&highlight=0000ff&edit=_blank&layers=1&nav=1&title=DER%20Actualizado%20Veterinaria.drawio&dark=auto#Uhttps%3A%2F%2Fdrive.google.com%2Fuc%3Fid%3D1dlxXyvJVvuP8WJedDWkyIwuCRfAMNWrV%26export%3Ddownload)

---

Proyecto realizado como parte de la materia **Base de Datos II** de la **Tecnicatura Universitaria en Programación**, UTN FRGP.
