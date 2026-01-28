# DESAFIO Projeto Company
## Parte 1 - Personalizando acessos com views
Objetivo: Criar visões para os seguintes cenários:
- Número de empregados por departamento e localidade
- Lista de departamentos e seus gerentes
- Projeto com maior número de empregados
- Lista de projetos, departamentos e gerentes
- Quais empregados possuem despendentes e se são gerentes

E criar usuários gerente e employee com definições de acessos específicicos.

### Base de dados
A base de dados foi desenvolvida em aula, e está no arquivo sql.

### Desenvolvimento
- Número de empregados por departamento e localidade?

  ![alt text](imagem/view_employee_dept_local.png)

  ![alt text](imagem/select_employee_dept_local.png)

- Lista de departamentos e seus gerentes

  ![alt text](imagem/view_dept_manager.png)

  ![alt text](imagem/select_dept_manager.png)

- Projeto com maior número de empregados

    ![alt text](imagem/view_project_employee.png)

    ![alt text](imagem/select_project_employee.png)

- Lista de projetos, departamentos e gerentes

    ![alt text](imagem/view_project_dept_manager.png)

    ![alt text](imagem/select_project_dept_manager.png)
  
- Quais empregados possuem despendentes e se são gerentes

    ![alt text](imagem/view_employee_dependent_manager.png)

    ![alt text](imagem/select_employee_dependent_manager.png)


Criação de usuários gerente e employee, com suas devidas permissões:

   ![alt text](imagem/User_grant.png)
   
   ![alt text](imagem/manager_grant.png)
   ![alt text](imagem/employee_grant.png)

   ![alt text](imagem/manager_grant1.png)
   ![alt text](imagem/employee_grant1.png)

## Parte 2 - Criando triggers
Objetivo: Criar triggers para as condições abaixo:
- Remoção de employee
- Atualização de dados de employee

### Desenvolvimento
- Remoção de employee
  - Criação de tabela de employees demitidos

    ![alt text](imagem/Tabela_employee_demitido.png)

  - Ajuste das tabelas existentes com on delete cascade / on delete set null

    ![alt text](imagem/Ajuste_tabelas.png)

  - Criação da trigger

    ![alt text](imagem/Trigger_delete.png)

  - Execução

    ![alt text](imagem/employee_before_delete.png)

    delete from employee where Ssn = '223456789';

    ![alt text](imagem/employee_after_delete.png)

- Inserção de employee

   ![alt text](imagem/Trigger_insert.png)

    insert into employee (
	Fname, Lname, Ssn, Sex, Salary, Dno)
    values ('Marcos', 'Costa', '111222333', 'M', -2000, 2);
  
    ![alt text](imagem/Trigger_insert_1.png)

- Atualização de salário em 20% do departamento 3

    ![alt text](imagem/Trigger_salario_dept3.png)

  antes da alteração

    ![alt text](imagem/salario_antes_trigger.png)

    update employee set Salary = Salary + 0.01 where Dno = 3;


  após alteração

    ![alt text](imagem/salario_apos_trigger.png)


## SQL
Os arquivos SQL estão na pasta SQL


