drop database if exists galeriaArte;
create database if not exists galeriaArte;
use galeriaArte;

create table if not exists artistas(
	codigo_artista int,
    nombre varchar(30) not null,
    lugar_nacimiento varchar(30) not null,
    fecha_nacimiento date not null,
    estilo varchar(30),
    
    constraint pk_artistas primary key (codigo_artista)
);

create table if not exists clientes(
	codigo_cliente int,
    nombre varchar(30) not null,
    saldo decimal (8, 2) not null,
    direccion varchar(30),
    
    constraint pk_clientes primary key (codigo_cliente)
);

create table if not exists corriente_artistica(
	id_corriente int,
    nom_corriente varchar(30) not null,
    siglo int,
    
    constraint pk_corriente primary key (id_corriente)
);

create table if not exists obras_de_arte(
	id_artista int,
    num_obra_de_artista int,
    
    titulo_obra varchar (30) not null,
    año int not null,
    precio int not null,
    estilo varchar (30),
    tipo varchar (30),
        
    constraint pk_obras primary key (id_artista, num_obra_de_artista),
    foreign key (id_artista) references artistas (codigo_artista)
		on update cascade on delete no action
);

create table if not exists artista_cliente(
	codigo_artista int,
    codigo_cliente int,
    
    constraint pk_art_cli primary key (codigo_artista, codigo_cliente),
    foreign key (codigo_artista) references artistas (codigo_artista)
		on update cascade on delete no action,
	foreign key (codigo_cliente) references clientes (codigo_cliente)
		on update cascade on delete no action
);

create table if not exists pertenece(
	id_artista int,
    num_obra_de_artista int,
    id_corriente int,
    
    constraint pk_pertenece primary key (id_artista, num_obra_de_artista, id_corriente),
    foreign key (id_artista, num_obra_de_artista) references obras_de_arte (id_artista, num_obra_de_artista)
		on update cascade on delete no action,
	foreign key (id_corriente) references corriente_artistica (id_corriente)
		on update cascade on delete no action
);

create table if not exists cliente_corriente(
	cod_cliente int,
    id_corriente int,
    
    constraint pk_cliente_corriente primary key (cod_cliente, id_corriente),
    foreign key (cod_cliente) references clientes (codigo_cliente)
		on update cascade on delete no action,
	foreign key (id_corriente) references corriente_artistica (id_corriente)
		on update cascade on delete no action
);
