# DESAFIO Projeto - Criando Transações, Executando Backup e Recovery de Banco de Dados

## Objetivos do Projeto

O projeto foi desenvolvido sobre o banco de dados E-commerce 1 usado em outros desafios.
- Executar statements de consultas e modificações de dados persistidos no banco de dados via transações
- Criar um exemplo de transação com procedure
- Realizar o backup e recovery do banco de dados


## Desenvolvimento - Criação de transações
- Transação para criação de um pedido

  ![alt text](Imagem/tr_insert_pedido.png)
  
  Inserimos o pedido:
      
      id_cliente = 1
      valor do pedido = 350.00.

  ![alt text](Imagem/verifica_pedido_criado_0.png)

  Inserimos os itens do pedido:

      id_produto = 3
      quantidade = 2
      valor_produto = 120.00

      id_produto = 5
      quantidade = 1
      valor_produto = 110.00

  ![alt text](Imagem/verifica_item_pedido_criado.png)

  Inserimos o pagamento:

      id_metodo_pagamento = 1
      id_status_pagamento = 1
      valor = 350.00

  ![alt text](Imagem/verifica_pagamento_criado.png)

  Após verificarmos se está tudo ok, damos um commit, caso contrário executamos um rollback.

  
- Transação para atualização de um pedido

  ![alt text](Imagem/tr_Update_0.png)
  ![alt text](Imagem/tr_Update_1.png)

  Foi criado um percentual para atualizar o preço do produtos por categoria.


  Os valores são atualizados e visualizamos uma tabela com os valores atuais e novos para confirmação.

  ![alt text](Imagem/tab_valor_atual_e_valor_reajustado.png)

  Após a verificação executamos o update e visualizamos outra tabela atualizada.

  ![alt text](Imagem/tab_valor_reajustado.png)

  Estando tudo certo, executamos o commit, caso contrário executamos um rollback.

- Transação para excluir um pedido

  ![alt text](Imagem/tr_exclusao_pedido.png)

  Iremos excluir o pedido id_pedido = 10.

  Verificamos a quantidade dos produtos do item pedido para reposição do estoque.

  O pedido 10 possui 4 unidades do produto 6.

  ![alt text](Imagem/Exclusao_antes_item_pedido.png)

  O estoque é atualizado na exclusão

    Antes da exclusão, o produto 6 tem um estoque de 60 unidades

    ![alt text](Imagem/Exclusao_antes_estoque_produto.png)

    Após a exclusão, o estoque sobe para 64 unidades

    ![alt text](Imagem/Exclusao_atualiza_estoque_produto.png)

    Em seguida exclui o pedido. O item pedido é excluído com on delete cascade.

    ![alt text](Imagem/Exclusao_depois_pedido.png)

    ![alt text](Imagem/Exclusao_depois_item_pedido.png)

    Após verificarmos se está tudo ok, damos um commit, caso contrário executamos um rollback.

## Desenvolvimento - Criar um exemplo de transação com procedure

Será criada um procedure para atualização de dados do cliente, pessoa física ou jurídica.

- Transação
  
  ![alt text](Imagem/pr_atualizar_cliente_0.png)

  ![alt text](Imagem/pr_atualizar_cliente_1.png)

  Criamos a variável v_tipo_cliente para verificar se é pessoa física ou jurídica.

- Execução

  O id_cliente é obrigatório para executar esta procedure

  Qualquer inconsistência na entrado dos dados executa um rollback e envia a mensagem: Erro ao analisar cliente. Transação desfeita.

  ![alt text](Imagem/pr_erro_dados_entrada.png)

  Exemplo de alteração de endereço:
      id_cliente = 3
      endereco = Rua X, 33
  
  Antes da alteração - Rua C, 30

    ![alt text](Imagem/Procedure_antes.png)

  Após a alteração - Rua X, 33

    ![alt text](Imagem/Procedure_apos.png)

  
## Desenvolvimento - Realizar o backup e recovery do banco de dados
 
 Criando o backup e recuperndo com recovery
- Executar o prompt de comando do windows como administrador, e digitar

  cd c:\Program Files\MySQL\MySQL Server 8.0\bin\

  ![alt text](Imagem/prompt_inicio.png)

- Realizar o backup e recovery do banco de dados e-commerce

  Criando o backup do banco de dados Desafio_ecommerce_1

  ![alt text](Imagem/prompt_criacao_backup_ecommerce.png)

  - Excluindo o banco de dados:


    drop database if exists desafio_ecommerce_1;

    ![alt text](Imagem/databases_excluido.png)

  - Recuperando o database

    ![alt text](Imagem/databases_recuperado.png)


- Criando backup de procedures, eventos e triggers

   ![alt text](Imagem/prompt_backup_ret.png)
 
- Criando backup apenas da estrutura da tabela

  ![alt text](Imagem/prompt_backup_no_data.png)

- Criando backup apenas com os dados a serem persistidos nas tabelas

  ![alt text](Imagem/prompt_backup_no_info.png)

- Criando backup de duas databases

  ![alt text](Imagem/prompt_backup_dois_databases.png)

## Informações Gerais
Os arquivos sql estão na pasta SQL e as imagens utilizadas no Readme estão na pasta Imagem.