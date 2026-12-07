USE GestionVeterinariaGrupo18;
GO

-- 1. DESCONTAR STOCK
-- Descuenta automaticamente el stock al registrar una venta.
-- Impide la venta cuando no hay unidades suficientes.

CREATE OR ALTER TRIGGER TR_DescontarStock
ON VentaMedicamento
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM Medicamento AS M
        INNER JOIN (
            SELECT idMedicamento,
                   SUM(cantidad) AS TotalVendido
            FROM inserted
            GROUP BY idMedicamento
        ) AS V
            ON M.idMedicamento = V.idMedicamento
        WHERE M.stock < V.TotalVendido
    )
    BEGIN
        THROW 50001, 'Stock insuficiente para realizar la venta.', 1;
    END;

    UPDATE M
    SET M.stock = M.stock - V.TotalVendido
    FROM Medicamento AS M
    INNER JOIN (
        SELECT idMedicamento,
               SUM(cantidad) AS TotalVendido
        FROM inserted
        GROUP BY idMedicamento
    ) AS V
        ON M.idMedicamento = V.idMedicamento;
END;
GO

-- 2. BAJA LOGICA DE ANIMALES
-- Evita eliminar fisicamente un animal.
-- Lo marca como inactivo para conservar su historial.

CREATE OR ALTER TRIGGER TR_BajaLogicaAnimal
ON Animal
INSTEAD OF DELETE
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE A
    SET A.activo = 0
    FROM Animal AS A
    INNER JOIN deleted AS D
        ON A.idAnimal = D.idAnimal;
END;
SELECT DB_NAME() AS BaseActual;
