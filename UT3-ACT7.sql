drop database if exists PersonalDpto;
create database if not exists PersonalDpto;
use PersonalDpto;

-- 2
create table dpto(
	codigo int primary key,
    nombre varchar(20) not null,
    area varchar (30) not null,
    municipio varchar (20) not null,
    director int
);

create table personal(
	codigo int primary key,
    nombre varchar(20) unique,
    fecha_nacimiento date not null,
    salario decimal(10, 2),
    comision decimal(10, 2),
    departamento int,
    
    foreign key (departamento) references dpto (codigo)
		on update cascade on delete cascade
);


-- 3
insert into dpto(codigo, nombre, area, municipio) values (3,'TL', 'Transporte','Navarra'), 
	(7, 'IT', 'Informática', 'Madrid');

insert into personal(codigo, nombre, salario, fecha_nacimiento) values (3,'Pablo Motos', 5, '1900-01-02'), 
	(7, 'Robin Pérez', 99999999.99, '2024-09-29');
    
-- select * from personal;
    
delete from personal
	where codigo in (3, 7);
    
delete from personal
	where codigo in (3, 7);
    
-- 4
alter table dpto
	add constraint fk_dpto_dire
    foreign key (director) references personal (codigo)
		on update cascade on delete cascade;
        
-- 5
alter table personal
	add column fecha_contratacion date;
    
-- 6
alter table personal
	drop column fecha_contratacion;
    
-- 7
alter table dpto
	add constraint unq_dpto_nombre unique (nombre);
    
    
select * from personal;