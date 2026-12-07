USE GestionVeterinariaGrupo18;
GO

-- 1. TURNOS Y VETERINARIOS
CREATE VIEW VistaTurnosVeterinarios
AS
SELECT
    T.idTurno,
    A.nombre AS Mascota,
    V.idVeterinario,
    P.nombre AS NombreVeterinario,
    P.apellido AS ApellidoVeterinario
FROM Turno AS T
INNER JOIN Animal AS A
    ON T.idAnimal = A.idAnimal
INNER JOIN Veterinario AS V
    ON T.idVeterinario = V.idVeterinario
INNER JOIN Persona AS P
    ON V.idPersona = P.idPersona;
GO

-- 2. VENTA DE MEDICAMENTOS
CREATE VIEW VistaVentaMedicamentos
AS
SELECT
    M.nombre AS Medicamento,
    V.cantidad,
    V.precioUnitario
FROM VentaMedicamento AS V
INNER JOIN Medicamento AS M
    ON V.idMedicamento = M.idMedicamento;
GO

-- 3. ESTUDIOS DE ANIMALES
CREATE VIEW VistaEstudiosAnimales
AS
SELECT
    AN.nombre AS Animal,
    E.idEstudio,
    E.tipoEstudio,
    CASE E.estado
        WHEN 1 THEN 'Solicitado'
        WHEN 2 THEN 'Realizado'
        WHEN 3 THEN 'Cancelado'
    END AS Estado
FROM Estudio AS E
INNER JOIN Atencion AS A
    ON E.idAtencion = A.idAtencion
INNER JOIN Turno AS T
    ON A.idTurno = T.idTurno
INNER JOIN Animal AS AN
    ON T.idAnimal = AN.idAnimal;
