USE GestionVeterinariaGrupo18;
GO

-- ========================================
-- PRUEBA DEL TRIGGER TR_DescontarStock
-- ========================================

-- 1. Consultar el stock inicial
SELECT idMedicamento, nombre, stock
FROM Medicamento
WHERE idMedicamento = 1;

-- 2. Iniciar una transaccion de prueba
BEGIN TRANSACTION;

-- Registrar una venta de 2 unidades
INSERT INTO VentaMedicamento
(idAtencion, idMedicamento, cantidad, precioUnitario)
VALUES
(1, 1, 2, 8500.00);

-- 3. Verificar que el stock disminuyo
SELECT idMedicamento, nombre, stock
FROM Medicamento
WHERE idMedicamento = 1;

-- 4. Deshacer la venta de prueba
ROLLBACK TRANSACTION;

-- 5. Comprobar que el stock se restauro
SELECT idMedicamento, nombre, stock
FROM Medicamento
WHERE idMedicamento = 1;
