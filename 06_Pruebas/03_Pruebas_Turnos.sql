USE GestionVeterinariaGrupo18;
GO

-- ========================================
-- 1. CONSULTAR TURNOS DE UN VETERINARIO
-- ========================================

EXEC SP_ReporteTurnosPorVeterinario
    @idVeterinario = 1;
GO

-- ========================================
-- 2. REGISTRAR UN TURNO DE PRUEBA
-- ========================================
-- Se utiliza una transaccion para no guardar
-- definitivamente el nuevo turno.

BEGIN TRANSACTION;

EXEC SP_RegistrarTurno
    @idAnimal = 1,
    @idVeterinario = 1,
    @Fecha = '2026-12-15',
    @Hora = '10:00',
    @tipoTurno = 1;

-- Verificar el turno registrado
SELECT TOP (1) *
FROM Turno
ORDER BY idTurno DESC;

-- Deshacer el registro de prueba
ROLLBACK TRANSACTION;

SELECT *
FROM Turno
WHERE fecha = '2026-12-15'
  AND hora = '10:00'
  AND idAnimal = 1;


-- PRUEBA: IMPEDIR TURNOS PARA ANIMALES INACTIVOS

BEGIN TRY
    BEGIN TRANSACTION;

    -- Desactivar temporalmente a Pepito
    UPDATE Animal
    SET activo = 0
    WHERE idAnimal = 2;

    -- Intentar registrar un turno
    EXEC SP_RegistrarTurno
        @idAnimal = 2,
        @idVeterinario = 2,
        @Fecha = '2026-12-20',
        @Hora = '10:00',
        @tipoTurno = 1;

    ROLLBACK TRANSACTION;
END TRY
BEGIN CATCH
    -- Mostrar el mensaje de validacion
    SELECT ERROR_MESSAGE() AS Resultado;

    -- Deshacer los cambios
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;
END CATCH;

-- Comprobar que Pepito sigue activo
SELECT idAnimal, nombre, activo
FROM Animal
WHERE idAnimal = 2;
-- PRUEBA: IMPEDIR TURNOS PARA VETERINARIOS INACTIVOS

BEGIN TRY
    BEGIN TRANSACTION;

    -- Desactivar temporalmente al veterinario
    UPDATE Veterinario
    SET activo = 0
    WHERE idVeterinario = 2;

    -- Intentar registrar un turno
    EXEC SP_RegistrarTurno
        @idAnimal = 1,
        @idVeterinario = 2,
        @Fecha = '2026-12-20',
        @Hora = '11:00',
        @tipoTurno = 1;

    ROLLBACK TRANSACTION;
END TRY
BEGIN CATCH
    SELECT ERROR_MESSAGE() AS Resultado;

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;
END CATCH;

-- Verificar que el veterinario sigue activo
SELECT idVeterinario, idPersona, activo
FROM Veterinario
WHERE idVeterinario = 2;