USE GestionVeterinariaGrupo18;
GO

-- ========================================
-- 1. PERSONAS Y ANIMALES
-- ========================================

-- Consultar personas registradas
SELECT
    P.idPersona,
    P.dni,
    P.nombre,
    P.apellido,
    P.fechaNacimiento,
    P.telefono,
    P.mail,
    P.domicilio,
    P.localidad,
    CASE P.activo
        WHEN 1 THEN 'Activo'
        WHEN 0 THEN 'Inactivo'
    END AS activo
FROM Persona AS P;

-- Consultar animales registrados
SELECT
    A.idAnimal,
    A.idPersonaResponsable,
    A.nombre,
    A.especie,
    A.raza,
    A.sexo,
    A.fechaNacimiento,
    CASE A.activo
        WHEN 1 THEN 'Activo'
        WHEN 0 THEN 'Inactivo'
    END AS activo
FROM Animal AS A;

-- Consultar mascotas con sus responsables
SELECT
    P.nombre AS Responsable,
    P.apellido,
    A.nombre AS Mascota,
    A.especie
FROM Persona AS P
INNER JOIN Animal AS A
    ON P.idPersona = A.idPersonaResponsable;


-- ========================================
-- 2. VETERINARIOS Y ESPECIALIDADES
-- ========================================

-- Consultar veterinarios registrados
SELECT
    V.idVeterinario,
    V.idPersona,
    V.matricula,
    V.titulo,
    V.universidad,
    CASE V.activo
        WHEN 1 THEN 'Activo'
        WHEN 0 THEN 'Inactivo'
    END AS activo
FROM Veterinario AS V;

-- Consultar especialidades
SELECT * FROM Especialidad;

-- Consultar especialidades de veterinarios
SELECT * FROM VeterinarioEspecialidad;


-- ========================================
-- 3. TURNOS Y ATENCIONES
-- ========================================

-- Consultar turnos
-- Estado: 1 Pendiente, 2 Cancelado,
-- 3 Reprogramado, 4 Atendido.
-- Tipo: 1 Consulta programada, 2 Urgencia.

SELECT
    T.idTurno,
    T.idAnimal,
    T.idVeterinario,
    T.fecha,
    T.hora,
    CASE T.estado
        WHEN 1 THEN 'Pendiente'
        WHEN 2 THEN 'Cancelado'
        WHEN 3 THEN 'Reprogramado'
        WHEN 4 THEN 'Atendido'
    END AS estado,
    CASE T.tipoTurno
        WHEN 1 THEN 'Consulta programada'
        WHEN 2 THEN 'Urgencia'
    END AS tipoTurno
FROM Turno AS T;

-- Prueba de LEFT JOIN con un turno pendiente
BEGIN TRANSACTION;

-- Crear temporalmente un turno para Luna
IF COLUMNPROPERTY(OBJECT_ID('dbo.Turno'), 'idTurno', 'IsIdentity') = 1
BEGIN
    INSERT INTO Turno
        (idAnimal, idVeterinario, fecha, hora, estado, tipoTurno)
    VALUES
        (1, 1, '2026-12-15', '09:30', 1, 1);
END
ELSE
BEGIN
    INSERT INTO Turno
        (idTurno, idAnimal, idVeterinario, fecha, hora, estado, tipoTurno)
    VALUES
        (5, 1, 1, '2026-12-15', '09:30', 1, 1);
END;

-- Mostrar turnos con y sin atención
SELECT
    T.idTurno,
    A.nombre AS Mascota,
    P.nombre AS Veterinario,
    P.apellido AS ApellidoVeterinario,
    T.fecha,
    T.hora,
    AT.motivoConsulta,
    AT.diagnostico
FROM Turno AS T
INNER JOIN Animal AS A
    ON T.idAnimal = A.idAnimal
INNER JOIN Veterinario AS V
    ON T.idVeterinario = V.idVeterinario
INNER JOIN Persona AS P
    ON V.idPersona = P.idPersona
LEFT JOIN Atencion AS AT
    ON T.idTurno = AT.idTurno
ORDER BY T.fecha, T.hora;

-- Deshacer el turno temporal
ROLLBACK TRANSACTION;

-- Consultar atenciones
-- Prioridad: 1 Baja, 2 Normal, 3 Alta.

SELECT
    A.idAtencion,
    A.idTurno,
    A.motivoConsulta,
    CASE A.prioridad
        WHEN 1 THEN  'Baja'
        WHEN 2 THEN 'Normal'
        WHEN 3 THEN 'Alta'
    END AS prioridad,
    A.peso,
    A.temperatura,
    A.frecuenciaCardiaca,
    A.diagnostico
FROM Atencion AS A;


-- ========================================
-- 4. SERVICIOS Y ESTUDIOS
-- ========================================

-- Consultar servicios registrados
SELECT
    S.idServicio,
    S.nombre,
    S.descripcion,
    S.precioActual,
    CASE S.activo
        WHEN 1 THEN 'Activo'
        WHEN 0 THEN 'Inactivo'
    END AS activo
FROM Servicio AS S;

-- Consultar servicios por atencion
SELECT * FROM AtencionServicio;

-- Consultar estudios
-- Estado: 1 Solicitado, 2 Realizado, 3 Cancelado.

SELECT
    E.idEstudio,
    E.idAtencion,
    E.tipoEstudio,
    E.fechaSolicitud,
    E.resultado,
    CASE E.estado
        WHEN 1 THEN 'Solicitado'
        WHEN 2 THEN 'Realizado'
        WHEN 3 THEN 'Cancelado'
    END AS estado,
    E.precio
FROM Estudio AS E;


-- ========================================
-- 5. MEDICAMENTOS
-- ========================================

-- Consultar medicamentos registrados
SELECT
    M.idMedicamento,
    M.nombre,
    M.tipo,
    M.presentacion,
    M.precioVenta,
    M.stock,
    CASE M.activo
        WHEN 1 THEN 'Activo'
        WHEN 0 THEN 'Inactivo'
    END AS activo
FROM Medicamento AS M;

-- Consultar prescripciones
SELECT * FROM Prescripcion;

-- Consultar ventas de medicamentos
SELECT * FROM VentaMedicamento;


-- ========================================
-- 6. PAGOS
-- ========================================

-- Consultar pagos
-- Medio: 1 Efectivo, 2 Debito, 3 Transferencia.
-- Estado: 1 Registrado, 2 Anulado.

SELECT
    P.idPago,
    P.fechaPago,
    P.monto,
    CASE P.medioPago
        WHEN 1 THEN 'Efectivo'
        WHEN 2 THEN 'Debito'
        WHEN 3 THEN 'Transferencia'
    END AS medioPago,
    CASE P.estadoPago
        WHEN 1 THEN 'Registrado'
        WHEN 2 THEN 'Anulado'
    END AS estadoPago
FROM Pago AS P;

-- Consultar pagos asociados a atenciones
SELECT * FROM PagoAtencion;