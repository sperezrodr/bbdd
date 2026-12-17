drop database if exists ejercicios;
create database if not exists ejercicios;
use ejercicios;

-- 10.1.1
create table if not exists balnearios(
	codigo_balneario int,
    nombre varchar(30) not null,
    
    primary key (codigo_balneario)
);

create table if not exists tratamientos(
	codigo_tratamiento int,
    nombre varchar(30),
    coste int,
    codigo_balneario int,
    
    primary key(codigo_tratamiento),
    constraint fk_tratamientos foreign key(codigo_balneario) references balnearios(codigo_balneario)
		on update cascade on delete no action
);

-- 10.1.2
create table if not exists editoriales(
	id int,
    nombre varchar(30),
    direccion varchar(50),
    director varchar(50),
    
    primary key (id)
);

-- create table if not exists revistas(
	
-- );

-- 10.2.2
create table if not exists habitaciones(
	codigo int,
    capacidad int not null,
    precio int not null,
    
    primary key (codigo)
);

create table if not exists empleados(
	dni int,
    nombre varchar(30) not null,
    
    primary key (dni)
);

create table if not exists clientes(
	dni int,
    nombre varchar(30) not null,
    
    primary key (dni)
);

create table if not exists reservas(
	codigo int,
    entrada date not null,
    salida date not null,
    dni_cliente int not null,
    dni_empleado int not null,
       
    primary key (codigo),
    foreign key (dni_cliente) references clientes (dni)
		ON UPDATE CASCADE ON DELETE NO ACTION,
    foreign key (dni_empleado) references empleados (dni)
		ON UPDATE CASCADE ON DELETE NO ACTION    
);

create table if not exists reserva_habitacion(
	codigo_reserva int,
	codigo_habitacion int,
    personas int not null,
       
    primary key (codigo_reserva, codigo_habitacion),
    foreign key (codigo_reserva) references reservas (codigo)
		ON UPDATE CASCADE ON DELETE NO ACTION,
    foreign key (codigo_habitacion) references habitaciones (codigo)
		ON UPDATE CASCADE ON DELETE NO ACTION    
);


-- 10.3.1
-- create table if not exists alumnos(
-- 	id_alumno int,
-- 	dni int not null,
--    nombre varchar(30) not null,
       
--    primary key (id_alumno),
    
--    foreign key (codigo_reserva) references reservas (codigo)
-- 		ON UPDATE CASCADE ON DELETE NO ACTION,
--    foreign key (codigo_habitacion) references habitaciones (codigo)
-- 		ON UPDATE CASCADE ON DELETE NO ACTION    
--  );

-- create table if not exists expedientes(
-- 	num_expediente int,
--    id_alumno int,
-- 	pdf varchar(30) not null,
       
--    primary key (num_expediente),
    
--    foreign key (codigo_reserva) references reservas (codigo)
-- 		ON UPDATE CASCADE ON DELETE NO ACTION,
--    foreign key (codigo_habitacion) references habitaciones (codigo)
-- 		ON UPDATE CASCADE ON DELETE NO ACTION    
-- );

-- 10.3.3
create table if not exists hospitales(
	codigo int,
	nombre varchar(30) not null,
    direccion varchar(30) not null,
       
    primary key (codigo)
);

create table if not exists salas(
	cod_hospital int,
	numero int,
    capacidad int not null,
       
    primary key (cod_hospital, numero),
    foreign key (cod_hospital) references hospitales (codigo)
		ON UPDATE CASCADE ON DELETE NO ACTION    
);

create table if not exists pacientes(
	codigo int,
	dni int not null,
    nombre varchar(50) not null,
    apellidos varchar(50) not null,
       
    primary key (codigo),
    unique (dni)
);

create table if not exists salas_pacientes(
	codigo int,
	fecha_ini date not null,
	fecha_fin date not null,
    
    cod_hospital int not null,
    num_sala int not null,
    cod_paciente int not null,
       
    primary key (codigo),
    foreign key (cod_hospital, num_sala) references salas (cod_hospital, numero)
		ON UPDATE CASCADE ON DELETE NO ACTION,
    foreign key (cod_paciente) references pacientes (codigo)
		ON UPDATE CASCADE ON DELETE NO ACTION
);

-- 10.2.5
create table if not exists usuarios(
	nick varchar(50),
	contraseña varchar(50) not null
);

create table if not exists juegos(
	codigo int primary key,
    nombre varchar(50),
	dificultad varchar(50) not null
);

create table if not exists herramientas(
	codigo int primary key,
    nombre varchar(50) not null,
	color varchar(50) not null,
    tamaño int not null
);

create table if not exists obstaculos(
	codigo int primary key,
    nombre varchar(50) not null,
    codigo_herramienta int,
	
    foreign key (codigo_herramienta) references herramientas (codigo)
		ON UPDATE CASCADE ON DELETE NO ACTION
);