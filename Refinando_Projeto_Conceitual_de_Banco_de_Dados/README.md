# DESAFIO Projeto Ecommerce

Objetivos do Projeto - a partir do modelo desenvolvido em aula refinar o modelo acrescentando os seguintes pontos:
- Cliente PJ e PF - uma conta pode ser PJ ou PF, mas não pode tera as duas informações;
- Pagamento - pode ter cadastrado mais de uma forma de pagamento;
- Entrega possui status e código de rastreio

## Base de dados

A base de dados foi desenvolvida em aula.


## Desenvolvimento

- Criei as tabelas PF e PJ como filhas da tabela cliente, utilizando o id_cliente da tabela mãe -> Integridade Total.

  Defini o id_cliente como PK nas tabelas PF e PJ, isso faz com que não seja possível cadastrar duas pessoas físicas para o mesmo cliente -> Relação Exclusiva.
  
  Nas tabelas PF e PJ o id_cliente dever ser preenchido manualmente, apenas na tabela cliente o id_cliente é auto incremente.
  
  ![alt text](Imagem/image.png)
  
- Criei a tabela Método de Pagamento e conectei na tabela Pedidos.

    Foi criada automaticamente a tabela Metodo_pagamento_has_Pedido que renomeei como pagamento_pedido.

    Assim um pedido pode ser pago com vários métodos de pagamento. O atributo Valor registra quanto foi pago pelo método utilizado.

  ![alt text](Imagem/image-1.png)
 
- Criei a tabela Status com as opções de status e a data de atualização. Cada pedido pode ter apenas um status, e um status (ex: "Pendente") pode estar associado a muitos pedidos diferentes ao mesmo tempo (relacionamento 1:N).

  Neste caso estou apenas considerando o status atual do pedido, sem o histórico.

  Criei a tabela Rastreio com atributos de código de rastreio e data de atualização.

  Considerei que um pedido gera apenas um código de rastreio (relacionamento 1:1).

  ![alt text](Imagem/image-2.png)

## Diagrama ERR

  ![alt text](Imagem/image-3.png)