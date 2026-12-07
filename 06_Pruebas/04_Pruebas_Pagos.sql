USE GestionVeterinariaGrupo18;
GO

-- ========================================
-- 1. REPORTE DE PAGOS POR FECHA
-- ========================================

EXEC SP_ReportePagos
    @FechaInicio = '2026-12-10',
    @FechaFin = '2026-12-13';
GO

-- ========================================
-- 2. REGISTRAR PAGO DE UNA ATENCION
-- ========================================
-- Probamos el cobro del saldo pendiente.
-- ROLLBACK evita guardar cambios definitivos.

BEGIN TRANSACTION;

EXEC SP_RegistrarPagoAtencion
    @idAtencion = 1,
    @medioPago = 1;

-- Verificar los pagos de la atencion
SELECT
    P.idPago,
    P.fechaPago,
    P.monto,
    P.medioPago,
    PA.idAtencion,
    PA.montoAplicado
FROM Pago AS P
INNER JOIN PagoAtencion AS PA
    ON P.idPago = PA.idPago
WHERE PA.idAtencion = 1;

-- Deshacer el pago de prueba
ROLLBACK TRANSACTION;

SELECT *
FROM Pago
WHERE idPago = 6;

SELECT
    COUNT(*) AS CantidadPagos,
    SUM(montoAplicado) AS TotalPagado
FROM PagoAtencion
WHERE idAtencion = 1;