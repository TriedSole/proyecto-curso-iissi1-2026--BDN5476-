--FUNCIONES

-- 1. NÚMERO DE NOCHES DE HOSPEDAJE

DELIMITER //
CREATE OR REPLACE FUNCTION num_noches (entrada DATETIME, salida DATETIME) RETURNS INT
BEGIN
RETURN DATEDIFF(salida, entrada);
END //
DELIMITER ;

-- 2. PRECIO TOTAL DE UNA RESERVA (NÚMERO DE NOCHES * PRECIO POR NOCHE + PRECIOS DE LOS SERVICIOS)

DELIMITER //
CREATE OR REPLACE FUNCTION precio_total_reserva (idReserva INT) RETURNS DECIMAL (10,2)
BEGIN
	DECLARE precioPorNoche DECIMAL (10,2);
	DECLARE noches INT;
	DECLARE servicios DECIMAL (10,2);
	
	SET precioPorNoche = (
		SELECT h.precio
		FROM Reservas r
		JOIN Habitaciones h ON h.idHabitacion = r.idHabitacion
		WHERE r.idReserva = idReserva
	);
	
	SET noches = (
		SELECT num_noches (r.fechaEntrada, r.fechaSalida)
		FROM Reservas r
		WHERE r.idReserva = idReserva);
	
	SET servicios = (
   	SELECT SUM(s.precio)
   	FROM ServiciosContratados sc
   	JOIN Servicios s ON s.idServicio = sc.idServicio
   	WHERE sc.idReserva = idReserva
	);
	
	RETURN noches * precioPorNoche + servicios;
END //
DELIMITER ;

-- 3. COMPROBAR SI UN USUARIO ES MAYOR DE EDAD O NO

DELIMITER //
CREATE OR REPLACE FUNCTION mayor_edad (nacimiento DATETIME, fecha DATETIME)
RETURNS BOOLEAN
BEGIN
    DECLARE edad INT;
    DECLARE mayor BOOLEAN;

    SET edad = TIMESTAMPDIFF(YEAR, nacimiento, fecha);

    IF edad >= 18 THEN
        SET mayor = TRUE;
    ELSE
        SET mayor = FALSE;
    END IF;

    RETURN mayor;
END //
DELIMITER ;

-- 4. CALCULAR LA EDAD DE UN USUARIO

DELIMITER //
CREATE OR REPLACE FUNCTION edad (nacimiento DATETIME, fecha DATETIME) RETURNS INT
BEGIN
RETURN TIMESTAMPDIFF(YEAR, nacimiento, fecha);
END //
DELIMITER ;

-- 5. COMPROBAR SI UNA HABITACIÓN ESTÁ DISPONIBLE

DELIMITER //
CREATE OR REPLACE FUNCTION habitacion_disponible (pnumero INT, pentrada DATETIME, psalida DATETIME) RETURNS BOOLEAN
BEGIN 
	
	DECLARE disponible INT;
	DECLARE solapada INT;
	
	SELECT COUNT(*) INTO disponible
   FROM Habitaciones   
	WHERE numero = pnumero AND estado = 'disponible';

   IF disponible = 0 THEN
      RETURN FALSE;
   END IF;

   SELECT COUNT(*) INTO solapada
   FROM Reservas r
   JOIN Habitaciones h ON h.idHabitacion = r.idHabitacion
   WHERE h.numero = pnumero
     AND r.estado <> 'cancelada'
     AND DATE(r.fechaEntrada) < DATE(psalida)
	  AND DATE(pentrada) < DATE(r.fechaSalida);

   IF solapada > 0 THEN
     RETURN FALSE;
   END IF;

   RETURN TRUE;
END //
DELIMITER ;

-- PROCEDIMIENTOS

-- 1. CREAR UNA RESERVA

DELIMITER //
CREATE OR REPLACE PROCEDURE crear_reserva (
   IN p_idCliente INT,
   IN p_idHabitacion INT,
   IN p_fechaEntrada DATE,
   IN p_fechaSalida DATE,
   IN p_numeroHuespedes INT
)
BEGIN
    DECLARE v_nacimiento DATE;
    DECLARE v_capacidad  INT;
    DECLARE v_entrada    DATETIME;
    DECLARE v_salida     DATETIME;
    DECLARE v_idReserva INT;
    
    
   SET v_entrada = TIMESTAMP(p_fechaEntrada, '14:00:00');
   SET v_salida  = TIMESTAMP(p_fechaSalida,  '12:00:00');
   
   IF p_fechaSalida <= p_fechaEntrada THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'RN-01: la fecha de salida debe ser posterior a la de entrada';
    END IF;
	
	SELECT u.fechaNacimiento INTO v_nacimiento
    FROM Clientes c
    JOIN Usuarios u ON u.idUsuario = c.idUsuario
    WHERE c.idCliente = p_idCliente;
	
	IF v_nacimiento IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El cliente indicado no existe';
    END IF;
   
   IF NOT mayor_edad(v_nacimiento, v_entrada) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'RN-13: el titular debe tener al menos 18 años en la fecha de entrada';
    END IF;
    
   SELECT capacidad INTO v_capacidad
    FROM Habitaciones
    WHERE idHabitacion = p_idHabitacion
    FOR UPDATE;
    
	IF v_capacidad IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La habitación indicada no existe';
    END IF;
    
   IF p_numeroHuespedes IS NULL OR p_numeroHuespedes < 1
       OR p_numeroHuespedes > v_capacidad THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'RN-03: el número de huéspedes debe ser al menos 1 y no superar la capacidad';
    END IF;
   
   IF NOT habitacion_disponible(p_idHabitacion, v_entrada, v_salida) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'RN-02/RN-04: la habitación está en mantenimiento o ya está reservada en esas fechas';
    END IF;
    
   INSERT INTO Reservas (fechaEntrada, fechaSalida, numeroHuespedes,
                          estado, idCliente, idHabitacion)
    VALUES (v_entrada, v_salida, p_numeroHuespedes,
            'pendiente', p_idCliente, p_idHabitacion,
				num_noches(v_entrada, v_salida) *
            (SELECT precio FROM Habitaciones WHERE idHabitacion = p_idHabitacion));

SET v_idReserva = LAST_INSERT_ID();

END //
DELIMITER ;

-- 2. CREAR UNA INCIDENCIA

DELIMITER //
CREATE OR REPLACE PROCEDURE crear_incidencia (
    IN p_idHabitacion INT,
    IN p_descripcion  VARCHAR(500),
    IN p_tipo         VARCHAR(30),
    IN p_prioridad    VARCHAR(10)
)
BEGIN
    INSERT INTO Incidencias (fecha, descripcion, tipo, prioridad, estado, idHabitacion, idEmpleado)
    VALUES (CURDATE(), p_descripcion, p_tipo, p_prioridad, 'pendiente', p_idHabitacion, NULL);
END //
DELIMITER ;

-- 3. ASIGNAR UNA INCIDENCIA A UN EMPLEADO PARA QUE LA ADMINISTRE

DELIMITER //
CREATE OR REPLACE PROCEDURE asignar_incidencia (
    IN p_idIncidencia INT,
    IN p_idEmpleado   INT
)
BEGIN
    DECLARE v_estado VARCHAR(20);

    SELECT estado INTO v_estado
    FROM Incidencias
    WHERE idIncidencia = p_idIncidencia;

    IF v_estado IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La incidencia no existe';
    END IF;

    IF v_estado = 'resuelta' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'RN-07: no se puede asignar una incidencia resuelta';
    END IF;

    UPDATE Incidencias
    SET idEmpleado = p_idEmpleado,
        estado = 'enCurso'
    WHERE idIncidencia = p_idIncidencia;
END //
DELIMITER ;

-- 4. CREAR UNA VALORACION

DELIMITER //
CREATE OR REPLACE PROCEDURE crear_valoracion (
    IN p_idReserva   INT,
    IN p_puntuacion  DECIMAL(10,6),
    IN p_comentario  VARCHAR(1000)
)
BEGIN
    DECLARE v_estado VARCHAR(20);

    SELECT estado INTO v_estado
    FROM Reservas
    WHERE idReserva = p_idReserva;

    IF v_estado IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La reserva no existe';
    END IF;

    IF v_estado <> 'finalizada' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'RN-05: solo se puede valorar una reserva finalizada';
    END IF;

    INSERT INTO Valoraciones (puntuacion, comentario, fecha, idReserva)
    VALUES (p_puntuacion, p_comentario, CURDATE(), p_idReserva);
END //
DELIMITER ;

-- 5. CONTRATAR UN SERVICIO Y ASIGNARLO A UNA RESERVA

DELIMITER //
CREATE OR REPLACE PROCEDURE contratar_servicio (
    IN p_idReserva  INT,
    IN p_idServicio INT
)
BEGIN
    DECLARE v_estado VARCHAR(20);
    
    SELECT estado INTO v_estado
    FROM Reservas
    WHERE idReserva = p_idReserva;

    IF v_estado IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La reserva no existe';
    END IF;

    IF v_estado IN ('cancelada', 'finalizada') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se pueden contratar servicios en una reserva cancelada o finalizada';
    END IF;
    
    INSERT INTO ServiciosContratados (idReserva, idServicio)
    VALUES (p_idReserva, p_idServicio);

    UPDATE Reservas
    SET precioTotal = precio_total_reserva(p_idReserva)
    WHERE idReserva = p_idReserva;

    COMMIT;
END //
DELIMITER ;
