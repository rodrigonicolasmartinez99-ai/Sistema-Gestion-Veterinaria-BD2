
USE GestionVeterinariaGrupo18;
GO

-- 1. REGISTRAR TURNO
-- Valida que el animal y el veterinario existan antes de registrar el turno.

-- 1. REGISTRAR TURNO
-- Verifica que el animal y el veterinario existan
-- y esten activos antes de registrar el turno.

CREATE OR ALTER PROCEDURE SP_RegistrarTurno
    @idAnimal INT,
    @idVeterinario INT,
    @Fecha DATE,
    @Hora TIME,
    @tipoTurno INT
AS
BEGIN
    SET NOCOUNT ON;

    -- Validar existencia del animal
    IF NOT EXISTS (
        SELECT 1 FROM Animal
        WHERE idAnimal = @idAnimal
    )
    BEGIN
        THROW 50001, 'El animal no existe', 1;
    END;

    -- Validar existencia del veterinario
    IF NOT EXISTS (
        SELECT 1 FROM Veterinario
        WHERE idVeterinario = @idVeterinario
    )
    BEGIN
        THROW 50002, 'El veterinario no existe', 1;
    END;

    -- Evitar turnos para animales inactivos
    IF EXISTS (
        SELECT 1 FROM Animal
        WHERE idAnimal = @idAnimal AND activo = 0
    )
    BEGIN
        THROW 50007, 'El animal esta inactivo', 1;
    END;

    -- Evitar turnos para veterinarios inactivos
    IF EXISTS (
        SELECT 1 FROM Veterinario
        WHERE idVeterinario = @idVeterinario AND activo = 0
    )
    BEGIN
        THROW 50008, 'El veterinario esta inactivo', 1;
    END;

    -- Registrar el turno
    INSERT INTO Turno
        (idAnimal, idVeterinario, fecha, hora, tipoTurno)
    VALUES
        (@idAnimal, @idVeterinario, @Fecha, @Hora, @tipoTurno);
END;
GO

-- 2. REPORTE DE TURNOS POR VETERINARIO
-- Muestra los turnos asignados a un veterinario.

CREATE OR ALTER PROCEDURE SP_ReporteTurnosPorVeterinario
    @idVeterinario INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        T.idTurno,
        A.nombre,
        T.fecha,
        T.hora
    FROM Turno AS T
    INNER JOIN Animal AS A
        ON T.idAnimal = A.idAnimal
    WHERE T.idVeterinario = @idVeterinario;
END;
GO

-- 3. REPORTE DE PAGOS
-- Muestra los pagos confirmados dentro de un periodo
-- y calcula el total recaudado.
-- Los pagos anulados no se incluyen.

CREATE OR ALTER PROCEDURE SP_ReportePagos
    @FechaInicio DATE,
    @FechaFin DATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Validar el rango de fechas
    IF @FechaInicio IS NULL
       OR @FechaFin IS NULL
       OR @FechaInicio > @FechaFin
    BEGIN
        THROW 50009, 'El rango de fechas no es valido', 1;
    END;

    -- Consultar los pagos confirmados
    SELECT
        idPago,
        fechaPago,
        monto
    FROM Pago
    WHERE fechaPago >= @FechaInicio
      AND fechaPago < DATEADD(DAY, 1, @FechaFin)
      AND estadoPago = 1
    ORDER BY fechaPago, idPago;

    -- Calcular el total recaudado
    SELECT
        COALESCE(SUM(monto), 0) AS TotalRecaudado
    FROM Pago
    WHERE fechaPago >= @FechaInicio
      AND fechaPago < DATEADD(DAY, 1, @FechaFin)
      AND estadoPago = 1;
END;
GO

-- 4. REGISTRAR PAGO DE ATENCION
-- Calcula el saldo pendiente y registra el pago completo.

CREATE OR ALTER PROCEDURE SP_RegistrarPagoAtencion
    @idAtencion INT,
    @medioPago INT
AS
BEGIN
    SET NOCOUNT ON;

    -- Validar que exista la atencion.
    IF NOT EXISTS (
        SELECT 1
        FROM Atencion
        WHERE idAtencion = @idAtencion
    )
    BEGIN
        THROW 50003, 'La atencion no existe', 1;
    END;

    -- Validar el medio de pago.
    IF @medioPago IS NULL OR @medioPago NOT IN (1, 2, 3)
    BEGIN
        THROW 50005, 'El medio de pago no es valido', 1;
    END;

    -- Calcular el total de servicios.
    DECLARE @TotalServicios DECIMAL(12,2);

    SELECT @TotalServicios =
        COALESCE(SUM(precioAplicado), 0)
    FROM AtencionServicio
    WHERE idAtencion = @idAtencion;

    -- Calcular el total de estudios realizados.
    DECLARE @TotalEstudios DECIMAL(12,2);

    SELECT @TotalEstudios =
        COALESCE(SUM(precio), 0)
    FROM Estudio
    WHERE idAtencion = @idAtencion
      AND estado = 2;

    -- Calcular los medicamentos vendidos.
    DECLARE @TotalMedicamentos DECIMAL(12,2);

    SELECT @TotalMedicamentos =
        COALESCE(SUM(cantidad * precioUnitario), 0)
    FROM VentaMedicamento
    WHERE idAtencion = @idAtencion;

    -- Calcular el costo total de la atencion.
    DECLARE @TotalAtencion DECIMAL(12,2);

    SET @TotalAtencion =
        @TotalServicios + @TotalEstudios + @TotalMedicamentos;

    -- Descontar los pagos anteriores confirmados.
    DECLARE @TotalPagado DECIMAL(12,2);

    SELECT @TotalPagado =
        COALESCE(SUM(PA.montoAplicado), 0)
    FROM PagoAtencion AS PA
    INNER JOIN Pago AS P
        ON PA.idPago = P.idPago
    WHERE PA.idAtencion = @idAtencion
      AND P.estadoPago = 1;

    -- Calcular el saldo pendiente.
    DECLARE @SaldoPendiente DECIMAL(12,2);

    SET @SaldoPendiente =
        @TotalAtencion - @TotalPagado;

    IF @SaldoPendiente <= 0
    BEGIN
        THROW 50006, 'La atencion no tiene saldo pendiente', 1;
    END;

    -- Registrar el pago y relacionarlo con la atencion.
    BEGIN TRY
        BEGIN TRANSACTION;

        INSERT INTO Pago (monto, medioPago)
        VALUES (@SaldoPendiente, @medioPago);

        DECLARE @idPago INT;
        SET @idPago = SCOPE_IDENTITY();

        INSERT INTO PagoAtencion
            (idPago, idAtencion, montoAplicado)
        VALUES
            (@idPago, @idAtencion, @SaldoPendiente);

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;
    END CATCH;
END;

