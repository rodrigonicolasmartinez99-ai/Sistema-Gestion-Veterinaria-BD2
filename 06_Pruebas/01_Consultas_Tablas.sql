USE GestionVeterinariaGrupo18;
GO

-- ========================================
-- 1. PERSONAS Y ANIMALES
-- ========================================

-- Consultar personas registradas
SELECT * FROM Persona;

-- Consultar animales registrados
SELECT * FROM Animal;

-- ========================================
-- 2. VETERINARIOS Y ESPECIALIDADES
-- ========================================

-- Consultar veterinarios
SELECT * FROM Veterinario;

-- Consultar especialidades
SELECT * FROM Especialidad;

-- Consultar especialidades de veterinarios
SELECT * FROM VeterinarioEspecialidad;

-- ========================================
-- 3. TURNOS Y ATENCIONES
-- ========================================

-- Consultar turnos
SELECT * FROM Turno;

-- Consultar atenciones
SELECT * FROM Atencion;

-- ========================================
-- 4. SERVICIOS Y ESTUDIOS
-- ========================================

-- Consultar servicios
SELECT * FROM Servicio;

-- Consultar servicios por atencion
SELECT * FROM AtencionServicio;

-- Consultar estudios
SELECT * FROM Estudio;

-- ========================================
-- 5. MEDICAMENTOS
-- ========================================

-- Consultar medicamentos
SELECT * FROM Medicamento;

-- Consultar prescripciones
SELECT * FROM Prescripcion;

-- Consultar ventas de medicamentos
SELECT * FROM VentaMedicamento;

-- ========================================
-- 6. PAGOS
-- ========================================

-- Consultar pagos
SELECT * FROM Pago;

-- Consultar pagos asociados a atenciones
SELECT * FROM PagoAtencion;