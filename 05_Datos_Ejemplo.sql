USE GestionVeterinariaGrupo18
GO

-- 1. PERSONA
-- 4 responsables de animales y 4 veterinarios.

INSERT INTO Persona
(dni, nombre, apellido, fechaNacimiento, telefono, mail, domicilio, localidad, activo)
VALUES
('30000001', 'Ana', 'Gomez', '1990-05-12', '1123450001', 'ana@gmail.com', 'San Martin 123', 'Tigre', 1),
('30000002', 'Marta', 'Lopez', '1985-08-20', '1123450002', 'marta@gmail.com', 'Belgrano 456', 'Pacheco', 1),
('30000003', 'Juan', 'Perez', '1992-03-15', '1123450003', 'juan@gmail.com', 'Mitre 789', 'Don Torcuato', 1),
('30000004', 'Sofia', 'Ramirez', '1995-11-10', '1123450004', 'sofia@gmail.com', 'Rivadavia 321', 'Tigre', 1),
('30000005', 'Laura', 'Fernandez', '1988-06-25', '1123450005', 'laura@gmail.com', 'Italia 654', 'Pacheco', 1),
('30000006', 'Diego', 'Torres', '1983-09-14', '1123450006', 'diego@gmail.com', 'Moreno 987', 'Tigre', 1),
('30000007', 'Paula', 'Castro', '1991-02-18', '1123450007', 'paula@gmail.com', 'Sarmiento 147', 'Benavidez', 1),
('30000008', 'Martin', 'Silva', '1986-12-05', '1123450008', 'martin@gmail.com', 'Saavedra 258', 'Pacheco', 1);
-- 2. ANIMAL
-- Cada animal tiene una persona responsable.

INSERT INTO Animal
(idPersonaResponsable, nombre, especie, raza, sexo, fechaNacimiento, activo)
VALUES
(1, 'Luna', 'Perro', 'Labrador', 'Hembra', '2021-04-15', 1),
(2, 'Pepito', 'Perro', 'Caniche', 'Macho', '2022-08-10', 1),
(3, 'Michi', 'Gato', 'Siames', 'Hembra', '2023-02-20', 1),
(4, 'Canela', 'Perro', 'Mestizo', 'Hembra', '2020-11-05', 1);

-- 3. VETERINARIO
-- Cada veterinario se relaciona con una persona.
-- Utilizamos las personas con ID del 5 al 8.

INSERT INTO Veterinario
(idPersona, matricula, titulo, universidad, activo)
VALUES
(5, 'MP1001', 'Medica Veterinaria', 'UBA', 1),
(6, 'MP1002', 'Medico Veterinario', 'UNLP', 1),
(7, 'MP1003', 'Medica Veterinaria', 'UBA', 1),
(8, 'MP1004', 'Medico Veterinario', 'UNLP', 1);
-- 4. ESPECIALIDAD
-- Especialidades disponibles en la veterinaria.

INSERT INTO Especialidad
(nombre, descripcion)
VALUES
('Clinica General', 'Atencion primaria y controles generales de animales'),
('Dermatologia', 'Diagnostico y tratamiento de enfermedades de la piel'),
('Cirugia', 'Procedimientos quirurgicos veterinarios'),
('Cardiologia', 'Diagnostico y tratamiento de enfermedades cardiacas');
-- 5. VETERINARIOESPECIALIDAD
-- Relaciona cada veterinario con sus especialidades.
-- Un veterinario puede tener varias especialidades.

INSERT INTO VeterinarioEspecialidad
(idVeterinario, idEspecialidad)
VALUES
(1, 1), -- Laura - Clinica General
(2, 2), -- Diego - Dermatologia
(3, 3), -- Paula - Cirugia
(4, 4), -- Martin - Cardiologia
(1, 2), -- Laura - Dermatologia
(3, 1); -- Paula - Clinica General
-- 6. TURNO
-- Registra turnos para los 4 animales.
-- Estado: 1 Pendiente, 2 Cancelado,
-- 3 Reprogramado, 4 Atendido.
-- Tipo: 1 Consulta programada, 2 Urgencia.

INSERT INTO Turno
(idAnimal, idVeterinario, fecha, hora, estado, tipoTurno)
VALUES
(1, 1, '2026-12-10', '09:00', 4, 1), -- Luna
(2, 2, '2026-12-11', '10:30', 4, 1), -- Pepito
(3, 3, '2026-12-12', '11:00', 4, 2), -- Michi
(4, 4, '2026-12-13', '15:00', 4, 1); -- Canela
-- 7. ATENCION
-- Registra las consultas realizadas en cada turno.
-- Prioridad: 1 Baja, 2 Normal, 3 Alta.

INSERT INTO Atencion
(idTurno, motivoConsulta, prioridad, peso,
 temperatura, frecuenciaCardiaca, diagnostico)
VALUES
(1, 'Control general y vacunacion', 2, 24.50, 38.5, 90,
 'Animal en buen estado general'),

(2, 'Picazon y enrojecimiento de la piel', 2, 6.80, 38.7, 105,
 'Dermatitis alergica'),

(3, 'Vomitos y falta de apetito', 3, 4.20, 39.2, 145,
 'Gastroenteritis'),

(4, 'Control cardiologico', 2, 18.30, 38.6, 95,
 'Soplo cardiaco leve');
 -- 8. SERVICIO
-- Servicios veterinarios disponibles.

INSERT INTO Servicio
(nombre, descripcion, precioActual, activo)
VALUES
('Consulta general', 'Evaluacion clinica y control general del animal', 15000.00, 1),
('Desparasitacion', 'Tratamiento para eliminar parasitos internos', 12000.00, 1),
('Consulta dermatologica', 'Evaluacion y tratamiento de problemas de la piel', 20000.00, 1),
('Control cardiologico', 'Evaluacion del funcionamiento del corazon', 25000.00, 1);

-- 9. ATENCIONSERVICIO
-- Relaciona las atenciones con los servicios realizados.
-- Una atencion puede incluir varios servicios.
-- Conserva el precio aplicado al momento de la atencion.

INSERT INTO AtencionServicio
(idAtencion, idServicio, precioAplicado)
VALUES
(1, 1, 15000.00), -- Luna: Consulta general
(1, 2, 12000.00), -- Luna: Desparasitacion
(2, 3, 20000.00), -- Pepito: Consulta dermatologica
(3, 1, 15000.00), -- Michi: Consulta general
(4, 4, 25000.00), -- Canela: Control cardiologico
(4, 1, 15000.00); -- Canela: Consulta general

-- 10. ESTUDIO
-- Registra los estudios solicitados en las atenciones.
-- Estado: 1 Solicitado, 2 Realizado, 3 Cancelado.

INSERT INTO Estudio
(idAtencion, tipoEstudio, fechaSolicitud, resultado, estado, precio)
VALUES
(1, 'Analisis de sangre', '2026-12-10',
 'Valores dentro de los parametros normales', 2, 18000.00),

(2, 'Raspado cutaneo', '2026-12-11',
 'Presencia de dermatitis alergica', 2, 12000.00),

(3, 'Ecografia abdominal', '2026-12-12',
 'Inflamacion gastrointestinal leve', 2, 25000.00),

(4, 'Ecocardiograma', '2026-12-13',
 'Soplo cardiaco leve', 2, 35000.00);

-- 11. MEDICAMENTO
-- Medicamentos disponibles en la veterinaria.
-- El stock se actualiza mediante el trigger TR_DescontarStock.

INSERT INTO Medicamento
(nombre, tipo, presentacion, precioVenta, stock, activo)
VALUES
('Amoxicilina', 'Antibiotico', 'Comprimidos 250 mg', 8500.00, 40, 1),
('Prednisolona', 'Antiinflamatorio', 'Comprimidos 5 mg', 6500.00, 30, 1),
('Metoclopramida', 'Antiemetico', 'Solucion oral 10 mg/ml', 7200.00, 25, 1),
('Furosemida', 'Diuretico', 'Comprimidos 40 mg', 5800.00, 35, 1);

-- 12. PRESCRIPCION
-- Registra los medicamentos recetados durante cada atencion.

INSERT INTO Prescripcion
(idAtencion, idMedicamento, frecuencia, duracion, indicaciones)
VALUES
(1, 1, 'Cada 12 horas', '7 dias',
 'Administrar segun indicacion veterinaria'),

(2, 2, 'Cada 24 horas', '5 dias',
 'Administrar con alimento segun indicacion veterinaria'),

(3, 3, 'Cada 8 horas', '3 dias',
 'Administrar segun indicacion veterinaria'),

(4, 4, 'Cada 12 horas', '10 dias',
 'Controlar la evolucion y seguir indicacion veterinaria');

 -- 13. VENTAMEDICAMENTO
-- Registra los medicamentos vendidos en cada atencion.
-- El trigger TR_DescontarStock descontara las cantidades del stock.

INSERT INTO VentaMedicamento
(idAtencion, idMedicamento, cantidad, precioUnitario)
VALUES
(1, 1, 2, 8500.00), -- Luna: Amoxicilina
(2, 2, 1, 6500.00), -- Pepito: Prednisolona
(3, 3, 2, 7200.00), -- Michi: Metoclopramida
(4, 4, 1, 5800.00); -- Canela: Furosemida

-- 14. PAGO
-- Registra pagos parciales de las atenciones.
-- Medio: 1 Efectivo, 2 Debito, 3 Transferencia.
-- Estado: 1 Registrado, 2 Anulado.

INSERT INTO Pago
(fechaPago, monto, medioPago, estadoPago)
VALUES
('2026-12-10 10:00:00', 20000.00, 1, 1), -- Luna
('2026-12-11 11:00:00', 15000.00, 2, 1), -- Pepito
('2026-12-12 12:00:00', 30000.00, 3, 1), -- Michi
('2026-12-13 16:00:00', 40000.00, 1, 1); -- Canela
-- 15. PAGOATENCION
-- Relaciona cada pago con su atencion.
-- Registra el importe aplicado a cada atencion.

INSERT INTO PagoAtencion
(idPago, idAtencion, montoAplicado)
VALUES
(1, 1, 20000.00), -- Luna
(2, 2, 15000.00), -- Pepito
(3, 3, 30000.00), -- Michi
(4, 4, 40000.00); -- Canela
