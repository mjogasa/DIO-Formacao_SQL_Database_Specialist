# DESAFIO Projeto Ecommerce
## Parte 1 - Personalizando acessos com views
Objetivo: Criar visões para os seguintes cenários:
- Quais são os pedidos de cada cliente, com valor total, data do pedido e status atual de envio?
- Quais produtos já foram vendidos, com a quantidade total vendida e o faturamento gerado por produto?
- Quais clientes (PF e PJ) já realizaram pagamentos e qual é o status atual do pagamento de cada pedido?


### Base de dados
A base de dados está no arquivo sql.

### Desenvolvimento
- Quais são os pedidos de cada cliente, com valor total, data do pedido e status atual de envio?

  ![alt text](imagem/view_cliente_pedido_status.png)

  ![alt text](imagem/select_cliente_pedido_status.png)

- Quais produtos já foram vendidos, com a quantidade total vendida e o faturamento gerado por produto?

  ![alt text](imagem/view_produto_quantidade_faturamento.png)

  ![alt text](imagem/select_produto_quantidade_faturamento.png)
 
- Quais clientes (PF e PJ) já realizaram pagamentos e qual é o status atual do pagamento de cada pedido?

  ![alt text](imagem/view_cliente_pedido_pagamento.png)

  ![alt text](imagem/select_cliente_pedido_pagamento.png)

   

## Parte 2 - Criando triggers
Objetivo: Criar triggers para as condições abaixo:
- Remoção de um pedido
- Inserção de um pedido
- Atualização de dados de cliente

### Desenvolvimento
- Remoção de um pedido
  - Criação de tabela para inserir valores excluídos
  
    ![alt text](imagem/Trigge_exclusao_tab_historico.png)
  
  - Trigger de exclusão

    ![alt text](imagem/Trigger_exclusao.png)

  - Execução

    ![alt text](imagem/trigger_antes_exclusao.png)

      delete from pedido where id_pedido = 45;

    ![alt text](imagem/trigger_apos_exclusao.png)

    
    A trigger guardou na tabela pedido excluido, o historico

      ![alt text](imagem/trigger_historico_exclusao.png)

    A trigger excluiu o id_pedido 45 da tabela item pedido, pedido historico e pagamento.

      ![alt text](imagem/trigger_apos_exclusao1.png)

      ![alt text](imagem/trigger_apos_exclusao2.png)

      ![alt text](imagem/trigger_apos_exclusao3.png)


- Inserção de um pedido

  - Trigger de inserção
  
    ![alt text](imagem/Trigger_inserir.png)

  - Execução

    ![alt text](imagem/trigger_antes_inserir.png)

    insert into pedido (id_cliente, valor_pedido) values (1, 350.00);

    ![alt text](imagem/trigger_apos_inserir.png)

    A trigger criou um código de rastreio automaticamente

    ![alt text](imagem/trigger_apos_inserir1.png)

- Atualização de atualização - recalcular automaticamente o valor total do pedido quando um item é alterado

  - Trigger de Update

    ![alt text](imagem/Trigger_update.png)

  - Execução
    Alteração do pedido 30 da quantidade de produto 1 para 3

    Item Pedido

    ![alt text](imagem/Trigger_antes_update0.png)
    
    
    Pedido

    ![alt text](imagem/Trigger_antes_update1.png)

    update item_pedido set quantidade = 3 where id_pedido = 30 and id_produto = 4;

     Item Pedido

    ![alt text](imagem/Trigger_apos_update0.png)

    Pedido

    ![alt text](imagem/Trigger_apos_update1.png)


## SQL
Os arquivos SQL estão na pasta SQL


