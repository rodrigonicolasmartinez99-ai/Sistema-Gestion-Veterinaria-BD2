USE GestionVeterinariaGrupo18;
GO

-- ========================================
-- PRUEBA DEL TRIGGER TR_BajaLogicaAnimal
-- ========================================

-- 1. Consultar el estado inicial del animal
SELECT idAnimal, nombre, activo
FROM Animal
WHERE idAnimal = 2;

-- 2. Iniciar una transaccion de prueba
BEGIN TRANSACTION;

-- Intentar eliminar a Pepito
DELETE FROM Animal
WHERE idAnimal = 2;

-- 3. Verificar que el animal sigue existiendo
-- pero ahora tiene activo = 0
SELECT idAnimal, nombre, activo
FROM Animal
WHERE idAnimal = 2;

-- 4. Deshacer la prueba
ROLLBACK TRANSACTION;

-- 5. Comprobar que el animal vuelve a estar activo
SELECT idAnimal, nombre, activo
FROM Animal
WHERE idAnimal = 2;
