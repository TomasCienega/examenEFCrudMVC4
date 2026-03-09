-- DESKTOP-JJ9DM3F\SQLEXPRESS
create database examenEFCrudMVC4
use examenEFCrudMVC4

create table Departamento 
(
	idDepartamento int identity(1,1) not null,
	nombreDepartamento varchar(50) not null,
	constraint PK_Departamento primary key (idDepartamento)
)

insert into Departamento(nombreDepartamento)values('IT'),('Marketing'),('RH'),('Redes'),('Compras'),('Ventas')
select * from Departamento

create table Empleado
(
	idEmpleado int identity(1,1) not null,
	nombreEmpleado varchar(100) not null,
	idDepartamento int not null,
	activo bit default 1,
	constraint PK_Empleado primary key (idEmpleado),
	constraint FK_EmpleadoDepartamento foreign key (idDepartamento)
										references Departamento(idDepartamento)
)

insert into Empleado(nombreEmpleado,idDepartamento)values('Adrian',1),('Carlos',1),('Lilia',3),('Mena',4)
select * from Empleado

create procedure sp_ListarEmplPorIdDep
(
	@idDepartamento int
)
as
begin
	select e.idEmpleado,e.nombreEmpleado,e.activo,d.idDepartamento,d.nombreDepartamento
	from Empleado e
	inner join Departamento d
	on e.idDepartamento = d.idDepartamento
	where d.idDepartamento = @idDepartamento
	order by e.activo Desc
end

create procedure sp_EstadoEmpleado
(
	@idEmpleado int
)
as
begin 
	update Empleado
	set activo = case when activo = 1 then 0 else 1 end
	where idEmpleado = @idEmpleado
end