# GESTIÓN HOTELERA - HOTEL IAJE LAS PRADERAS

## Miembros del grupo L3-ABS-4

1. Romero Moreno, Iván
2. Arjona Montaño, Antonio Javier
3. García Galán, Jairo
4. Moreno Ureba, Ernesto

## 1. Introducción al problema

El cliente pide una aplicación donde se pueda manejar la gestión de un hotel, esto incluye: gestionar habitaciones libres, reservas, incidencias de estas, empleados y clientes.

Los usuarios de este proyecto serán la dirección del hotel, empleados y clientes que hacen la reserva.

Los clientes serán las personas que hacen la reserva y que, además, podrán dejar una valoración sobre su estancia en el hotel, que la gestión podrá ver.

Debido al reciente éxito del hotel, la dirección ha decidido digitalizar el proceso de reserva y gestión de habitaciones, junto a la gestión de empleados.

Nuestras expectativas de cara al fin del proyecto son haber logrado la creación de una aplicación que sea efectiva a la hora de administrar el hotel.

## 2. Glosario de términos

### Administrador

Usuario responsable de supervisar el funcionamiento del hotel, con acceso total a los datos del sistema. Puede consultar y gestionar usuarios, clientes, empleados, habitaciones, reservas, servicios, incidencias y valoraciones.
En particular, puede consultar las incidencias pendientes, en curso o resueltas, las reservas asociadas a cada habitación, las valoraciones de los clientes, los datos personales de todos los usuarios y la información laboral de los empleados.

### Cliente

Persona que puede realizar reservas de habitaciones, contratar servicios adicionales y realizar valoraciones sobre su estancia. Un cliente puede ser también empleado del hotel.

### Empleado

Persona que trabaja en el hotel y utiliza el sistema para realizar tareas relacionadas con la gestión de reservas, habitaciones, servicios o incidencias. Su puesto determina sus funciones y permisos. Un empleado puede ser también cliente.

### Estado de la habitación

Situación en la que se encuentra una habitación en un momento determinado: disponible o en mantenimiento. La ocupación en un periodo concreto se determina a partir de sus reservas activas.

### Estado de la incidencia

Situación en la que se encuentra una incidencia registrada en una habitación: pendiente, en curso o resuelta.

### Estado de la reserva

Situación en la que se encuentra una reserva: pendiente, confirmada, cancelada o finalizada.

### Habitación

Unidad de alojamiento del hotel que puede ser reservada por un cliente. Cada habitación dispone de un número, una planta (dato derivado a partir del primer dígito del número), un tipo, una capacidad y un precio, además de un estado que indica su situación actual.

### Incidencia

Problema, avería o situación anómala detectada en una habitación que requiere una actuación por parte del personal del hotel. Tiene un tipo, una prioridad y un estado.

### Mantenimiento

Estado de una habitación que no puede ser reservada porque se está reparando o revisando.

### Nacionalidad

País del que es ciudadano un cliente. Es un dato que el hotel registra de sus huéspedes.

### NSS

Número de la Seguridad Social de un empleado. Es un dato laboral de acceso restringido.

### Número de huéspedes

Cantidad total de personas que se alojarán en una reserva, incluido el titular. Debe ser compatible con la capacidad de la habitación asignada.

### Precio total

Importe final de una reserva (dato derivado), calculado a partir del precio de la habitación durante las noches de estancia más el precio de los servicios contratados.

### Prioridad

Nivel de urgencia de una incidencia: baja, media o alta.

### Puesto

Cargo que desempeña un empleado: limpiador, recepcionista, mantenimiento, cocinero, botones, aparcador de coches.

### Reserva

Registro mediante el cual un cliente, que pasa a ser su titular, solicita y obtiene la asignación de una habitación durante un periodo determinado. Incluye las fechas de entrada y salida, el número de huéspedes, su estado y el precio total. La entrada se realiza siempre a las 14:00 y la salida a las 12:00.

### Salario

Retribución de un empleado. Es un dato laboral de acceso restringido.

### Servicio

Prestación adicional ofrecida por el hotel que puede ser contratada durante una reserva. Tiene un nombre, una descripción y un precio. Por ejemplo: desayuno, servicio de habitaciones o aparcamiento.

### Tipo de habitación

Categorías de habitación disponibles:

- *Individual:* una cama individual y un baño.
- *Doble:* una cama de matrimonio y un baño.
- *Doble con camas separadas:* dos camas individuales y un baño.
- *Triple:* una cama de matrimonio, una cama individual y un baño.
- *Cuádruple:* dos literas (cuatro camas individuales en total) y un baño.
- *Premium:* dos camas de matrimonio separadas por una pared, con un baño para cada una, minibar y acceso prioritario a los servicios del hotel.

### Tipo de incidencia

Motivo de la incidencia: necesita limpieza, plaga, daño de mobiliario, desperfecto de electricidad, desperfecto de inmueble, problema de fontanería, desaparición de material u otras incidencias.

### Titular

Cliente que realiza una reserva y es responsable de ella. Cada reserva tiene un único titular, que es la persona que puede consultarla y, una vez finalizada, valorarla. El titular se aloja en la habitación y cuenta como un huésped más en el número de huéspedes de la reserva.

### Usuario

Persona con una cuenta en el sistema. Puede tener el papel de cliente, de empleado o de ambos a la vez, y además puede disponer de permisos de administrador.

### Valoración

Opinión que el titular de una reserva realiza sobre su experiencia asociada a ella. Incluye una puntuación de 1 a 5 con un máximo de un decimal, un comentario y la fecha en la que se realiza.

## 3. Visión general del sistema

### 3.1. Requisitos generales

**RG1.** El cliente debe poder consultar sus reservas, incluyendo las fechas de entrada y salida (con la hora de entrada, 14:00, y la de salida, 12:00), la habitación asignada, el tipo de habitación, los servicios contratados y el precio total.

**RG2.** El administrador debe poder consultar las habitaciones con incidencias, indicando si están pendientes, en curso o resueltas, y las reservas asociadas a cada habitación.

**RG3.** Los clientes y los administradores deben poder consultar las valoraciones de las estancias.

**RG4.** Los empleados del hotel deben poder consultar las incidencias, su prioridad y su estado.

**RG5.** Cada usuario debe poder consultar sus propios datos personales.

**RG6.** El administrador debe poder consultar los datos de todos los usuarios del sistema.

### 3.2. Usuarios del sistema

En el sistema de gestión hotelera se distinguen tres tipos principales de usuarios: clientes, empleados y administradores.

#### Cliente

Es la persona que utiliza la aplicación para consultar sus reservas, conocer los servicios del hotel y consultar las valoraciones. También podrá realizar valoraciones de sus estancias una vez hayan finalizado. Tendrá acceso a sus propios datos personales y a la información de sus reservas.

#### Empleado

Es la persona que trabaja en el hotel y utiliza la aplicación para realizar las tareas correspondientes a su puesto. Podrá consultar la información necesaria para desempeñar sus funciones, como las habitaciones, las reservas o las incidencias. Dependiendo de su puesto, tendrá permisos específicos dentro del sistema.

Los puestos (limpiador, recepcionista, mantenimiento, cocinero, botones, aparcador de coches) son especializaciones de empleado. Cada requisito funcional indica el puesto que realiza la consulta. Las funcionalidades asociadas a un puesto concreto solo están disponibles para ese puesto y para el administrador.

#### Administrador

Es el usuario responsable de supervisar el funcionamiento del hotel y dispone de acceso total a los datos del sistema. Podrá consultar y gestionar la información almacenada en la base de datos, incluyendo usuarios, clientes, empleados, habitaciones, reservas, servicios, incidencias y valoraciones. Entre otras funciones, podrá consultar las incidencias del hotel, las reservas asociadas a cada habitación, las valoraciones de los clientes, los datos personales de todos los usuarios y la información laboral de los empleados.

##### Compatibilidad entre roles

Una misma persona podrá ser cliente y empleado simultáneamente, tal como se establece en el glosario del proyecto. En ese caso, podrá utilizar las funcionalidades correspondientes a ambos roles.

## 4. Catálogo de requisitos

### 4.1. Requisitos funcionales

#### R.F.01. Consulta de reservas de un cliente

*Origen: RG1*

Como cliente,
quiero consultar mis reservas,
para conocer las fechas, la habitación asignada, los servicios contratados y el precio total.

**Prueba de aceptación**

- Comprobar que solo se muestran las reservas de las que el cliente que realiza la consulta es titular.
- Comprobar que cada reserva muestra las fechas de entrada y salida (con la hora de entrada, 14:00, y la de salida, 12:00), la habitación asignada con su tipo, los servicios contratados y el precio total.
- Comprobar que un cliente sin reservas ve un listado vacío.

#### R.F.02. Listado de habitaciones

*Origen: RG2*

Como empleado con puesto de recepción, limpieza, mantenimiento,
quiero consultar el listado de habitaciones del hotel,
para conocer sus características y su estado actual.

**Prueba de aceptación**

- Comprobar que se muestran todas las habitaciones registradas en el sistema.
- Comprobar que cada habitación muestra su número, planta, tipo, capacidad, precio y estado.

#### R.F.03. Consulta de habitaciones disponibles

*Origen: RG2*

Como empleado con puesto de recepción,
quiero consultar las habitaciones disponibles para un intervalo de fechas,
para informar a los clientes sobre las opciones de alojamiento.

**Prueba de aceptación**

- Comprobar que se muestran las habitaciones que no tienen reservas no canceladas que se solapen con el intervalo consultado (R.N.02).
- Comprobar que no se muestran habitaciones en mantenimiento (R.N.04).
- Comprobar que una habitación cuya reserva termina el día en que empieza el intervalo consultado sí se muestra como disponible.

#### R.F.04. Listado de incidencias

*Origen: RG4*

Como empleado con puesto de recepción, limpieza, mantenimiento,
quiero consultar las incidencias registradas en el hotel ordenadas por prioridad,
para atender primero las más urgentes.

**Prueba de aceptación**

- Comprobar que se muestran todas las incidencias registradas en el sistema.
- Comprobar que cada incidencia muestra su fecha, descripción, tipo, prioridad, estado, habitación afectada y empleado asignado (si lo tiene).
- Comprobar que el listado está ordenado de prioridad alta a baja.
- Comprobar que se pueden filtrar las incidencias por su estado (pendiente, en curso o resuelta).

#### R.F.05. Consulta de reservas de una habitación

*Origen: RG2*

Como administrador,
quiero consultar las reservas asociadas a una habitación,
para conocer su historial de ocupación.

**Prueba de aceptación**

- Comprobar que se muestran todas las reservas asociadas a la habitación seleccionada.
- Comprobar que cada reserva muestra las fechas de entrada y salida, el número de huéspedes y el estado de la reserva.

#### R.F.06. Listado de servicios

*Origen: RG1*

Como cliente,
quiero consultar los servicios ofrecidos por el hotel,
para conocer sus características y precios antes de contratarlos.

**Prueba de aceptación**

- Comprobar que se muestran todos los servicios del catálogo del hotel.
- Comprobar que cada servicio muestra su nombre, descripción y precio.

#### R.F.07. Consulta de empleados

*Origen: RG6*

Como administrador,
quiero consultar el listado de empleados del hotel,
para conocer su información laboral y el puesto que desempeñan.

**Prueba de aceptación**

- Comprobar que se muestran todos los empleados registrados en el sistema.
- Comprobar que se visualizan el NSS, el puesto y el salario de cada empleado.
- Comprobar que un usuario que no es administrador no puede consultar el NSS ni el salario de otros empleados (R.N.11).

#### R.F.08. Consulta de valoraciones

*Origen: RG3*

Como administrador,
quiero consultar las valoraciones realizadas por los clientes,
para conocer su grado de satisfacción con las estancias en el hotel.

**Prueba de aceptación**

- Comprobar que se muestran las valoraciones registradas, incluyendo puntuación, comentario y fecha.
- Comprobar que cada valoración se puede relacionar con la reserva a la que pertenece.
- Comprobar que solo aparecen valoraciones de reservas finalizadas (R.N.05).

#### R.F.09. Consulta de reservas por fechas

*Origen: RG1*

Como empleado con puesto de recepción,
quiero consultar las reservas correspondientes a un intervalo de fechas,
para conocer la actividad prevista del hotel durante ese periodo.

**Prueba de aceptación**

- Comprobar que se muestran las reservas cuya estancia coincide con el intervalo consultado.
- Comprobar que cada resultado muestra las fechas de entrada y salida, el estado de la reserva y la habitación asignada.
- Comprobar que las reservas canceladas se muestran identificadas con su estado y no cuentan como ocupación de la habitación (R.N.02).

#### R.F.10. Consulta de valoraciones por parte de los clientes

*Origen: RG3*

Como cliente,
quiero consultar las valoraciones de otras estancias,
para conocer la opinión de otros huéspedes antes de reservar.

**Prueba de aceptación**

- Comprobar que se muestran la puntuación, el comentario y la fecha de cada valoración.
- Comprobar que no se muestran los datos personales del titular que realizó la valoración.

#### R.F.11. Consulta de datos personales propios

*Origen: RG5*

Como usuario del sistema,
quiero consultar mis datos personales,
para comprobar que la información que el hotel tiene de mí es correcta.

**Prueba de aceptación**

- Comprobar que el usuario ve únicamente sus propios datos.
- Comprobar que un usuario que es cliente y empleado a la vez ve los datos de ambos roles.

#### R.F.12. Consulta de datos de todos los usuarios

*Origen: RG6*

Como administrador,
quiero consultar los datos de todos los usuarios del sistema,
para gestionar la información de clientes y empleados.

**Prueba de aceptación**

- Comprobar que se muestran todos los usuarios registrados, con su rol (cliente, empleado o ambos).
- Comprobar que un usuario sin rol de administrador no puede acceder a este listado.

#### R.F.13. Consulta de incidencias de una habitación

*Origen: RG2*

Como administrador,
quiero consultar las incidencias de una habitación concreta, incluidas las resueltas,
para conocer su historial de problemas.

**Prueba de aceptación**

- Comprobar que se muestran todas las incidencias de la habitación seleccionada, con estado pendiente, en curso o resuelta.
- Comprobar que no se muestran incidencias de otras habitaciones.

#### 4.1.1. Requisitos de información

##### R.I.01. Información de los usuarios

Como administrador,
quiero almacenar los datos de los usuarios del sistema,
para poder identificarlos y gestionar sus permisos de acceso.

**Prueba de aceptación**

- Comprobar que cada usuario tiene un identificador único.
- Comprobar que se almacenan sus datos personales.
- Comprobar que se identifica si el usuario es cliente, empleado, administrador o tiene varios roles compatibles.
- Comprobar que un usuario puede ser cliente y empleado simultáneamente.

##### R.I.02. Información de los clientes

Como administrador,
quiero almacenar la información de los clientes,
para relacionarlos con sus reservas y valoraciones.

**Prueba de aceptación**

- Comprobar que cada cliente está asociado a un usuario del sistema.
- Comprobar que se almacena la nacionalidad de cada cliente.
- Comprobar que un cliente puede realizar varias reservas.
- Comprobar que un cliente puede estar registrado sin haber realizado ninguna reserva.

##### R.I.03. Información de los empleados

Como administrador,
quiero almacenar la información laboral de los empleados,
para conocer sus puestos y gestionar el personal del hotel.

**Prueba de aceptación**

- Comprobar que cada empleado está asociado a un usuario.
- Comprobar que se almacena el NSS, puesto de trabajo y salario de cada empleado.
- Comprobar que no existen dos empleados con el mismo NSS (R.N.10).
- Comprobar que únicamente el administrador puede consultar el NSS y el salario (R.N.11).

##### R.I.04. Información de las habitaciones

Como empleado de recepción,
quiero almacenar los datos de las habitaciones,
para conocer sus características y controlar su disponibilidad.

**Prueba de aceptación**

- Comprobar que cada habitación tiene un número único (R.N.12).
- Comprobar que se almacena su tipo, capacidad, precio y estado, y se obtiene su planta como dato derivado del número.
- Comprobar que el estado de la habitación puede ser disponible o en mantenimiento.
- Comprobar que una habitación puede estar relacionada con varias reservas e incidencias.

##### R.I.05. Información de las reservas

Como empleado de recepción,
quiero almacenar la información de las reservas,
para controlar las estancias de los clientes y las habitaciones asignadas.

**Prueba de aceptación**

- Comprobar que cada reserva tiene un identificador único.
- Comprobar que se almacenan las fechas de entrada y salida, número de huéspedes, estado y se calcula su precio total como dato derivado (R.N.09).
- Comprobar que cada reserva está asociada a un único cliente titular y una habitación.
- Comprobar que una reserva puede tener varios servicios contratados.
- Comprobar que se respetan las reglas de fechas, solapamiento y capacidad (R.N.01, R.N.02 y R.N.03).

##### R.I.06. Información de los servicios

Como administrador,
quiero almacenar los servicios adicionales ofrecidos por el hotel,
para que los clientes puedan conocerlos y contratarlos.

**Prueba de aceptación**

- Comprobar que cada servicio tiene un identificador único.
- Comprobar que se almacena su nombre, descripción y precio.
- Comprobar que una reserva puede incluir varios servicios y que un servicio puede estar asociado a distintas reservas.
- Comprobar que los servicios contratados se tienen en cuenta para calcular el precio total de la reserva (R.N.09).

##### R.I.07. Información de las incidencias

Como empleado de mantenimiento,
quiero almacenar las incidencias de las habitaciones,
para conocer los problemas y facilitar su resolución.

**Prueba de aceptación**

- Comprobar que cada incidencia tiene un identificador único.
- Comprobar que se almacena su fecha, descripción, tipo, prioridad y estado.
- Comprobar que cada incidencia está asociada a una habitación y que una habitación puede tener varias incidencias.
- Comprobar que el estado de una incidencia puede ser pendiente, en curso o resuelta.
- Comprobar que una incidencia pendiente puede estar sin empleado asignado (R.N.07).

##### R.I.08. Información de las valoraciones

Como administrador,
quiero almacenar las valoraciones realizadas por los clientes,
para conocer su grado de satisfacción y mejorar los servicios del hotel.

**Prueba de aceptación**

- Comprobar que cada valoración tiene un identificador único.
- Comprobar que se almacena la puntuación, comentario y fecha de realización.
- Comprobar que cada valoración está asociada a una reserva.
- Comprobar que la puntuación está entre 1 y 5, con un máximo de un decimal (R.N.06).
- Comprobar que cada reserva finalizada puede tener como máximo una valoración realizada por su titular (R.N.05).

#### 4.1.2. Reglas de negocio

##### R.N.01. Fechas de una reserva

La fecha de salida de una reserva deberá ser posterior a la fecha de entrada. La hora de entrada es siempre las 14:00 y la hora de salida siempre las 12:00.

**Prueba de aceptación**

- Crear una reserva con entrada el 10/10 y salida el 12/10: se acepta, con entrada a las 14:00 del 10/10 y salida a las 12:00 del 12/10.
- Crear una reserva con entrada y salida el mismo día: se rechaza.
- Crear una reserva con salida anterior a la entrada: se rechaza.
- Comprobar que cualquier reserva creada tiene hora de entrada 14:00 y hora de salida 12:00.

##### R.N.02. Solapamiento de reservas

Una misma habitación no podrá estar asignada a dos reservas no canceladas cuyos periodos de estancia se solapen. Dos periodos se solapan cuando la fecha de entrada de cada uno es anterior a la fecha de salida del otro, de modo que una reserva puede empezar el mismo día en que otra termina (la salida es a las 12:00 y la entrada a las 14:00).

**Prueba de aceptación**

- Reservar la habitación 101 del 10/10 al 15/10 y después del 12/10 al 14/10: la segunda se rechaza.
- Reservar la habitación 101 del 10/10 al 15/10 y después del 15/10 al 18/10: se acepta.
- Reservar la habitación 101 del 10/10 al 15/10, cancelar esa reserva y reservar del 12/10 al 14/10: se acepta.

##### R.N.03. Capacidad de la habitación

El número de huéspedes de una reserva, incluido el titular, deberá ser al menos 1 y no podrá superar la capacidad máxima de la habitación asignada.

**Prueba de aceptación**

- Reservar una habitación de capacidad 2 para 2 huéspedes (titular incluido): se acepta.
- Reservar una habitación de capacidad 2 para 3 huéspedes (titular incluido): se rechaza.
- Reservar una habitación de capacidad 2 para el titular y 2 acompañantes (3 huéspedes en total): se rechaza.
- Reservar cualquier habitación para 0 huéspedes: se rechaza.

##### R.N.04. Estado de la habitación

Una habitación que se encuentre en mantenimiento no podrá ser asignada a una nueva reserva.

**Prueba de aceptación**

- Intentar reservar una habitación en estado "mantenimiento": se rechaza.
- Intentar reservar una habitación en estado "disponible" con fechas libres: se acepta.

##### R.N.05. Valoración de una estancia

Cada reserva podrá tener asociada como máximo una valoración, y solo podrá ser valorada una vez que su estado sea "finalizada".

**Prueba de aceptación**

- Registrar una valoración para una reserva en estado "finalizada" sin valoración previa: se acepta.
- Intentar registrar una segunda valoración para una reserva que ya tiene una valoración asociada: se rechaza.
- Valorar una reserva en estado "pendiente", "confirmada" o "cancelada": se rechaza.

##### R.N.06. Puntuación de una valoración

La puntuación de una valoración deberá ser un número comprendido entre 1 y 5, ambos incluidos, con un máximo de un decimal.

**Prueba de aceptación**

- Registrar valoraciones con puntuación 1, 3,5 y 5: se aceptan.
- Registrar una valoración con puntuación 4,25 (dos decimales): se rechaza.
- Registrar una valoración con puntuación 0: se rechaza.
- Registrar una valoración con puntuación 0,5: se rechaza.
- Registrar una valoración con puntuación 5,1: se rechaza.

##### R.N.07. Gestión de incidencias

Una incidencia solo podrá ser asignada a un empleado del hotel. Mientras esté pendiente, podrá permanecer sin empleado asignado.

**Prueba de aceptación**

- Registrar una incidencia pendiente sin empleado asignado: se acepta.
- Asignar una incidencia a un usuario que es empleado: se acepta.
- Asignar una incidencia a un usuario que solo es cliente: se rechaza.

##### R.N.08. Prioridad de una incidencia

La prioridad de una incidencia solo podrá ser baja, media o alta.

**Prueba de aceptación**

- Registrar incidencias con prioridad baja, media y alta: se aceptan.
- Registrar una incidencia con prioridad "urgente": se rechaza.

##### R.N.09. Precio total de una reserva

El precio total de una reserva será el precio de la habitación multiplicado por el número de noches, más la suma de los precios de los servicios contratados. El número de noches es la diferencia en días entre la fecha de entrada y la fecha de salida.

**Prueba de aceptación**

- Reserva de 3 noches en una habitación de 80 € sin servicios: el precio total es 240 €.
- Reserva de 3 noches en una habitación de 80 € con un servicio de 15 €: el precio total es 255 €.

##### R.N.10. Unicidad del NSS

Dos empleados no podrán tener el mismo NSS.

**Prueba de aceptación**

- Registrar un empleado con un NSS nuevo: se acepta.
- Registrar un segundo empleado con un NSS ya existente: se rechaza.

##### R.N.11. Acceso a la información laboral

El NSS y el salario de un empleado solo podrán ser consultados por el administrador.

**Prueba de aceptación**

- El administrador consulta el NSS y el salario de un empleado: se muestran.
- Un empleado sin rol de administrador intenta consultar el salario de otro empleado: se deniega.
- Un cliente intenta consultar datos laborales: se deniega.

##### R.N.12. Número de habitación

Cada habitación tendrá un número que la identifique y que no podrá repetirse en el hotel.

**Prueba de aceptación**

- Registrar la habitación 101 por primera vez: se acepta.
- Registrar otra habitación con el número 101: se rechaza.

##### R.N.13. Edad mínima del titular de una reserva

Solo podrá realizar una reserva un cliente que tenga al menos 18 años cumplidos en la fecha de entrada de la reserva. La edad se calcula a partir de la fecha de nacimiento del cliente.

**Prueba de aceptación**

- Un cliente de 17 años crea una reserva: se rechaza.
- Un cliente de 45 años crea una reserva: se acepta.

### 4.2. Mapa de historias de usuario

**R.G. 01. Consulta de reservas**
Como usuario,
quiero poder consultar los datos de mi reserva
para poder organizar mi estancia mejor.

**R.G. 02. Consulta de datos de habitaciones**
Como administrador,
quiero poder consultar qué habitaciones están disponibles
para poder realizar una correcta organización del hotel.

**R.G. 03. Consulta de valoraciones**
Como usuario del sistema
quiero poder ver las valoraciones de las habitaciones
para conocer las opiniones de otros huéspedes sobre las habitaciones.

**R.G. 04. Consulta de incidencias**
Como empleado
quiero poder consultar las habitaciones con incidencias y el estado de estas
para poder solucionarlas lo antes posible.

**R.G. 05. Consulta de datos personales**
Como usuario
quiero consultar mis propios datos personales
para cambiarlos si es necesario.

**R.G. 06. Administración de datos**
Como administrador
quiero poder consultar los datos de todos los usuarios
para gestionar reservas de clientes y el trabajo de los empleados.

**R.F.01. Consulta de reservas de un cliente**
Como cliente,
quiero consultar mis reservas,
para conocer las fechas, la habitación asignada, los servicios contratados y el precio total.

**R.F.02. Listado de habitaciones**
Como empleado con puesto de recepción, limpieza, mantenimiento,
quiero consultar el listado de habitaciones del hotel,
para conocer sus características y su estado actual.

**R.F.03. Consulta de habitaciones disponibles**
Como empleado con puesto de recepción,
quiero consultar las habitaciones disponibles para un intervalo de fechas,
para informar a los clientes sobre las opciones de alojamiento.

**R.F.04. Listado de incidencias**
Como empleado con puesto de recepción, limpieza, mantenimiento,
quiero consultar las incidencias registradas en el hotel ordenadas por prioridad,
para atender primero las más urgentes.

**R.F.05. Consulta de reservas de una habitación**
Como administrador,
quiero consultar las reservas asociadas a una habitación,
para conocer su historial de ocupación.

**R.F.06. Listado de servicios**
Como cliente,
quiero consultar los servicios ofrecidos por el hotel,
para conocer sus características y precios antes de contratarlos.

**R.F.07. Consulta de empleados**
Como administrador,
quiero consultar el listado de empleados del hotel,
para conocer su información laboral y el puesto que desempeñan.

**R.F.08. Consulta de valoraciones**
Como administrador,
quiero consultar las valoraciones realizadas por los clientes,
para conocer su grado de satisfacción con las estancias en el hotel.

**R.F.09. Consulta de reservas por fechas**
Como empleado con puesto de recepción,
quiero consultar las reservas correspondientes a un intervalo de fechas,
para conocer la actividad prevista del hotel durante ese periodo.

**R.F.10. Consulta de valoraciones por parte de los clientes**
Como cliente,
quiero consultar las valoraciones de otras estancias,
para conocer la opinión de otros huéspedes antes de reservar.

**R.F.11. Consulta de datos personales propios**
Como usuario del sistema,
quiero consultar mis datos personales,
para comprobar que la información que el hotel tiene de mí es correcta.

**R.F.12. Consulta de datos de todos los usuarios**
Como administrador,
quiero consultar los datos de todos los usuarios del sistema,
para gestionar la información de clientes y empleados.

**R.F.13. Consulta de incidencias de una habitación**
Como administrador,
quiero consultar las incidencias de una habitación concreta,
incluidas las resueltas, para conocer su historial de problemas.

**R.N.01. Fechas de una reserva**
Como administrador del hotel,
quiero que la fecha de salida sea siempre posterior a la de entrada
para un correcto funcionamiento de reservas del hotel.

**R.N.02. Solapamiento de reservas**
Como administrador
quiero que 2 reservas no se solapen
para evitar que varios clientes ocupen la misma habitación a la vez.

**R.N.03. Capacidad de la habitación**
Como administrador
quiero que el número de personas por reserva sea mayor o igual que uno y no supere la capacidad máxima de la habitación
para evitar reservas vacias o que superen el aforo.

**R.N.04. Estado de la habitación**
Como administrador
quiero saber el estado de las habitaciones
para no asignar una que esté en mantenimiento.

**R.N.05. Valoración de una estancia**
Como administrador
quiero que cada reserva pueda tener como máximo una valoración y solo cuando esté finalizada
para asegurar que las opiniones reflejan estancias reales y evitar valoraciones duplicadas.

**R.N.06. Puntuación de una valoración**
Como administrador
quiero que la puntuación de la reserva esté comprendida entre 1 y 5 con hasta una cifra decimal
para facilitar la lectura de la puntuación de la reserva.

**R.N.07. Gestión de incidencias**
Como administrador
quiero que a cada incidencia le corresponda un empleado (o ninguno dependiendo de su estado)
para agilizar su resolución.

**R.N.08. Prioridad de una incidencia**
Como administrador
quiero que solo pueda haber tres tipos de prioridades para las incidencias
para clasificar las incidencias según su urgencia.

**R.N.09. Precio total de una reserva**
Como administrador
quiero calcular el precio de una habitación dependiendo del número de noches de la estancia y los servicios contratados
para conocer el importe exacto de cada estancia.

**R.N.10. Unicidad del NSS**
Como administrador
quiero que dos empleados no puedan compartir NSS
para evitar empleados duplicados.

**R.N.11. Acceso a la información laboral**
Como administrador
quiero que los datos de salario y NSS de los empleados sean accesibles solo para los administradores
para la protección de datos.

**R.N.12. Número de habitación**
Como administrador
quiero que el número de las habitaciones sea único
para evitar habitaciones repetidas.

**R.N.13. Edad mínima del titular de una reserva**
Como administrador
quiero que solo los clientes mayores de edad puedan realizar reservas
para cumplir con la normativa legal del hotel.

### 4.3. Requisitos no funcionales

**R.N.F. 01. Protección de datos personales**
Como usuario del sistema
quiero que mis datos personales solo puedan ser consultados por mí y por los usuarios que tengan autorización, para que mi información personal esté protegida.

**R.N.F. 02. Confidencialidad de la información laboral**
Como empleado del hotel
quiero que mi NSS y mi salario solo puedan ser consultados por el administrador
para que mi información laboral sea confidencial.

**R.N.F. 03. Autenticación**
Como administrador
quiero que todo acceso al sistema requiera identificarse con usuario y contraseña
para que solo las personas autorizadas puedan utilizarlo.

**R.N.F. 04. Control de acceso por rol y puesto**
Como administrador
quiero que cada usuario solo pueda utilizar las funcionalidades de su rol y, en el caso de los empleados, de su puesto
para evitar accesos a información que no le corresponde.

**R.N.F. 05. Rendimiento**
Como empleado del hotel
quiero que las consultas y listados se muestren en menos de 3 segundos
para poder atender a los clientes sin esperas.

**R.N.F. 06. Usabilidad**
Como empleado del hotel
quiero poder utilizar el sistema sin formación técnica previa
para realizar mis tareas desde el primer día.

## 5. Modelo conceptual

### 5.1. Diagramas de clases UML

Aqui se presenta el diagrama de clases:

![Diagrama de clases UML](diagramas/DiagramaClases.svg)

### 5.2. Escenarios de prueba

**ESCENARIO DE PRUEBA EP-01: Reserva válida con servicio y valoración**

Objetivo: Comprobar que un cliente mayor de edad puede reservar una habitación dentro de su capacidad, contratar un servicio, y que una vez finalizada la reserva puede registrar una valoración, con el precio total calculado correctamente.

Descripción textual: Bruno Artigas (nacido en 1990) reserva la habitación 101, de capacidad 2 y 80 € la noche, del 10/10/2026 al 13/10/2026 para 2 huéspedes. Contrata el servicio “Desayuno” por valor de 15€. La reserva pasa por pendiente, confirmada y finalizada, y después Bruno registra una valoración de 4,5. El precio total es 80 × 3 + 15 = 255 €.

Reglas de negocio aplicadas: RN-01, RN-03, RN-05, RN-06, RN-09, RN-13.

Objetos involucrados:

`u1.Cliente` (nombre="Bruno", apellido="Artigas", dni="20131126V", fechaNacimiento=12/05/1990, correoElectronico="brunoartigas@gmail.com", numeroTelefono=679523653, contraseña="********", nacionalidad="Española")
`h1.Habitación` (número=101, tipo=doble, capacidad=2, precio=80, estado=disponible)\
`s1.Servicio` (nombre="Desayuno", descripcion="Desayuno buffet", precio=15)\
`r1.Reserva` (fechaEntrada=10/10/2026, fechaSalida=13/10/2026, númeroHuéspedes=2, estadoReserva=finalizada, precioTotal=255)\
`v1.Valoración` (puntuación=4.5, descripcion="Muy buena estancia", fechaValoración=14/10/2026)

![Diagrama de objetos EP-01](diagramas/EP-01.svg)

**ESCENARIO DE PRUEBA EP-02: Disponibilidad de habitaciones**

Objetivo: Comprobar que el sistema rechaza reservas que se solapan con otra o que usan una habitación en mantenimiento, que acepta una reserva que empieza el mismo día en que otra termina, y que rechaza la reserva de un cliente menor de edad.

Descripción textual: El hotel tiene dos habitaciones: la 101 (disponible) y la 102 (en mantenimiento). La 101 tiene una reserva confirmada de Carlos del 10/10 al 15/10. Se prueban cinco intentos de reserva y solo se aceptan los que cumplen las reglas.

Reglas de negocio aplicadas: RN-02, RN-04, RN-13.

Objetos involucrados:

`u1.Cliente` (nombre="Carlos", apellido="Pérez", dni="67485926L", fechaNacimiento=20/08/1985, correoElectronico="carlos.perez@gmail.com", numeroTelefono=611223344, contraseña="********", nacionalidad="Española")\
`u2.Cliente` (nombre="Ana", apellido="Soto", dni="82036471M", fechaNacimiento=14/02/1992, correoElectronico="ana.soto@gmail.com", numeroTelefono=622334455, contraseña="********", nacionalidad="Española")\
`u3.Cliente` (nombre="Lucía", apellido="Navarro", dni="90517342K", fechaNacimiento=14/06/2010, correoElectronico="lucia.navarro@gmail.com", numeroTelefono=633445566, contraseña="********", nacionalidad="Española")\
`h1.Habitación` (número=101, tipo=doble, capacidad=2, precio=80, estado=disponible)\
`h2.Habitación` (número=102, tipo=doble, capacidad=2, precio=80, estado=mantenimiento)\
`r1.Reserva` (fechaEntrada=10/10/2026, fechaSalida=15/10/2026, númeroHuéspedes=2, estadoReserva=confirmada, /precioTotal=400)\
`r2.Reserva` (fechaEntrada=15/10/2026, fechaSalida=18/10/2026, númeroHuéspedes=1, estadoReserva=pendiente, /precioTotal=240)

| Intento | Resultado esperado | Motivo |
| --- | --- | --- |
| Habitación 101, del 12/10 al 14/10 | Rechazado | Se solapa con r1 (RN-02) |
| Habitación 101, del 15/10 al 18/10 | Aceptado (es r2) | Empieza el día en que termina r1 |
| Habitación 102 | Rechazado | En mantenimiento (RN-04) |
| Cliente de 17 años reserva la 101 | Rechazado | Menor de edad (RN-13) |

![Diagrama de objetos EP-02](diagramas/EP-02.svg)

**ESCENARIO DE PRUEBA EP-03: Gestión de incidencias y empleados**

Objetivo: Comprobar que las incidencias solo se asignan a empleados y no pueden asignarse una vez resueltas, que una incidencia pendiente puede quedar sin asignar, y que no puede haber dos empleados con el mismo NSS.

Descripción textual: Marta García es a la vez clienta y empleada (recepcionista), Pedro Porro es empleado de mantenimiento y Laura Lebrel es solo clienta. En la habitación 104 hay tres incidencias: una pendiente sin asignar, una en curso asignada a Pedro y una resuelta. Se prueban varias asignaciones y altas, y solo se aceptan las válidas.

Reglas de negocio aplicadas: RN-07, RN-08, RN-10.

Objetos involucrados:

`u1.Cliente/Empleado` (nombre="Marta", apellido="García", dni="23456789B", fechaNacimiento=03/03/1995, correoElectronico="marta.garcia@gmail.com", numeroTelefono=644556677, contraseña="********", nacionalidad="Española", nss="281234567890", puesto=recepcionista, salario=1500)\
`u2.Empleado` (nombre="Pedro", apellido="Porro", dni="87149586S", fechaNacimiento=09/11/1988, correoElectronico="pedro.porro@gmail.com", numeroTelefono=655667788, contraseña="********", nss="285496387412", puesto=mantenimiento, salario=1600)\
`u3.Cliente` (nombre="Laura", apellido="Lebrel", dni="74581469L", fechaNacimiento=22/12/1966, correoElectronico="laura.lebrel@gmail.com", numeroTelefono=666778899, contraseña="********", nacionalidad="Española")\
`h1.Habitación` (número=104, tipo=triple, capacidad=3, precio=95, estado=disponible)\
`i1.Incidencia` (fecha=01/10/2026, descripcion="Cama sin hacer", estadoIncidencia=pendiente, prioridad=baja, tipoIncidencia=necesitaLimpieza)\
`i2.Incidencia` (fecha=02/10/2026, descripcion="Enchufe sin corriente", estadoIncidencia=enCurso, prioridad=media, tipoIncidencia=desperfectoElectricidad)\
`i3.Incidencia` (fecha=28/09/2026, descripcion="Hormigas en la terraza", estadoIncidencia=resuelta, prioridad=alta, tipoIncidencia=plaga)


| Intento | Resultado esperado | Motivo |
|---|---|---|
| Registrar i1 pendiente sin empleado | Aceptado | RN-07 |
| Asignar i2 (en curso) a Pedro | Aceptado | RN-07 |
| Registrar una incidencia en curso sin empleado | Rechazado | RN-07 |
| Asignar i1 a Laura (solo clienta) | Rechazado | RN-07 |
| Crear empleado con NSS 281234567890 | Rechazado | RN-10 |
| Crear incidencia con prioridad "urgente" | Rechazado | RN-08 |

![Diagrama de objetos EP-03](diagramas/EP-03.svg)

## 6. Matrices de trazabilidad

- Matriz de trazabilidad entre los elementos del modelo conceptual y los requisitos.

| | RI.01 | RI.02 | RI.03 | RI.04 | RI.05 | RI.06 | RI.07 | RI.08 |
|---|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|
| **E** Usuario | X | X | X | | | | | |
| **E** Cliente | X | X | | | X | | | |
| **E** Empleado | X | | X | | | | X | |
| **E** Habitación | | | | X | X | | X | |
| **E** Reserva | | X | | X | X | X | | X |
| **E** Servicio | | | | | X | X | | |
| **E** Incidencia | | | | X | | | X | |
| **E** Valoración | | | | | | | | X |
| **A** Cliente – Usuario (perteneceA) | X | X | | | | | | |
| **A** Cliente – Reserva (realiza) | | X | | | X | | | |
| **A** Reserva – Habitación (asignación) | | | | X | X | | | |
| **A** Reserva – Servicio (contrata) | | | | | X | X | | |
| **A** Incidencia – Empleado (atiende) | | | | | | | X | |
| **A** Incidencia – Habitación (afecta) | | | | X | | | X | |
| **A** Reserva – Valoración (asociada a) | | | | | | | | X |
| **R** RN-01: Fechas y horas de entrada y salida | | | | | X | | | |
| **R** RN-02: Solapamiento de reservas | | | | | X | | | |
| **R** RN-03: Capacidad de la habitación | | | | X | X | | | |
| **R** RN-04: Estado de la habitación | | | | X | X | | | |
| **R** RN-05: Valoración de una estancia | | | | | | | | X |
| **R** RN-06: Puntuación de una valoración | | | | | | | | X |
| **R** RN-07: Gestión de incidencias | | | | | | | X | |
| **R** RN-08: Prioridad de una incidencia | | | | | | | X | |
| **R** RN-09: Precio total de una reserva | | | | | X | X | | |
| **R** RN-10: Unicidad del NSS | | | X | | | | | |
| **R** RN-11: Acceso a la información laboral | | | X | | | | | |
| **R** RN-12: Número de habitación | | | | X | | | | |

| | RN-01 | RN-02 | RN-03 | RN-04 | RN-05 | RN-06 | RN-07 | RN-08 | RN-09 | RN-10 | RN-11 | RN-12 | RN-13 |
|---|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|
| **E** Usuario | | | | | | | | | | | | | |
| **E** Cliente | | | | | | | | | | | | | X |
| **E** Empleado | | | | | | | X | | | X | X | | |
| **E** Habitación | | X | X | X | | | | | X | | | X | |
| **E** Reserva | X | X | X | X | X | | | | X | | | | X |
| **E** Servicio | | | | | | | | | X | | | | |
| **E** Incidencia | | | | | | | X | X | | | | | |
| **E** Valoración | | | | | X | X | | | | | | | |
| **A** Cliente – Usuario (perteneceA) | | | | | | | | | | | | | |
| **A** Cliente – Reserva (realiza) | | | | | | | | | | | | | X |
| **A** Reserva – Habitación (asignación) | | X | X | X | | | | | X | | | | |
| **A** Reserva – Servicio (contrata) | | | | | | | | | X | | | | |
| **A** Incidencia – Empleado (atiende) | | | | | | | X | | | | | | |
| **A** Incidencia – Habitación (afecta) | | | | | | | | | | | | | |
| **A** Reserva – Valoración (asociada a) | | | | | X | | | | | | | | |
| **R** RN-01: Fechas y horas de entrada y salida | X | | | | | | | | | | | | |
| **R** RN-02: Solapamiento de reservas | | X | | | | | | | | | | | |
| **R** RN-03: Capacidad de la habitación | | | X | | | | | | | | | | |
| **R** RN-04: Estado de la habitación | | | | X | | | | | | | | | |
| **R** RN-05: Valoración de una estancia | | | | | X | | | | | | | | |
| **R** RN-06: Puntuación de una valoración | | | | | | X | | | | | | | |
| **R** RN-07: Gestión de incidencias | | | | | | | X | | | | | | |
| **R** RN-08: Prioridad de una incidencia | | | | | | | | X | | | | | |
| **R** RN-09: Precio total de una reserva | | | | | | | | | X | | | | |
| **R** RN-10: Unicidad del NSS | | | | | | | | | | X | | | |
| **R** RN-11: Acceso a la información laboral | | | | | | | | | | | X | | |
| **R** RN-12: Número de habitación | | | | | | | | | | | | X | |
| **R** RN-13: Edad mínima del titular | | | | | | | | | | | | | X |

| | RF-01 | RF-02 | RF-03 | RF-04 | RF-05 | RF-06 | RF-07 | RF-08 | RF-09 | RF-10 | RF-11 | RF-12 | RF-13 |
|---|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|
| **E** Usuario | | | | | | | X | | | | X | X | |
| **E** Cliente | X | | | | | | | | | X | X | X | |
| **E** Empleado | | X | X | X | | | X | | X | | X | X | |
| **E** Habitación | X | X | X | X | X | | | | X | | | | X |
| **E** Reserva | X | | X | | X | | | X | X | X | | | |
| **E** Servicio | X | | | | | X | | | | | | | |
| **E** Incidencia | | | | X | | | | | | | | | X |
| **E** Valoración | | | | | | | | X | | X | | | |
| **A** Cliente – Usuario (perteneceA) | | | | | | | | | | | X | X | |
| **A** Cliente – Reserva (realiza) | X | | | | | | | | | | | | |
| **A** Reserva – Habitación (asignación) | X | | X | | X | | | | X | | | | |
| **A** Reserva – Servicio (contrata) | X | | | | | | | | | | | | |
| **A** Incidencia – Empleado (atiende) | | | | X | | | | | | | | | |
| **A** Incidencia – Habitación (afecta) | | | | X | | | | | | | | | X |
| **A** Reserva – Valoración (asociada a) | | | | | | | | X | | X | | | |
| **R** RN-01: Fechas y horas de entrada y salida | X | | | | | | | | | | | | |
| **R** RN-02: Solapamiento de reservas | | | X | | | | | | X | | | | |
| **R** RN-03: Capacidad de la habitación | | | | | | | | | | | | | |
| **R** RN-04: Estado de la habitación | | | X | | | | | | | | | | |
| **R** RN-05: Valoración de una estancia | | | | | | | | X | | | | | |
| **R** RN-06: Puntuación de una valoración | | | | | | | | X | | | | | |
| **R** RN-07: Gestión de incidencias | | | | | | | | | | | | | |
| **R** RN-08: Prioridad de una incidencia | | | | X | | | | | | | | | |
| **R** RN-09: Precio total de una reserva | X | | | | | | | | | | | | |
| **R** RN-10: Unicidad del NSS | | | | | | | X | | | | | | |
| **R** RN-11: Acceso a la información laboral | | | | | | | X | | | | | | |
| **R** RN-12: Número de habitación | | X | | | | | | | | | | | |
| **R** RN-13: Edad mínima del titular | | | | | | | | | | | | | |

## 7. Modelo relacional en 3FN

Las relaciones obtenidas en 3FN al pasar de modelo conceptual a modelo relacional son las siguientes:

  -Usuarios(idUsuario [PK], dni [AK], correoElectronico [AK], nombre, apellido, fechaNacimiento, numeroTelefono, contrasena, esAdmin)
  
  -Empleados(idEmpleado [PK], nss [AK], idUsuario [AK, FK $\rightarrow$ Usuarios], puesto, salario)
  
  -Clientes(idCliente [PK], idUsuario [AK, FK $\rightarrow$ Usuarios], salario)
  
  -Habitaciones(idHabitación [PK], correoElectronico [AK], tipo, capacidad, precio, estado)
  
  -Reservas(idReserva [PK], idCliente [FK $\rightarrow$ Clientes], idHabitación [FK $\rightarrow$ Habitaciones], fechaEntrada, fechaSalida, numeroHuespedes, estado)
  
  -Valoraciones(idValoracion [PK], idReserva [AK, FK $\rightarrow$ Reservas], puntuacion, comentario, fecha)
  
  -Incidencias(idCliente[PK], idHabitación [FK $\rightarrow$ Habitaciones], idEmpleado [FK $\rightarrow$ Empleados], fecha, descripcion, tipo, prioridad, estado)
  
  -Servicios(idServicio[PK], nombre [AK], descripcion, precio)
  
  -ServiciosReservas(idServiciosReservas [PK], idReserva [AK, FK $\rightarrow$ Reservas], idServicio [AK, FK $\rightarrow$ Servicios])

### 7.1.  Justificación de la estrategia de transformación de jerarquías

En el Modelo Conceptual se identificó una jerarquía formada por la entidad supertipo Usuario y las entidades subtipo Empleado y Cliente, definida por las restricciones completa y solapada, indicando que un usuario es al menos uno de los dos subtipos y que puede desempeñar ambos roles a la vez.

La estrategia usada para la transformación ha sido crear una tabla por tipo y tabla por subtipo, vinculando los subtipos a Usuarios mediante una clave foránea. 

Se ha decidido usar esta transformación para eliminar valores nulos en la base de datos. Además, al otorgar a cada subtipo de una tabla propia podemos hacer que un usuario este referido simultaneamente a un empleado y a un cliente.

### 8. Matriz de trazabilidad MC/SQL (opcional)

- Restricciones sobre el MC / Elementos del modelo tecnológico (SQL) (Triggers, checks, etc.)
- Incluir Reglas de negocio — Constraints/Triggers en las matrices de trazabilidad para el entregable 3

|       | EntidadX   | AsociaciónX  | RestricciónX  | Entidad2 ...   |
|:-------|:-------|:-------|:-------|:-------|
| TABLA-1 |        |        |        |        |
| TABLA-2 |        |        |        |        |
| TABLA-3 |        |        |        |        |
| TABLA-4 |        |        |        |        |
| TRIG-1 |        |        |        |        |
| TRIG-2 | X      | X      |        | X      |
| TRIG-3 |        | X      |        | X      |
| TRIG-4 |        |        | X      |        |
| CONST-1 |        |        |        |        |
| CONST-2 | X      | X      |        | X      |
| CONST-3 |        | X      |        | X      |
| CONST-4 |        |        | X      |        |

## 8. Matriz de trazabilidad MC/SQL

**Entidades:** Usu (Usuario), Cli (Cliente), Emp (Empleado), Hab (Habitación), Res (Reserva), Ser (Servicio), Inc (Incidencia), Val (Valoración).

**Asociaciones:** A1 Cliente–Usuario (perteneceA), A2 Cliente–Reserva (realiza), A3 Reserva–Habitación (asignación), A4 Reserva–Servicio (contrata), A5 Incidencia–Empleado (atiende), A6 Incidencia–Habitación (afecta), A7 Reserva–Valoración (asociada a).

| Elemento SQL | Usu | Cli | Emp | Hab | Res | Ser | Inc | Val | A1 | A2 | A3 | A4 | A5 | A6 | A7 | RN01 | RN02 | RN03 | RN04 | RN05 | RN06 | RN07 | RN08 | RN09 | RN10 | RN12 | RN13 |
|:--|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|
| Usuarios | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| Clientes |  | X |  |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| Empleados |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| Habitaciones |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| Servicios |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| Reservas |  |  |  |  | X |  |  |  |  | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| ServiciosContratados |  |  |  |  |  |  |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| Incidencias |  |  |  |  |  |  | X |  |  |  |  |  | X | X |  |  |  |  |  |  |  |  |  |  |  |  |  |
| Valoraciones |  |  |  |  |  |  |  | X |  |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |
| trg_reserva_before_insert | X | X |  | X | X |  |  |  |  | X | X |  |  |  |  | X | X | X | X |  |  |  |  |  |  |  | X |
| trg_reserva_before_update | X | X |  | X | X |  |  |  |  | X | X |  |  |  |  | X | X | X | X |  |  |  |  |  |  |  | X |
| trg_valoraciones_before_insert |  |  |  |  | X |  |  | X |  |  |  |  |  |  | X |  |  |  |  | X |  |  |  |  |  |  |  |
| trg_valoraciones_before_update |  |  |  |  | X |  |  | X |  |  |  |  |  |  | X |  |  |  |  | X |  |  |  |  |  |  |  |
| trg_incidencias_before_insert |  |  |  |  |  |  | X |  |  |  |  |  | X |  |  |  |  |  |  |  |  | X |  |  |  |  |  |
| trg_incidencias_before_update |  |  |  |  |  |  | X |  |  |  |  |  | X |  |  |  |  |  |  |  |  | X |  |  |  |  |  |
| trg_habitaciones_before_update |  |  |  | X | X |  |  |  |  |  | X |  |  |  |  |  |  |  | X |  |  |  |  |  |  |  |  |
| fk_clientes_usuarios | X | X |  |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| fk_reservas_clientes |  | X |  |  | X |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| fk_reservas_habitaciones |  |  |  | X | X |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| fk_servicioscontratados_reservas |  |  |  |  | X |  |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| fk_servicioscontratados_servicios |  |  |  |  |  | X |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| fk_incidencias_habitaciones |  |  |  | X |  |  | X |  |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |
| fk_incidencias_empleados |  |  | X |  |  |  | X |  |  |  |  |  | X |  |  |  |  |  |  |  |  | X |  |  |  |  |  |
| fk_valoraciones_reservas |  |  |  |  | X |  |  | X |  |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |
| uq_empleados_nss |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X |  |  |
| uq_habitaciones_numero |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X |  |
| ck_reservas_fechas |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |
| ck_reservas_horas |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |
| ck_reservas_huespedes |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |
| ck_incidencias_empleado |  |  |  |  |  |  | X |  |  |  |  |  | X |  |  |  |  |  |  |  |  | X |  |  |  |  |  |
| ck_incidencias_prioridad |  |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  | X |  |  |  |  |
| uq_valoraciones_reserva |  |  |  |  |  |  |  | X |  |  |  |  |  |  | X |  |  |  |  | X |  |  |  |  |  |  |  |
| ck_valoraciones_puntuacion |  |  |  |  |  |  |  | X |  |  |  |  |  |  |  |  |  |  |  |  | X |  |  |  |  |  |  |
| precio_total_reserva (función) |  |  |  | X | X | X |  |  |  |  | X | X |  |  |  |  |  |  |  |  |  |  |  | X |  |  |  |

Se consideran todo tipo de constraints declarativas (aquellas definidas durante el CREATE TABLE).
-- fin entregable 3 --

## Referencias
