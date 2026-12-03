-- GESTION HOTELERA - HOTEL IAJE LAS PRADERAS
-- IISSI-1 | Entregable 3 | Script 1: tablas y restricciones
-- No elimina ni modifica las tablas existentes.
-- Las RN que requieren consultar otras filas o tablas se implementaran
-- en los scripts de funciones, procedimientos, consultas y triggers.

DROP TABLE IF EXISTS Valoracion;
DROP TABLE IF EXISTS ReservaServicio;
DROP TABLE IF EXISTS Incidencia;
DROP TABLE IF EXISTS Reserva;
DROP TABLE IF EXISTS Servicio;
DROP TABLE IF EXISTS Habitacion;
DROP TABLE IF EXISTS Empleado;
DROP TABLE IF EXISTS Cliente;
DROP TABLE IF EXISTS Usuario;

CREATE TABLE Usuario (
    idUsuario INT UNSIGNED AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(150) NOT NULL,
    dni VARCHAR(20) NOT NULL,
    fechaNacimiento DATE NOT NULL,
    correoElectronico VARCHAR(254) NOT NULL,
    numeroTelefono VARCHAR(25) NOT NULL,
    contrasena VARCHAR(255) NOT NULL,
    esAdmin BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT pk_usuario PRIMARY KEY (idUsuario),
    CONSTRAINT uq_usuario_dni UNIQUE (dni),
    CONSTRAINT uq_usuario_correo UNIQUE (correoElectronico),
    CONSTRAINT ck_usuario_admin CHECK (esAdmin IN (0, 1))
);

-- Jerarquia: las subclases comparten la clave primaria de Usuario.
-- Esto permite que un mismo usuario sea cliente y empleado a la vez.
-- La pertenencia obligatoria a al menos una subclase, si se exige,
-- debe controlarse en el proceso de alta, fuera de estos CREATE TABLE.
CREATE TABLE Cliente (
    idUsuario INT UNSIGNED,
    nacionalidad VARCHAR(100) NOT NULL,
    CONSTRAINT pk_cliente PRIMARY KEY (idUsuario),
    CONSTRAINT fk_cliente_usuario FOREIGN KEY (idUsuario)
        REFERENCES Usuario(idUsuario) ON DELETE CASCADE
);

CREATE TABLE Empleado (
    idUsuario INT UNSIGNED,
    nss VARCHAR(20) NOT NULL,
    puesto ENUM('limpiador', 'recepcionista', 'mantenimiento',
                'cocinero', 'botones', 'aparcadorCoches') NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    CONSTRAINT pk_empleado PRIMARY KEY (idUsuario),
    CONSTRAINT fk_empleado_usuario FOREIGN KEY (idUsuario)
        REFERENCES Usuario(idUsuario) ON DELETE CASCADE,
    CONSTRAINT uq_empleado_nss UNIQUE (nss), -- RN-10
    CONSTRAINT ck_empleado_salario CHECK (salario >= 0)
);

CREATE TABLE Habitacion (
    numero INT UNSIGNED,
    tipo ENUM('individual', 'doble', 'dobleCamasSeparadas',
              'triple', 'cuadruple', 'premium') NOT NULL,
    capacidad INT UNSIGNED NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    estado ENUM('disponible', 'mantenimiento') NOT NULL DEFAULT 'disponible',
    CONSTRAINT pk_habitacion PRIMARY KEY (numero), -- RN-12
    CONSTRAINT ck_habitacion_numero CHECK (numero > 0),
    CONSTRAINT ck_habitacion_capacidad CHECK (capacidad >= 1),
    CONSTRAINT ck_habitacion_precio CHECK (precio >= 0)
);
-- /planta es un atributo derivado: se calcula con el primer digito
-- del numero de habitacion, en las consultas o vistas.

CREATE TABLE Servicio (
    idServicio INT UNSIGNED AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(500) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    CONSTRAINT pk_servicio PRIMARY KEY (idServicio),
    CONSTRAINT uq_servicio_nombre UNIQUE (nombre),
    CONSTRAINT ck_servicio_precio CHECK (precio >= 0)
);

-- Cada reserva tiene exactamente un cliente titular y una habitacion.
CREATE TABLE Reserva (
    idReserva INT UNSIGNED AUTO_INCREMENT,
    fechaEntrada DATETIME NOT NULL,
    fechaSalida DATETIME NOT NULL,
    numeroHuespedes INT UNSIGNED NOT NULL,
    estado ENUM('pendiente', 'confirmada', 'cancelada', 'finalizada')
        NOT NULL DEFAULT 'pendiente',
    idCliente INT UNSIGNED NOT NULL,
    numeroHabitacion INT UNSIGNED NOT NULL,
    CONSTRAINT pk_reserva PRIMARY KEY (idReserva),
    CONSTRAINT fk_reserva_cliente FOREIGN KEY (idCliente)
        REFERENCES Cliente(idUsuario),
    CONSTRAINT fk_reserva_habitacion FOREIGN KEY (numeroHabitacion)
        REFERENCES Habitacion(numero),
    CONSTRAINT ck_reserva_fechas CHECK (DATE(fechaSalida) > DATE(fechaEntrada)), -- RN-01
    CONSTRAINT ck_reserva_horas CHECK (
        TIME(fechaEntrada) = '14:00:00' AND TIME(fechaSalida) = '12:00:00'
    ), -- RN-01
    CONSTRAINT ck_reserva_huespedes CHECK (numeroHuespedes >= 1), -- parte de RN-03
    INDEX idx_reserva_habitacion_fechas (numeroHabitacion, fechaEntrada, fechaSalida)
);
-- /precioTotal (RN-09) es derivado: precio por noche * noches + servicios.

-- Relacion N:M entre Reserva y Servicio.
CREATE TABLE ReservaServicio (
    idReserva INT UNSIGNED,
    idServicio INT UNSIGNED,
    CONSTRAINT pk_reserva_servicio PRIMARY KEY (idReserva, idServicio),
    CONSTRAINT fk_reservaservicio_reserva FOREIGN KEY (idReserva)
        REFERENCES Reserva(idReserva) ON DELETE CASCADE,
    CONSTRAINT fk_reservaservicio_servicio FOREIGN KEY (idServicio)
        REFERENCES Servicio(idServicio)
);

-- Cada incidencia afecta a una habitacion; puede tener un empleado asignado.
CREATE TABLE Incidencia (
    idIncidencia INT UNSIGNED AUTO_INCREMENT,
    fecha DATE NOT NULL,
    descripcion VARCHAR(500) NOT NULL,
    tipo ENUM('necesitaLimpieza', 'plaga', 'danoMobiliario',
              'desperfectoElectricidad', 'desperfectoInmueble',
              'problemaFontaneria', 'desaparicionMaterial',
              'otrasIncidencias') NOT NULL,
    prioridad ENUM('baja', 'media', 'alta') NOT NULL,
    estado ENUM('pendiente', 'enCurso', 'resuelta') NOT NULL DEFAULT 'pendiente',
    numeroHabitacion INT UNSIGNED NOT NULL,
    idEmpleado INT UNSIGNED NULL,
    CONSTRAINT pk_incidencia PRIMARY KEY (idIncidencia),
    CONSTRAINT fk_incidencia_habitacion FOREIGN KEY (numeroHabitacion)
        REFERENCES Habitacion(numero) ON DELETE CASCADE,
    CONSTRAINT fk_incidencia_empleado FOREIGN KEY (idEmpleado)
        REFERENCES Empleado(idUsuario), -- RN-07
    CONSTRAINT ck_incidencia_empleado CHECK (
        estado = 'pendiente' OR idEmpleado IS NOT NULL
    ), -- RN-07
    CONSTRAINT ck_incidencia_prioridad CHECK (prioridad IN ('baja','media','alta')) -- RN-08
);

-- Cada valoracion pertenece a una reserva; una reserva tiene como maximo una.
CREATE TABLE Valoracion (
    idValoracion INT UNSIGNED AUTO_INCREMENT,
    puntuacion DECIMAL(10,6) NOT NULL,
    comentario VARCHAR(1000) NOT NULL,
    fecha DATE NOT NULL,
    idReserva INT UNSIGNED NOT NULL,
    CONSTRAINT pk_valoracion PRIMARY KEY (idValoracion),
    CONSTRAINT fk_valoracion_reserva FOREIGN KEY (idReserva)
        REFERENCES Reserva(idReserva) ON DELETE CASCADE,
    CONSTRAINT uq_valoracion_reserva UNIQUE (idReserva), -- parte de RN-05
    CONSTRAINT ck_valoracion_puntuacion CHECK (
        puntuacion BETWEEN 1 AND 5 AND puntuacion = ROUND(puntuacion, 1)
    ) -- RN-06: permite 3.5 y rechaza 4.25 sin redondearlo previamente a un decimal
);


