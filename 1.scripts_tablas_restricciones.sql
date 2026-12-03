-- GESTION HOTELERA - HOTEL IAJE LAS PRADERAS
-- IISSI-1 | Entregable 3 | Script 1: tablas y restricciones
-- Elimina las tablas existentes y las vuelve a crear, de modo que
-- el script se puede ejecutar varias veces.
-- Las RN que requieren consultar otras filas o tablas se implementaran
-- en los scripts de funciones, procedimientos, consultas y triggers.

DROP TABLE IF EXISTS Valoraciones;
DROP TABLE IF EXISTS ServiciosContratados;
DROP TABLE IF EXISTS Incidencias;
DROP TABLE IF EXISTS Reservas;
DROP TABLE IF EXISTS Servicios;
DROP TABLE IF EXISTS Habitaciones;
DROP TABLE IF EXISTS Empleados;
DROP TABLE IF EXISTS Clientes;
DROP TABLE IF EXISTS Usuarios;

CREATE TABLE Usuarios (
    idUsuario INT UNIQUE AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(150) NOT NULL,
    dni VARCHAR(20) NOT NULL,
    fechaNacimiento DATE NOT NULL,
    correoElectronico VARCHAR(254) NOT NULL,
    numeroTelefono VARCHAR(25) NOT NULL,
    contrasena VARCHAR(255) NOT NULL,
    esAdmin BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT pk_usuarios PRIMARY KEY (idUsuario),
    CONSTRAINT uq_usuarios_dni UNIQUE (dni),
    CONSTRAINT uq_usuarios_correo UNIQUE (correoElectronico),
    CONSTRAINT ck_usuarios_admin CHECK (esAdmin IN (0, 1))
);

CREATE TABLE Clientes (
    idCliente INT UNIQUE AUTO_INCREMENT,
    idUsuario INT NOT NULL,
    nacionalidad VARCHAR(100) NOT NULL,
    CONSTRAINT pk_clientes PRIMARY KEY (idCliente),
    CONSTRAINT uq_clientes_usuario UNIQUE (idUsuario),
    CONSTRAINT fk_clientes_usuarios FOREIGN KEY (idUsuario)
        REFERENCES Usuarios(idUsuario) ON DELETE CASCADE
);

CREATE TABLE Empleados (
    idEmpleado INT UNIQUE AUTO_INCREMENT,
    idUsuario INT NOT NULL,
    nss VARCHAR(20) NOT NULL,
    puesto ENUM('limpiador', 'recepcionista', 'mantenimiento',
                'cocinero', 'botones', 'aparcadorCoches') NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    CONSTRAINT pk_empleados PRIMARY KEY (idEmpleado),
    CONSTRAINT uq_empleados_usuario UNIQUE (idUsuario),
    CONSTRAINT fk_empleados_usuarios FOREIGN KEY (idUsuario)
        REFERENCES Usuarios(idUsuario) ON DELETE CASCADE,
    CONSTRAINT uq_empleados_nss UNIQUE (nss), -- RN-10
    CONSTRAINT ck_empleados_salario CHECK (salario >= 0)
);

CREATE TABLE Habitaciones (
    idHabitacion INT UNIQUE AUTO_INCREMENT,
    numero INT NOT NULL,
    tipo ENUM('individual', 'doble', 'dobleCamasSeparadas',
              'triple', 'cuadruple', 'premium') NOT NULL,
    capacidad INT NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    estado ENUM('disponible', 'mantenimiento') NOT NULL DEFAULT 'disponible',
    CONSTRAINT pk_habitaciones PRIMARY KEY (idHabitacion),
    CONSTRAINT uq_habitaciones_numero UNIQUE (numero), -- RN-12
    CONSTRAINT ck_habitaciones_numero CHECK (numero > 0),
    CONSTRAINT ck_habitaciones_capacidad CHECK (capacidad >= 1),
    CONSTRAINT ck_habitaciones_precio CHECK (precio >= 0)
);
-- /planta es un atributo derivado: se calcula con el primer digito
-- del numero de habitacion, en las consultas o vistas.

CREATE TABLE Servicios (
    idServicio INT UNIQUE AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(500) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    CONSTRAINT pk_servicios PRIMARY KEY (idServicio),
    CONSTRAINT uq_servicios_nombre UNIQUE (nombre),
    CONSTRAINT ck_servicios_precio CHECK (precio >= 0)
);

-- Cada reserva tiene exactamente un cliente titular y una habitacion.
CREATE TABLE Reservas (
    idReserva INT UNIQUE AUTO_INCREMENT,
    fechaEntrada DATETIME NOT NULL,
    fechaSalida DATETIME NOT NULL,
    numeroHuespedes INT NOT NULL,
    estado ENUM('pendiente', 'confirmada', 'cancelada', 'finalizada')
        NOT NULL DEFAULT 'pendiente',
    idCliente INT NOT NULL,
    idHabitacion INT NOT NULL,
    CONSTRAINT pk_reservas PRIMARY KEY (idReserva),
    CONSTRAINT fk_reservas_clientes FOREIGN KEY (idCliente)
        REFERENCES Clientes(idCliente),
    CONSTRAINT fk_reservas_habitaciones FOREIGN KEY (idHabitacion)
        REFERENCES Habitaciones(idHabitacion),
    CONSTRAINT ck_reservas_fechas CHECK (DATE(fechaSalida) > DATE(fechaEntrada)), -- RN-01
    CONSTRAINT ck_reservas_horas CHECK (
        TIME(fechaEntrada) = '14:00:00' AND TIME(fechaSalida) = '12:00:00'
    ), -- RN-01
    CONSTRAINT ck_reservas_huespedes CHECK (numeroHuespedes >= 1) -- parte de RN-03
);
-- /precioTotal (RN-09) es derivado: precio por noche * noches + servicios.

-- Relacion N:M entre Reservas y Servicios.
CREATE TABLE ServiciosContratados (
    idServicioContratado INT UNIQUE AUTO_INCREMENT,
    idReserva INT NOT NULL,
    idServicio INT NOT NULL,
    CONSTRAINT pk_servicioscontratados PRIMARY KEY (idServicioContratado),
    CONSTRAINT uq_servicioscontratados UNIQUE (idReserva, idServicio),
    CONSTRAINT fk_servicioscontratados_reservas FOREIGN KEY (idReserva)
        REFERENCES Reservas(idReserva) ON DELETE CASCADE,
    CONSTRAINT fk_servicioscontratados_servicios FOREIGN KEY (idServicio)
        REFERENCES Servicios(idServicio)
);

-- Cada incidencia afecta a una habitacion; puede tener un empleado asignado.
CREATE TABLE Incidencias (
    idIncidencia INT UNIQUE AUTO_INCREMENT,
    fecha DATE NOT NULL,
    descripcion VARCHAR(500) NOT NULL,
    tipo ENUM('necesitaLimpieza', 'plaga', 'danoMobiliario',
              'desperfectoElectricidad', 'desperfectoInmueble',
              'problemaFontaneria', 'desaparicionMaterial',
              'otrasIncidencias') NOT NULL,
    prioridad ENUM('baja', 'media', 'alta') NOT NULL,
    estado ENUM('pendiente', 'enCurso', 'resuelta') NOT NULL DEFAULT 'pendiente',
    idHabitacion INT NOT NULL,
    idEmpleado INT NULL,
    CONSTRAINT pk_incidencias PRIMARY KEY (idIncidencia),
    CONSTRAINT fk_incidencias_habitaciones FOREIGN KEY (idHabitacion)
        REFERENCES Habitaciones(idHabitacion) ON DELETE CASCADE,
    CONSTRAINT fk_incidencias_empleados FOREIGN KEY (idEmpleado)
        REFERENCES Empleados(idEmpleado), -- RN-07
    CONSTRAINT ck_incidencias_empleado CHECK (
        estado = 'pendiente' OR idEmpleado IS NOT NULL
    ), -- RN-07
    CONSTRAINT ck_incidencias_prioridad CHECK (prioridad IN ('baja','media','alta')) -- RN-08
);

-- Cada valoracion pertenece a una reserva; una reserva tiene como maximo una.
CREATE TABLE Valoraciones (
    idValoracion INT UNIQUE AUTO_INCREMENT,
    puntuacion DECIMAL(10,6) NOT NULL,
    comentario VARCHAR(1000) NOT NULL,
    fecha DATE NOT NULL,
    idReserva INT NOT NULL,
    CONSTRAINT pk_valoraciones PRIMARY KEY (idValoracion),
    CONSTRAINT fk_valoraciones_reservas FOREIGN KEY (idReserva)
        REFERENCES Reservas(idReserva) ON DELETE CASCADE,
    CONSTRAINT uq_valoraciones_reserva UNIQUE (idReserva), -- RN-05
    CONSTRAINT ck_valoraciones_puntuacion CHECK (
        puntuacion BETWEEN 1 AND 5 AND puntuacion = ROUND(puntuacion, 1)
    ) -- RN-06: permite 3.5 y rechaza 4.25 sin redondearlo previamente a un decimal
);