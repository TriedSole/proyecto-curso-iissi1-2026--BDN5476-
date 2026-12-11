-- GESTION HOTELERA - HOTEL IAJE LAS PRADERAS
-- IISSI-1 | Entregable 3 | Script 3: Vistas

-- 1. Habitaciones disponibles, ordenadas por precio

CREATE OR REPLACE VIEW habitaciones_disponibles AS
SELECT numero,
       tipo,
       capacidad,
       precio
FROM Habitaciones
WHERE estado = 'disponible'
ORDER BY precio ASC, numero ASC;


-- 2. Reservas confirmadas con el cliente y su habitacion

CREATE OR REPLACE VIEW reservas_confirmadas AS
SELECT r.idReserva,
       u.nombre,
       u.apellido,
       c.nacionalidad,
       h.numero AS habitacion,
       h.tipo,
       r.fechaEntrada,
       r.fechaSalida,
       r.numeroHuespedes
FROM Reservas r NATURAL JOIN Clientes c NATURAL JOIN Usuarios u,
     Habitaciones h
WHERE r.idHabitacion = h.idHabitacion
  AND r.estado = 'confirmada'
ORDER BY r.fechaEntrada ASC;


-- 3. Numero de reservas por estado

CREATE OR REPLACE VIEW reservas_por_estado AS
SELECT estado,
       COUNT(*) AS totalReservas
FROM Reservas
GROUP BY estado
ORDER BY totalReservas DESC;


-- 4. Ingresos por alojamiento segun el tipo de habitacion

CREATE OR REPLACE VIEW ingresos_por_tipo_habitacion AS
SELECT h.tipo,
       COUNT(*) AS reservasFinalizadas,
       SUM(num_noches(r.fechaEntrada, r.fechaSalida) * h.precio) AS ingresosAlojamiento
FROM Reservas r, Habitaciones h
WHERE r.idHabitacion = h.idHabitacion
  AND r.estado = 'finalizada'
GROUP BY h.tipo
ORDER BY ingresosAlojamiento DESC;


-- 5. Precio total de cada reserva (RN-09):

CREATE OR REPLACE VIEW precio_total_reservas AS
SELECT r.idReserva,
       h.numero AS habitacion,
       num_noches(r.fechaEntrada, r.fechaSalida) AS noches,
       h.precio AS precioPorNoche,
       precio_total_reserva(r.idReserva) AS precioTotal
FROM Reservas r, Habitaciones h
WHERE r.idHabitacion = h.idHabitacion
  AND r.estado <> 'cancelada'
ORDER BY precioTotal DESC;


-- 6. Servicios mas contratados y lo que han facturado

CREATE OR REPLACE VIEW servicios_mas_contratados AS
SELECT s.nombre,
       s.precio,
       COUNT(sc.idServicioContratado) AS vecesContratado,
       COUNT(sc.idServicioContratado) * s.precio AS totalFacturado
FROM Servicios s LEFT JOIN ServiciosContratados sc
     ON sc.idServicio = s.idServicio
GROUP BY s.idServicio, s.nombre, s.precio
ORDER BY vecesContratado DESC, s.nombre ASC;


-- 7. Puntuacion media de las valoraciones por tipo de habitacion

CREATE OR REPLACE VIEW puntuacion_media_por_tipo AS
SELECT h.tipo,
       COUNT(v.idValoracion) AS numValoraciones,
       AVG(v.puntuacion) AS puntuacionMedia
FROM Valoraciones v NATURAL JOIN Reservas r,
     Habitaciones h
WHERE r.idHabitacion = h.idHabitacion
GROUP BY h.tipo
ORDER BY puntuacionMedia DESC;


-- 8. Habitaciones con 2 o mas incidencias sin resolver

CREATE OR REPLACE VIEW habitaciones_con_incidencias_abiertas AS
SELECT h.numero AS habitacion,
       h.tipo,
       COUNT(*) AS incidenciasAbiertas
FROM Habitaciones h, Incidencias i
WHERE i.idHabitacion = h.idHabitacion
  AND i.estado IN ('pendiente', 'enCurso')
GROUP BY h.idHabitacion, h.numero, h.tipo
HAVING COUNT(*) >= 2
ORDER BY incidenciasAbiertas DESC, h.numero ASC;


-- 9. Carga de trabajo de los empleados en incidencias

CREATE OR REPLACE VIEW carga_trabajo_empleados AS
SELECT e.idEmpleado,
       u.nombre,
       u.apellido,
       e.puesto,
       COUNT(i.idIncidencia) AS incidenciasAsignadas,
       MAX(i.fecha) AS ultimaIncidencia
FROM Empleados e NATURAL JOIN Usuarios u
     LEFT JOIN Incidencias i ON i.idEmpleado = e.idEmpleado
GROUP BY e.idEmpleado, u.nombre, u.apellido, e.puesto
ORDER BY incidenciasAsignadas DESC, u.apellido ASC, u.nombre ASC;


-- 10. Clientes frecuentes: 2 o mas reservas no canceladas, con su

CREATE OR REPLACE VIEW clientes_con_reservas_canceladas AS 
SELECT c.idCliente,
		 u.nombre,
		 u.apellido,
		 r.idReserva,
		 r.numeroHuespedes,
		 r.idHabitacion,
		 h.tipo
FROM Clientes c
JOIN Usuarios u ON c.idUsuario = u.idUsuario
JOIN Reservas r ON c.idCliente = r.idCliente
JOIN Habitaciones h ON r.idHabitacion = h.idHabitacion
WHERE r.estado = 'cancelada';
