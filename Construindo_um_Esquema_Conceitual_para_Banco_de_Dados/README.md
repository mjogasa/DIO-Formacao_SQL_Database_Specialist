# DESAFIO Projeto Oficina Mecânica

## Objetivos do Projeto - modelar um diagrama EER

Sistema de controle e gerenciamento de execução de ordens de serviço em um oficina mecânica.
- Clientes levam veículos à oficina mecânica para serem consertados ou para passarem por revisões periódicas
- Cada veículo é designado a uma equipe de mecânicos que identifica os serviços a serem executados e preenche uma Ordem de Serviço (OS) com a data de entrega
- A partir da OS, calcula-se o valor de cada serviço, consultando-se uma tabela de referência de mão-de-obra
- O valor de cada peça também irá compor a OS
- O cliente autoriza a execução dos serviços
- A mesma equipe avalia e executa os serviços
- Os mecânicos possuem código, nome, endereço e especialidade
- Cada OS possui: n°, data de emissão, um valor, status e uma data para conclusão dos trabalhos
- Uma OS pode ser composta por vários serviços e um mesmo serviço pode estar contido em mais de uma OS.
- Uma OS pode ter vários tipos de peça e uma peça pode estar presente em mais de uma OS


## Desenvolvimento

- Tabela de Clientes e Veículos

  Um cliente pode levar vários veículos para oficina - relação 1:N.

  ![alt text](Imagem/image-2.png)

- Tabela de Equipe de mecânicos e Identificação de Serviços

  A Equipe agrupa os mecânicos - relação 1:N.
  A Ordem de serviço possui uma Chave Estrangeira (Equipe_idEquipe), garantindo que a mesma equipe avalia e executa os serviços.

  ![alt text](Imagem/image-1.png)

- Composição da Ordem de Serviço (OS)

  As tabelas criadas automaticamente Item_Peça e Item_Serviço permitem a relação N:M, ou seja, uma OS com vários itens e um item com várias OS.


  A tabela Ordem_serviço contém os campos Valor_peça e Valor_serviço para o cálculo total.

  ![alt text](Imagem/image-4.png)

- Aprovação do Cliente

  A aprovação do cliente foi definida com um atributo dentro da tabela Ordem_serviço.

  ![alt text](Imagem/image-5.png)


## Diagrama ERR

  ![alt text](Imagem/image-6.png)