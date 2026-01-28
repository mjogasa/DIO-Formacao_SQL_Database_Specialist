use Desafio_ecommerce_1;

SHOW FULL TABLES
WHERE Table_type = 'VIEW';

-- Quais são os pedidos de cada cliente, com valor total, data do pedido e status atual de envio?
create or replace view cliente_pedido_status as
select  
	coalesce(
			concat(c_pf.fname,' ',c_pf.minit,' ',c_pf.lname),
			c_pj.nome
		) as 'Nome do Cliente',
        p.id_pedido,
	p.valor_pedido, p.data_pedido, s.status_envio
from pedido p 
join cliente c on c.id_cliente = p.id_cliente
left join clientepf c_pf on c_pf.id_cliente = c.id_cliente
left join clientepj c_pj on c_pj.id_cliente = c.id_cliente
join pedido_historico ph on ph.id_pedido=p.id_pedido
join status_envio s on s.id_status = ph.id_status
where ph.data_status = (
	select max(ph2.data_status)
    from pedido_historico ph2
    where ph2.id_pedido = p.id_pedido)
order by p.id_cliente
;

select * from cliente_pedido_status;

-- Quais produtos já foram vendidos, com a quantidade total vendida e o faturamento gerado por produto?
create or replace view produto_quantidade_faturamento as
select pr.descricao,
	sum(i.quantidade) as total_vendido,
    sum(i.quantidade*i.valor_produto) as faturamento_total,
    sp.status_pagamento
from item_pedido i 
join produto pr on pr.id_produto=i.id_produto
join pagamento pg on pg.id_pedido = i.id_pedido
join status_pagamento sp on sp.id_status_pagamento = pg.id_status_pagamento
group by pr.id_produto, pr.descricao, sp.status_pagamento
;

select * from produto_quantidade_faturamento;

-- Quais clientes (PF e PJ) já realizaram pagamentos e qual é o status atual do pagamento de cada pedido?
create or replace view cliente_pedido_pagamento as
select c.id_cliente, c.tipo_cliente, p.id_pedido, sp.status_pagamento, pg.data_pagamento
from cliente c
join pedido p on p.id_cliente = c.id_cliente
join pagamento pg on pg.id_pedido = p.id_pedido
join status_pagamento sp on sp.id_status_pagamento = pg.id_status_pagamento
where pg.data_pagamento = (
	select max(pg2.data_pagamento)
    from pagamento pg2
    where pg2.id_pagamento = p.id_pedido)
;

select * from cliente_pedido_pagamento;

-- Criar trigges 
-- Criar tabela para guardar os pedidos excluídos
create table pedido_excluido (
	id_pedido int,
    id_cliente int,
    data_pedido datetime,
    valor_pedido decimal(10,2),
    data_exclusão datetime default current_timestamp
);

-- Criar trigger before delete um pedido
delimiter \\
create trigger trg_before_delete_pedido
before delete on pedido
for each row
begin
	-- Guarda histórico
    insert into pedido_excluido (
		id_pedido, id_cliente, data_pedido, valor_pedido, data_exclusao)
	values (
		old.id_pedido, old.id_cliente, old.data_pedido, old.valor_pedido,
        now()
	);
    -- Remove dependências
    delete from item_pedido where id_pedido = old.id_pedido;
    delete from pedido_historico where id_pedido = old.id_pedido;
    delete from pagamento where id_pedido = old.id_pedido;
end \\
delimiter ;

show triggers;
select * from pedido_excluido;

-- Trigger before insert um pedido
-- verifica o valor do pedido, cria o rastreio automaticamente associa o rastreio ao pedido
delimiter \\
create trigger trg_before_insert_pedido
before insert on pedido
for each row
begin
	-- validação do valor do pedido
    if new.valor_pedido <= 0 then
		signal sqlstate '45000'
        set message_text = 'Valor do pedido deve ser maior que zero';
	end if;
    -- cria rastreio automaticamente
    insert into rastreio (codigo_rastreio, data_atualizacao)
    values(
		concat('BR', lpad(floor(rand() * 100000000), 9, '0')),
        curdate()
	);
    -- Associa o ratreio criado ao pedido
    set new.id_rastreio = last_insert_id();
end \\
delimiter ;


-- Trigger after update recalcular automaticamente o valor total do pedido quando um item é alterado
delimiter \\
create trigger trg_after_update_item_pedido
after update on item_pedido
for each row
begin
	declare v_valor_total decimal(10,2);
    -- recalcula o total do pedido
    select sum(quantidade * valor_produto)
    into v_valor_total
    from item_pedido
    where id_pedido = new.id_pedido;
    -- atualiza o pedido
    update pedido
    set valor_pedido = ifnull(v_valor_total, 0)
    where id_pedido = new.id_pedido;
end \\
delimiter ;

select * from pedido;
    