create schema if not exists company;
use company;

create table employee(
	Fname varchar(15) not null,
    Minit char,
    Lname varchar(35) not null,
    Ssn char(9) not null,
    Bdate date,
    Address varchar(30),
    Sex char,
    Salary decimal(10,2),
    Super_ssn char(9),
    Dno int not null,
    constraint pk_employee primary key (Ssn)
);

create table department(
	Dname varchar(15) not null,
    Dnumber int not null unique,
    Mgr_ssn char(9),
    Mgr_start_date date,
    constraint pk_dept primary key (Dnumber),
    foreign key (Mgr_ssn) references employee(Ssn)
);

create table dept_locations(
	Dnumber int not null,
    Dlocation varchar(15) not null,
    constraint pk_dept_locations primary key (Dnumber,Dlocation),
    constraint fk_dept_locations foreign key (Dnumber) references department(Dnumber)
);

create table project(
	Pname varchar(15) not null unique,
    Pnumber int not null,
    Plocation varchar(15),
    Dnum int not null,
    primary key (Pnumber),
    constraint fk_project foreign key (Dnum) references department(Dnumber)
);

create table works_on(
	Essn char(9) not null,
    Pno int not null,
    Hours decimal(3,1) not null,
    primary key (Essn,Pno),
    constraint fk_employee_works_on foreign key (Essn) references employee(Ssn),
    constraint fk_project_works_on foreign key (Pno) references project(Pnumber)
);

create table dependent(
	Essn char(9) not null,
    Dependent_name varchar(15) not null,
    Sex char, -- F ou M
    Bdate date,
    Relationship varchar(8),
    primary key (Essn,Dependent_name),
    constraint fk_dependent foreign key (Essn) references employee(Ssn)
);

insert into employee 
(Fname, Minit, Lname, Ssn, Bdate, Address, Sex, Salary, Super_ssn, Dno)
values
	('Carlos', 'A', 'Silva', '123456789', '1985-03-15', 'Rua A, 100', 'M', 7500.00, NULL, 1),
	('Mariana', 'L', 'Souza', '987654321', '1990-07-22', 'Rua B, 200', 'F', 5200.00, '123456789', 1),
	('João', 'P', 'Oliveira', '456789123', '1988-11-02', 'Av. Central, 300', 'M', 4800.00, '123456789', 1),
	('Ana', 'R', 'Costa', '321654987', '1992-01-10', 'Rua C, 400', 'F', 6800.00, NULL, 2),
	('Pedro', 'M', 'Almeida', '654987321', '1987-09-18', 'Rua D, 500', 'M', 4500.00, '321654987', 2),
	('Lucas', 'F', 'Pereira', '789123456', '1995-05-27', 'Av. Norte, 600', 'M', 4300.00, '321654987', 2),
	('Fernanda', 'S', 'Ramos', '147258369', '1983-12-05', 'Rua E, 700', 'F', 8200.00, NULL, 3),
	('Rafael', 'T', 'Lima', '258369147', '1991-08-14', 'Rua F, 800', 'M', 5100.00, '147258369', 3),
	('Beatriz', 'C', 'Gomes', '369147258', '1994-04-30', 'Av. Sul, 900', 'F', 4900.00, '147258369', 3);

insert into employee 
(Fname, Minit, Lname, Ssn, Bdate, Address, Sex, Salary, Super_ssn, Dno)
values
	('Joaquim', 'M', 'Silva', '223456789', '1983-02-05', 'Rua N, 2100', 'M', 6300.00, NULL, 1);

insert into dependent
(Essn, Dependent_name, Sex, Bdate, Relationship)
values
-- Carlos (3 filhos)
	(123456789, 'Lucas Silva', 'M', '2010-05-12', 'Filho'),
	(123456789, 'Ana Silva', 'F', '2012-08-03', 'Filha'),
	(123456789, 'Pedro Silva', 'M', '2016-11-21', 'Filho'),

-- Ana (2 filhos)
	(321654987, 'Marina Costa', 'F', '2014-02-17', 'Filha'),
	(321654987, 'Bruno Costa', 'M', '2018-06-09', 'Filho'),

-- Fernanda (3 filhos)
	(147258369, 'Laura Ramos', 'F', '2009-09-30', 'Filha'),
	(147258369, 'Gabriel Ramos', 'M', '2011-12-14', 'Filho'),
	(147258369, 'Sofia Ramos', 'F', '2015-04-22', 'Filha'),

-- Mariana (2 filhos)
	(987654321, 'Rafael Souza', 'M', '2013-07-19', 'Filho'),
	(987654321, 'Julia Souza', 'F', '2017-10-05', 'Filha'),

-- Rafael (3 filhos)
	(258369147, 'Matheus Lima', 'M', '2008-03-11', 'Filho'),
	(258369147, 'Camila Lima', 'F', '2010-09-27', 'Filha'),
	(258369147, 'Eduardo Lima', 'M', '2014-01-16', 'Filho');

insert into department
(Dname, Dnumber, Mgr_ssn, Mgr_start_date)
values
	('Research', 1, '123456789', '2018-01-15'),
	('Administration', 2, '321654987', '2019-03-10'),
	('Headquarter', 3, '147258369', '2017-06-01');

insert into dept_locations values	(1,'Houston'),
									(2,'Chicago'),
                                    (3,'Washington');

insert into project values	('Product t1',1,'Houston',1),
							('Product t2',2,'Chicago',2),
                            ('Product t3',3,'Washington',3);
						
insert into works_on
(Essn, Pno, Hours)
values
-- Projeto 1
('123456789', 1, 20.0),
('987654321', 1, 15.5),
('456789123', 1, 10.0),

-- Projeto 2
('321654987', 2, 25.0),
('654987321', 2, 12.5),
('789123456', 2, 18.0),

-- Projeto 3
('147258369', 3, 30.0),
('258369147', 3, 20.0),
('369147258', 3, 16.5),

-- Funcionários em mais de um projeto
('123456789', 2, 10.0),
('321654987', 3, 12.0),
('987654321', 3, 8.5);

select * from employee;

-- Departamento com maior número de pessoas

-- Index employee(Dno) ajuda em:
-- • agrupar funcionários por departamento - Group By
-- • contar quantos funcionários existem em cada departamento
-- • comparar os totais para achar o maior
-- Foi criada como Btree por ser padrão no MySQL e porque Hash não funciona bem para Group By 
create index idx_employee_dno on employee(Dno);

show index from employee;

select d.Dname, COUNT(e.Ssn) as total
from department d
join employee e on e.Dno = d.Dnumber
group by d.Dname
having COUNT(e.Ssn) = (
    select MAX(total)
    from (
        select COUNT(*) as total
        from employee
        group by Dno
    ) t
);

-- Quais são os departamentos por cidade

-- Index ideal Primary Key (Dnumber, Dlocation):
-- Como é uma PK, não é necessário criar novamente
-- Dnumber é usada em Join e Dlocation já vem junto no mesmo índice
-- Não é necessário criar outro índice para esta consulta

show index from dept_locations;

select d.dname, dl.Dlocation
from department d
join dept_locations dl using (dnumber)
;

-- Relação de empregados por departamento

-- Index employee(Dno) ajuda em:
--  • agurpar mais rapidamente
-- • localizar funcionários por departamento
-- • reduzir full table scam em tabelas grandes
-- Foi criada como Btree por ser padrão no MySQL e porque funciona melhor com Btree 

create index idx_employee_dno ON employee(Dno);

show index from employee;

select count(e.Ssn) as num_employees, d.Dname as Department
from employee e
join department d on d.Dnumber = e.Dno
group by d.Dname;

-- Criar procedure para criar inserções, modificações e exclusões no banco de dados
delimiter \\
create procedure procedure_manage_employee(
	in option_p varchar(10),
	in Fname_p varchar(15),
    in Minit_p char(1),
    in Lname_p varchar(35),
    in Ssn_p char(9),
    in Bdate_p date,
    in Address_p varchar(30),
    in Sex_p char(1),
    in Salary_p decimal(10,2),
    in Super_ssn_p char(9),
    in Dno_p int
)
begin
	if option_p = 'Insert' then
		insert into employee (Fname, Minit, Lname, Ssn, Bdate, Address, Sex, Salary, Super_ssn, Dno)
        values (Fname_p, Minit_p, Lname_p, Ssn_p, Bdate_p, Address_p, Sex_p, Salary_p, Super_ssn_p, Dno_p);
	
    elseif option_p = 'Update' then
		update employee
        set
			Fname = ifnull (Fname_p, Fname),
            Minit = ifnull(Minit_p, Minit),
            Lname = ifnull(Lname_p, Lname),
            Bdate = ifnull(Bdate_p, Bdate),
            Address = ifnull(Address_p, Address),
            Sex = ifnull(Sex_p, Sex),
            Salary = ifnull(Salary_p, Salary),
            Super_ssn = ifnull(Super_ssn_p, Super_ssn),
            Dno= ifnull(Dno_p, Dno)
		where Ssn = Ssn_p;
	
    elseif option_p = 'Delete' then
		delete from employee
        where Ssn = Ssn_p;
	end if;
end \\
delimiter ;

-- utilizando a opção 'Insert'
call procedure_manage_employee(
    'Insert',
    'John', 'B', 'Smith', '323456789', '1985-04-10', 'Rua A, 123', 'M', 5000.00, null, 1
    );
    
call procedure_manage_employee(
    'Update',
    null, null, null, '323456789', null, 'Rua X, 51', null, null, null, null
    );
    
-- utilizando a opção 'Delete'
call procedure_manage_employee(
    'Delete',
    null, null, null, '323456789', null, null, null, null, null, null
);
    
select * from employee;