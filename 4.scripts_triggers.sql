-- GESTION HOTELERA - HOTEL IAJE LAS PRADERAS
-- IISSI-1 | Entregable 3 | Script 4: Triggers


-- Sobre Reservas

DELIMITER //

CREATE OR REPLACE TRIGGER trg_reserva_before_insert 
BEFORE INSERT ON reservas
FOR EACH ROW
BEGIN 

	DECLARE fechaNacimiento_v DATE;
	DECLARE num_habitacion_v INT;
	DECLARE capacidad_habitacion_v INT;
	
	IF num_noches(NEW.fechaEntrada, NEW.fechaSalida) < 1 THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 
			'RN-01: la fecha de salida debe ser posterior a la de entrada';
		END IF;
		
	SELECT u.fechaNacimiento INTO fechaNacimiento_v
	FROM usuarios u
	JOIN clientes c ON u.idUsuario = c.idUsuario
	WHERE c.idCliente = NEW.idCliente;
		
	IF NOT mayor_edad(fechaNacimiento_v, NEW.fechaEntrada) THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 
		 'RN-13: el titular debe tener al menos 18 años en la fecha de entrada';
		END IF;
		
	SELECT h.numero, h.capacidad INTO num_habitacion_v, capacidad_habitacion_v
	FROM habitaciones h
	WHERE h.idHabitacion = NEW.idHabitacion;
	
	IF NEW.numeroHuespedes < 1 OR NEW.numeroHuespedes > capacidad_habitacion_v THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 
			'RN-03: el número de huéspedes debe estar entre 1 y la capacidad de la habitación';
		END IF;
		
	IF NEW.estado <> 'cancelada' AND NOT habitacion_disponible(num_habitacion_v, NEW.fechaEntrada, NEW.fechaSalida) THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT =
			'RN-02/RN-04: la habitación está en mantenimiento o ya tiene una reserva solapada';
		END IF;
END //
	
CREATE OR REPLACE TRIGGER trg_reserva_before_update 
BEFORE UPDATE ON reservas 
FOR EACH ROW
BEGIN 

	DECLARE fechaNacimiento_v DATE;
	DECLARE capacidad_habitacion_v INT;
   DECLARE estadoHab_v VARCHAR(20);
   DECLARE solapada_v INT DEFAULT 0;

	IF num_noches(NEW.fechaEntrada, NEW.fechaSalida) < 1 THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 
			'RN-01: la fecha de salida debe ser posterior a la de entrada';
   END IF;
   
   IF NEW.idCliente <> OLD.idCliente OR NEW.fechaEntrada <> OLD.fechaEntrada THEN
   	SELECT u.fechaNacimiento INTO fechaNacimiento_v
   	FROM clientes c
   	JOIN usuarios u ON u.idUsuario = c.idUsuario
   	WHERE c.idCliente = NEW.idCliente;
   	
   	IF NOT mayor_edad(fechaNacimiento_v, NEW.fechaEntrada) THEN
   		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT =
   			'RN-13: el titular debe tener al menos 18 años en la fecha de entrada';
   	END IF;
   END IF;
   
   SELECT capacidad, estado INTO capacidad_habitacion_v, estadoHab_v
   FROM habitaciones h
   WHERE idHabitacion = NEW.idHabitacion;
   
   IF NEW.numeroHuespedes < 1 OR NEW.numeroHuespedes > capacidad_habitacion_v THEN
   SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT =
		'RN-03: el número de huéspedes debe estar entre 1 y la capacidad de la habitación';
   END IF;

	IF	NEW.estado <> 'cancelada' AND (
		NEW.idHabitacion <> OLD.idHabitacion OR
		NEW.fechaEntrada <> OLD.fechaEntrada OR 
		NEW.fechaSalida <> OLD.fechaSalida OR 
		OLD.estado LIKE 'cancelada'
		) THEN
		
		IF estadoHab_v <> 'disponible' THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT =
			'RN-04: no se puede asignar una habitación en mantenimiento';
      END IF;
      
        SELECT COUNT(*) INTO solapada_v
        FROM Reservas r
        WHERE r.idHabitacion = NEW.idHabitacion AND
		   r.idReserva <> OLD.idReserva AND
			r.estado <> 'cancelada' AND 
			DATE(r.fechaEntrada) < DATE(NEW.fechaSalida) AND 
			DATE(NEW.fechaEntrada) < DATE(r.fechaSalida);

        IF solapada_v > 0 THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT =
					'RN-02: la habitación ya tiene otra reserva no cancelada en esas fechas';
        END IF;
    END IF;

END //

-- Sobre Valoraciones


CREATE OR REPLACE TRIGGER trg_valoraciones_before_insert 
BEFORE INSERT ON valoraciones
FOR EACH ROW
BEGIN
	
	DECLARE estadoRes_v VARCHAR(20);
	
	SELECT estado INTO estadoRes_v 
	FROM reservas r
	WHERE r.idReserva = NEW.idReserva;
	
	IF estadoRes_v IS NULL OR estadoRes_v <> 'finalizada' THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 
			'RN-05: solo se puede valorar una reserva cuando su estado es finalizada';
	END IF;
END //
	
CREATE OR REPLACE TRIGGER trg_valoraciones_before_update
BEFORE UPDATE ON valoraciones
FOR EACH ROW
BEGIN 

	DECLARE estadoRes_v VARCHAR(20);
	
	IF NEW.idReserva <> OLD.idReserva THEN
		SELECT estado INTO estadoRes_v
		FROM reservas r
		WHERE NEW.idReserva = r.idReserva;
		
		IF estadoRes_v <> 'finalizada' THEN
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 
				'RN-05: solo se puede valorar una reserva cuando su estado es finalizada';
		END IF;
	END IF;

END //

-- Sobre Incidencias
	
CREATE OR REPLACE TRIGGER trg_incidencias_before_insert
BEFORE INSERT ON incidencias
FOR EACH ROW
BEGIN

	IF NEW.estado LIKE 'resuelta' THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT =
			'RN-07: una incidencia nueva no puede crearse directamente como resuelta';
	END IF;
	
	IF NEW.idEmpleado IS NOT NULL AND NEW.estado LIKE 'pendiente' THEN
		SET NEW.estado = 'enCurso';
	END IF;

END //

CREATE OR REPLACE TRIGGER trg_incidencias_before_update
BEFORE UPDATE ON incidencias
FOR EACH ROW 
BEGIN

	IF OLD.estado LIKE 'resuelta' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'RN-07: no se puede modificar ni reasignar una incidencia ya resuelta';
   END IF;
    
   IF OLD.estado LIKE 'pendiente' AND NEW.idEmpleado IS NOT NULL AND NEW.estado LIKE 'pendiente' THEN
   	SET NEW.estado = 'enCurso';
   END IF;
	
END //

-- Sobre Habitaciones


CREATE OR REPLACE TRIGGER trg_habitaciones_before_update
BEFORE UPDATE ON habitaciones 
FOR EACH ROW 
BEGIN

	DECLARE reservasActivas_v INT DEFAULT 0;
	
	IF OLD.estado LIKE 'disponible' AND NEW.estado LIKE 'mantenimiento' THEN
		SELECT COUNT(*) INTO reservasActivas_v
		FROM reservas r
		WHERE r.idHabitacion = NEW.idHabitacion AND 
		r.estado IN ('pendiente', 'confirmada') AND 
		DATE(r.fechaSalida) > CURDATE();
		
		IF reservasActivas_v > 0 THEN
			SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 
			'RN-04: no se puede poner en mantenimiento una habitación con reservas activas';
		END IF;
	END IF;
END //

DELIMITER ;
	