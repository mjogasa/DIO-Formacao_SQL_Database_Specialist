# DESAFIO Projeto Ecommerce

## Parte 1 - Criando índices em Banco de Dados
Objetivo: Criar índices para o cenário company com base nas perguntas abaixo:
- Qual departamento com maior número de pessoas?
- Quais departamentos por cidade?
- Relação de empregados por departamentos

### Base de dados

A base de dados foi desenvolvida em aula, e está no arquivo sql.

### Desenvolvimento
Qual departamento com maior número de pessoas?
- Criação de índice:

  create index idx_employee_dno on employee(Dno);

  Índice criado para ajudar em:
  - agrupar funcionários por departamento
  - contar quantos funcionários existem em cada departamento
  - comparar os totais para achar o maior
  - foi criada com Btree por ser padrão do MySQL e porque Hash não funciona bem para Group By
   ![alt text](Imagem/image.png)

- consulta SQL

    ![alt text](Imagem/image-1.png)

    ![alt text](Imagem/image-2.png)

  Quais são os departamentos por cidade?
  - Criação de índice:

  O índice ideal já é uma Primary Key, PK(Dnumber, Dlocation), portando não é necessário criar outro.

  Este índice é usado em Join e Dlocation já vem junto no mesmo índice.

    ![alt text](Imagem/image-11.png)
  
  - consulta SQL

    ![alt text](Imagem/image-12.png)

    ![alt text](Imagem/image-13.png)
  
  Relação de empregados por departamento
- Criação de índice:

  create index idx_employee_dno on employee(Dno);

  Índice criado para ajudar em:
  - agrupar mais rapidamente
  - localizar funcionários por departamento
  - reduzir full table scam em tabelas grandes
  - foi criada com Btree por ser padrão do MySQL e porque funciona melhor com Btree

    ![alt text](Imagem/image-14.png)
    
    ![alt text](Imagem/image-15.png)

    ![alt text](Imagem/image-16.png)



## Parte 2 - Utilização de procedures para manipulação de dados em Banco de Dados
Objetivo: Criar procedure que possua as instruções de inserção , remoção e atualização de dados:
- Devem estar dentro de estruturas condicionais (como case ou if)
- Deve possuir uma variável de controle que irá determinar a ação a ser executada 

  A procedure foi criada baseada na consulta criada em aula e utilizando a estrutura if.
  ![alt text](Imagem/image-3.png)

  - opção 'Insert':

    ![alt text](Imagem/image-4.png)
    ![alt text](image-5.png)

  - opção 'Update':

    ![alt text](Imagem/image-10.png)
    ![alt text](Imagem/image-9.png)

  - opção 'Delete':

    ![alt text](Imagem/image-8.png)
    ![alt text](Imagem/image-7.png)

## SQL
Os arquivos SQL estão na pasta SQL


