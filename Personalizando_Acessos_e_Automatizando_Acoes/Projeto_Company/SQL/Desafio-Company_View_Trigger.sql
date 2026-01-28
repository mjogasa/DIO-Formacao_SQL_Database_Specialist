use company;

SHOW FULL TABLES
WHERE Table_type = 'VIEW';

-- Número de empregados por departamento e localidade

CREATE INDEX idx_employee_dno ON employee(Dno);
CREATE INDEX idx_dept_locations_dnumber ON dept_locations(Dnumber);

create or replace view employee_dept_local as
select 
	d.Dname as Department,
    dl.Dlocation as localidade,
    count(e.Ssn) as total_empregados
from employee e
join department d on e.Dno=d.Dnumber
join dept_locations dl on dl.Dnumber=d.Dnumber
group by d.Dname, Dlocation
order by total_empregados desc;

select * from employee_dept_local;

-- Lista de departamentos e seus gerentes

create or replace view dept_manager as
select d.Dname as Department,
	concat(e.fname,' ',COALESCE(e.Minit, ''),' ',lname) as Gerente
from Department d
left join employee e on e.Ssn=d.Mgr_ssn
;

select * from dept_manager;

-- Projetos com maior número de empregados (ex ordenação desc)

CREATE INDEX idx_works_on_pno ON works_on(Pno);
CREATE INDEX idx_works_on_essn ON works_on(Essn);

create or replace view project_employee as
select p.Pname as Projeto,
	count(distinct w.Essn) as total_empregados
from project p
left join works_on w on w.Pno=p.Pnumber
group by p.Pname
order by total_empregados desc;

select * from project_employee;

-- Lista de projetos, departamentos e gerentes

create or replace view project_dept_manager as
select P.Pname as Projeto,
	d.Dname as Departamento,
    concat(e.fname, ' ', coalesce(e.minit,' '),' ',e.lname) as gerente
from project p 
left join department d on p.Dnum=d.Dnumber
left join employee e on d.Mgr_ssn=e.Ssn
;

select * from project_dept_manager;

-- Quais empregados possuem dependentes e se são gerentes

create or replace view employee_dependent_manager as
select concat(e.fname, ' ', coalesce(e.minit,' '),' ',e.lname) as Nome_empregado,
	count(d.Essn) as numero_de_dependentes,
    if (dp.Mgr_Ssn is not null, 'Sim', 'Não') as Gerente
from employee e 		
left join dependent d on d.Essn=e.Ssn
left join department dp on  dp.Mgr_ssn=e.Ssn
group by e.Ssn, nome_empregado
having count(d.Essn) > 0
order by nome_empregado asc;

select * from employee_dependent_manager;

-- Criar user gerente
create user 'gerente', 'employee';

-- Conceder acesso apenas às views (uma por uma)
grant select on company.employee_dept_local to 'gerente';
grant select on company.dept_manager to 'gerente';
grant select on company.project_employee to 'gerente';
grant select on company.project_dept_manager to 'gerente';
grant select on company.employee_dependent_manager to 'gerente';

-- Conceder acesso apenas às views (uma por uma)
grant select on company.employee_dept_local to 'employee';
grant select on company.employee_dependent_manager to 'employee';

select current_user();
SELECT user, host FROM mysql.user;
SHOW GRANTS FOR 'employee'@'%';
SHOW GRANTS FOR 'gerente'@'%';

-- Trigger para remoção de employee

-- Criação de tabela de employees demitidos
create table employee_demitido (
	Fname varchar(15),
    Minit char(1),
    Lname varchar(35),
    Ssn char(9) primary key,
    Bdate date,
    Address varchar(30),
    Sex char(1),
    Salary decimal(10,2),
    Super_ssn char(9),
    Dno int,
    data_demissao datetime not null
);

-- Criar trigger before delete
delimiter \\
create trigger trg_before_delete_employee
before delete on employee
for each row
begin
    insert into employee_demitido (
        Fname, Minit, Lname, Ssn, Bdate, Address, Sex, Salary, Super_ssn, Dno,
        data_demissao
    )
    values (
        old.Fname, old.Minit, old.Lname, old.Ssn, old.Bdate, old.Address, old.Sex, old.Salary, old.Super_ssn, old.Dno,
        now()
    );
end \\
delimiter ;

-- Ajustar tabelas de employee, department, works_on e dependent pois employee está refenciado nestas tabelas
alter table employee
add constraint fk_employee_supervisor foreign key (Super_ssn) references employee(Ssn)
on delete set null;

alter table department
drop foreign key department_ibfk_1;

alter table department
add constraint fk_department_manager foreign key (Mgr_ssn) references employee(Ssn)
on delete set null;

alter table works_on
drop foreign key fk_employee_works_on;

alter table works_on
add constraint fk_employee_works_on foreign key (Essn) references employee(Ssn)
on delete cascade;

alter table dependent
drop foreign key fk_dependent;

alter table dependent
add constraint fk_dependent foreign key (Essn) references employee(Ssn)
on delete cascade;


delete from employee where Ssn = '223456789';

select * from employee;

-- Trigger before insert
delimiter \\
create trigger trg_before_insert_employee
before insert on employee
for each row
begin
    -- salário válido
    if new.Salary is null or new.Salary <= 0 then
        signal sqlstate '45000'
        set message_text = 'Salário inválido';
    end if;
    -- supervisor por gerente
   case new.Dno
			when 1 then set new.super_ssn = '123456789';
            when 2 then set new.super_ssn = '321654987';
            when 3 then set new.super_ssn = '147258369';
            when 4 then set new.super_ssn = null;
            when 5 then set new.super_ssn = null;
            else
				signal sqlstate '45000'
                set message_text = 'Departamento inválido';
		end case;
end \\
delimiter ;

insert into employee (
	Fname, Lname, Ssn, Sex, Salary, Dno)
    values ('Marcos', 'Costa', '111222333', 'M', -2000, 2);

select * from employee;

-- Trigger para atualizar o salário em 20% apenas do departamento 3
delimiter \\
create trigger trg_before_update_salary_20pct
before update on employee
for each row
begin
    -- só para o departamento 3
    if NEW.Dno = 3 then
        set NEW.Salary = OLD.Salary * 1.20;
    end if;
end \\
delimiter ;

update employee
set Salary = Salary + 0.01
where Dno = 3;

select Fname, Salary
from employee
where Dno = 3;


