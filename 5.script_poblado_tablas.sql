-- GESTION HOTELERA - HOTEL IAJE LAS PRADERAS
-- Script 5: INSERCION DE DATOS DE PRUEBA (DML)

-- 1. USUARIOS
-- Un administrador, clientes y empleados. El usuario 6 tiene ambos roles.
INSERT INTO Usuarios (idUsuario, nombre, apellido, dni, fechaNacimiento,
                      correoElectronico, numeroTelefono, contrasena, esAdmin)
VALUES
    (1, 'Laura', 'Martin', '00000001R', '1985-04-12', 'admin@example.com', '600000001', 'DemoHotel01', TRUE),
    (2, 'Pablo', 'Garcia', '00000002W', '1993-06-15', 'cliente02@example.com', '600000002', 'DemoHotel02', FALSE),
    (3, 'Ana', 'Lopez', '00000003A', '1998-09-20', 'cliente03@example.com', '600000003', 'DemoHotel03', FALSE),
    (4, 'Lucia', 'Sanchez', '00000004G', '1989-02-11', 'cliente04@example.com', '600000004', 'DemoHotel04', FALSE),
    (5, 'Marcos', 'Ruiz', '00000005M', '1995-11-03', 'cliente05@example.com', '600000005', 'DemoHotel05', FALSE),
    (6, 'Elena', 'Torres', '00000006Y', '1997-08-25', 'usuario06@example.com', '600000006', 'DemoHotel06', FALSE),
    (7, 'Daniel', 'Romero', '00000007F', '2001-03-19', 'cliente07@example.com', '600000007', 'DemoHotel07', FALSE),
    (8, 'Carmen', 'Diaz', '00000008P', '1988-12-04', 'empleado08@example.com', '600000008', 'DemoHotel08', FALSE),
    (9, 'Javier', 'Morales', '00000009D', '1986-05-09', 'empleado09@example.com', '600000009', 'DemoHotel09', FALSE),
    (10, 'Sara', 'Navarro', '00000010X', '1990-07-14', 'empleado10@example.com', '600000010', 'DemoHotel10', FALSE),
    (11, 'Adrian', 'Castro', '00000011B', '2000-10-22', 'empleado11@example.com', '600000011', 'DemoHotel11', FALSE),
    (12, 'Mario', 'Vega', '00000012N', '1994-01-16', 'empleado12@example.com', '600000012', 'DemoHotel12', FALSE);

-- 2. CLIENTES
-- El cliente 6 no tiene ninguna reserva.
INSERT INTO Clientes (idCliente, idUsuario, nacionalidad)
VALUES
    (1, 2, 'Española'),
    (2, 3, 'Francesa'),
    (3, 4, 'Española'),
    (4, 5, 'Portuguesa'),
    (5, 6, 'Española'),
    (6, 7, 'Italiana');

-- 3. EMPLEADOS
-- Se incluyen todos los puestos definidos en el modelo.
INSERT INTO Empleados (idEmpleado, idUsuario, nss, puesto, salario)
VALUES
    (1, 6,  '000000000001', 'recepcionista', 1650.00),
    (2, 8,  '000000000002', 'limpiador', 1400.00),
    (3, 9,  '000000000003', 'mantenimiento', 1800.00),
    (4, 10, '000000000004', 'cocinero', 1750.00),
    (5, 11, '000000000005', 'botones', 1350.00),
    (6, 12, '000000000006', 'aparcadorCoches', 1450.00);

-- 4. HABITACIONES
-- Todos los tipos; la 301 esta en mantenimiento y la 302 no tiene reservas.
INSERT INTO Habitaciones (idHabitacion, numero, tipo, capacidad, precio, estado)
VALUES
    (1, 101, 'individual', 1, 55.00, 'disponible'),
    (2, 102, 'doble', 2, 80.00, 'disponible'),
    (3, 103, 'dobleCamasSeparadas', 2, 85.00, 'disponible'),
    (4, 201, 'triple', 3, 110.00, 'disponible'),
    (5, 202, 'cuadruple', 4, 140.00, 'disponible'),
    (6, 203, 'premium', 4, 220.00, 'disponible'),
    (7, 301, 'doble', 2, 80.00, 'mantenimiento'),
    (8, 302, 'doble', 2, 90.00, 'disponible');

-- 5. SERVICIOS
-- El traslado al aeropuerto queda sin contratar para probar consultas.
INSERT INTO Servicios (idServicio, nombre, descripcion, precio)
VALUES
    (1, 'Desayuno', 'Desayuno buffet del hotel', 15.00),
    (2, 'Aparcamiento', 'Plaza de aparcamiento para el cliente', 12.00),
    (3, 'Servicio de habitaciones', 'Entrega de comida en la habitacion', 18.00),
    (4, 'Lavanderia', 'Lavado y planchado de ropa', 10.00),
    (5, 'Spa', 'Acceso a la zona de relajacion', 30.00),
    (6, 'Traslado al aeropuerto', 'Transporte desde el hotel al aeropuerto', 35.00);

-- 6. RESERVAS
-- Las fechas se calculan respecto al dia de ejecucion.
-- Las estancias finalizadas estan en el pasado y las activas en el futuro.
-- Entrada siempre a las 14:00 y salida a las 12:00.
INSERT INTO Reservas (idReserva, fechaEntrada, fechaSalida, numeroHuespedes,
                      estado, idCliente, idHabitacion)
VALUES
    (1, TIMESTAMP(CURDATE() - INTERVAL 40 DAY, '14:00:00'), TIMESTAMP(CURDATE() - INTERVAL 37 DAY, '12:00:00'), 2, 'finalizada', 1, 2),
    (2, TIMESTAMP(CURDATE() - INTERVAL 25 DAY, '14:00:00'), TIMESTAMP(CURDATE() - INTERVAL 23 DAY, '12:00:00'), 1, 'finalizada', 2, 1),
    (3, TIMESTAMP(CURDATE() - INTERVAL 18 DAY, '14:00:00'), TIMESTAMP(CURDATE() - INTERVAL 15 DAY, '12:00:00'), 2, 'finalizada', 3, 3),
    (4, TIMESTAMP(CURDATE() - INTERVAL 10 DAY, '14:00:00'), TIMESTAMP(CURDATE() - INTERVAL 8 DAY, '12:00:00'), 3, 'finalizada', 4, 4),
    (5, TIMESTAMP(CURDATE() + INTERVAL 2 DAY, '14:00:00'), TIMESTAMP(CURDATE() + INTERVAL 5 DAY, '12:00:00'), 2, 'confirmada', 1, 2),
    (6, TIMESTAMP(CURDATE() + INTERVAL 4 DAY, '14:00:00'), TIMESTAMP(CURDATE() + INTERVAL 8 DAY, '12:00:00'), 4, 'confirmada', 5, 5),
    (7, TIMESTAMP(CURDATE() + INTERVAL 5 DAY, '14:00:00'), TIMESTAMP(CURDATE() + INTERVAL 7 DAY, '12:00:00'), 4, 'pendiente', 2, 6),
    (8, TIMESTAMP(CURDATE() + INTERVAL 3 DAY, '14:00:00'), TIMESTAMP(CURDATE() + INTERVAL 4 DAY, '12:00:00'), 1, 'cancelada', 3, 2),
    (9, TIMESTAMP(CURDATE() + INTERVAL 5 DAY, '14:00:00'), TIMESTAMP(CURDATE() + INTERVAL 7 DAY, '12:00:00'), 2, 'pendiente', 4, 2),
    (10, TIMESTAMP(CURDATE() + INTERVAL 10 DAY, '14:00:00'), TIMESTAMP(CURDATE() + INTERVAL 13 DAY, '12:00:00'), 2, 'confirmada', 5, 3);
-- Las reservas 5 y 9 son consecutivas, no se solapan.
-- La reserva 8 se solapa con la 5, pero esta cancelada.

-- 7. SERVICIOS CONTRATADOS
-- La reserva 1 cuesta 3 * 80 + 15 = 255 euros.
-- La reserva 2 no tiene servicios contratados.
INSERT INTO ServiciosContratados (idReserva, idServicio)
VALUES
    (1, 1),
    (3, 1), (3, 3),
    (4, 4),
    (5, 1), (5, 2),
    (6, 1), (6, 2),
    (7, 5),
    (9, 3),
    (10, 2);

-- 8. INCIDENCIAS
-- Se insertan incidencias pendientes y en curso.
-- No se insertan directamente como resueltas: el trigger lo impide.
INSERT INTO Incidencias (idIncidencia, fecha, descripcion, tipo, prioridad,
                        estado, idHabitacion, idEmpleado)
VALUES
    (1, CURDATE() - INTERVAL 1 DAY, 'Limpiar el bano', 'necesitaLimpieza', 'baja', 'pendiente', 2, NULL),
    (2, CURDATE() - INTERVAL 1 DAY, 'Fuga de agua en el lavabo', 'problemaFontaneria', 'alta', 'enCurso', 2, 3),
    (3, CURDATE() - INTERVAL 3 DAY, 'Fallo en el cuadro electrico', 'desperfectoElectricidad', 'alta', 'enCurso', 7, 3),
    (4, CURDATE() - INTERVAL 12 DAY, 'Reparar una silla rota', 'danoMobiliario', 'media', 'enCurso', 4, 3),
    (5, CURDATE() - INTERVAL 2 DAY, 'Falta una toalla', 'desaparicionMaterial', 'baja', 'pendiente', 1, NULL),
    (6, CURDATE() - INTERVAL 1 DAY, 'Presencia de insectos', 'plaga', 'alta', 'enCurso', 5, 2),
    (7, CURDATE(), 'Revisar el mando de la television', 'otrasIncidencias', 'media', 'pendiente', 3, NULL),
    (8, CURDATE() - INTERVAL 6 DAY, 'Reparar una grieta en la pared', 'desperfectoInmueble', 'media', 'enCurso', 6, 3);

-- Paso adicional de poblado: el trigger no permite insertar una incidencia
-- directamente como resuelta. Primero se inserta enCurso y luego se resuelve.
UPDATE Incidencias
SET estado = 'resuelta'
WHERE idIncidencia IN (4, 8);

-- 9. VALORACIONES
-- Solo se valoran reservas finalizadas, una valoracion por reserva.
-- La reserva 4 queda finalizada sin valoracion.
INSERT INTO Valoraciones (puntuacion, comentario, fecha, idReserva)
VALUES
    (5.0, 'Muy buena estancia y excelente atencion.', CURDATE() - INTERVAL 36 DAY, 1),
    (3.5, 'Habitacion comoda, aunque mejoraria el desayuno.', CURDATE() - INTERVAL 22 DAY, 2),
    (1.0, 'La experiencia no cumplio mis expectativas.', CURDATE() - INTERVAL 14 DAY, 3);

-- 10. ESCENARIOS DE PRUEBA DEL README (EP-01, EP-02 y EP-03)
-- Los datos siguen la descripcion de cada escenario, con sus fechas fijas
-- (no relativas al dia de ejecucion). Las habitaciones 101 y 102 ya existen
-- en el poblado, asi que los escenarios usan las habitaciones 105, 106 y 107.
-- El servicio "Desayuno" de EP-01 es el servicio 1 del poblado.

-- 10.1 Usuarios
INSERT INTO Usuarios (idUsuario, nombre, apellido, dni, fechaNacimiento,
                      correoElectronico, numeroTelefono, contrasena, esAdmin)
VALUES
    (13, 'Bruno', 'Artigas', '20131126V', '1990-05-12', 'brunoartigas@gmail.com', '679523653', 'DemoHotel13', FALSE),
    (14, 'Carlos', 'Perez', '67485926L', '1985-08-20', 'carlos.perez@gmail.com', '611223344', 'DemoHotel14', FALSE),
    (15, 'Ana', 'Soto', '82036471M', '1992-02-14', 'ana.soto@gmail.com', '622334455', 'DemoHotel15', FALSE),
    (16, 'Lucia', 'Navarro', '90517342K', '2010-06-14', 'lucia.navarro@gmail.com', '633445566', 'DemoHotel16', FALSE),
    (17, 'Marta', 'Garcia', '23456789B', '1995-03-03', 'marta.garcia@gmail.com', '644556677', 'DemoHotel17', FALSE),
    (18, 'Pedro', 'Porro', '87149586S', '1988-11-09', 'pedro.porro@gmail.com', '655667788', 'DemoHotel18', FALSE),
    (19, 'Laura', 'Lebrel', '74581469L', '1966-12-22', 'laura.lebrel@gmail.com', '666778899', 'DemoHotel19', FALSE);

-- 10.2 Clientes
-- Marta (usuario 17) es clienta y empleada. Lucia (usuario 16) es menor de edad
-- y no tiene reservas. Pedro (usuario 18) solo es empleado.
INSERT INTO Clientes (idCliente, idUsuario, nacionalidad)
VALUES
    (7, 13, 'Espanola'),   -- Bruno (EP-01)
    (8, 14, 'Espanola'),   -- Carlos (EP-02)
    (9, 15, 'Espanola'),   -- Ana (EP-02)
    (10, 16, 'Espanola'),  -- Lucia, menor de edad (EP-02)
    (11, 17, 'Espanola'),  -- Marta (EP-03)
    (12, 19, 'Espanola');  -- Laura, solo clienta (EP-03)

-- 10.3 Empleados
INSERT INTO Empleados (idEmpleado, idUsuario, nss, puesto, salario)
VALUES
    (7, 17, '281234567890', 'recepcionista', 1500.00),   -- Marta
    (8, 18, '285496387412', 'mantenimiento', 1600.00);   -- Pedro

-- 10.4 Habitaciones
INSERT INTO Habitaciones (idHabitacion, numero, tipo, capacidad, precio, estado)
VALUES
    (9,  105, 'doble',  2, 80.00, 'disponible'),     -- EP-01
    (10, 106, 'doble',  2, 80.00, 'disponible'),     -- EP-02
    (11, 107, 'doble',  2, 80.00, 'mantenimiento'),  -- EP-02
    (12, 104, 'triple', 3, 95.00, 'disponible');     -- EP-03

-- 10.5 Reservas
-- EP-01: reserva 11, finalizada, precio total 3 * 80 + 15 = 255 euros.
-- EP-02: reserva 12 (400 euros) y reserva 13 (240 euros), consecutivas en la 106.
INSERT INTO Reservas (idReserva, fechaEntrada, fechaSalida, numeroHuespedes,
                      estado, idCliente, idHabitacion)
VALUES
    (11, '2026-10-10 14:00:00', '2026-10-13 12:00:00', 2, 'finalizada', 7, 9),
    (12, '2026-10-10 14:00:00', '2026-10-15 12:00:00', 2, 'confirmada', 8, 10),
    (13, '2026-10-15 14:00:00', '2026-10-18 12:00:00', 1, 'pendiente', 9, 10);

-- 10.6 Servicios contratados (EP-01: Desayuno)
INSERT INTO ServiciosContratados (idReserva, idServicio)
VALUES
    (11, 1);

-- 10.7 Incidencias (EP-03, habitacion 104)
-- La incidencia 11 se inserta en curso y despues se resuelve,
-- porque no se puede insertar directamente como resuelta.
INSERT INTO Incidencias (idIncidencia, fecha, descripcion, tipo, prioridad,
                        estado, idHabitacion, idEmpleado)
VALUES
    (9,  '2026-10-01', 'Cama sin hacer', 'necesitaLimpieza', 'baja', 'pendiente', 12, NULL),
    (10, '2026-10-02', 'Enchufe sin corriente', 'desperfectoElectricidad', 'media', 'enCurso', 12, 8),
    (11, '2026-09-28', 'Hormigas en la terraza', 'plaga', 'alta', 'enCurso', 12, 8);

UPDATE Incidencias
SET estado = 'resuelta'
WHERE idIncidencia = 11;

-- 10.8 Valoraciones (EP-01)
INSERT INTO Valoraciones (puntuacion, comentario, fecha, idReserva)
VALUES
    (4.5, 'Muy buena estancia', '2026-10-14', 11);