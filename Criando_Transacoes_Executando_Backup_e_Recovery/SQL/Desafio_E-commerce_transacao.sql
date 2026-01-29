-- criação do banco de dados para o cenário de E-commerce
-- drop database Desafio_ecommerce_1;

create database if not exists Desafio_ecommerce_1;
use Desafio_ecommerce_1;
select * from  cliente;

create table cliente (
	id_cliente int auto_increment primary key,
    tipo_cliente enum('PF','PJ'),
    endereco varchar(200),
    telefone varchar(45),
    email varchar(100) unique not null
);

create table clientePJ (
	id_cliente int primary key,
    nome  varchar(100) not null,
    CNPJ char (14),
    foreign key (id_Cliente) references cliente(id_cliente)
);

create table clientePF (
	id_cliente int primary key,
    fname varchar(10),
    minit char(3),
    lname varchar(20),
    CPF char (11),
    foreign key (id_Cliente) references cliente(id_cliente)
);

create table fornecedor (
	id_fornecedor int auto_increment primary key,
    nome varchar(100) not null,
    CNPJ char (14) not null unique,
    email varchar (100) not null unique,
    Telefone varchar (100),
    endereco varchar (100)
);

create table estoque (
	id_estoque int auto_increment primary key,
    local varchar(45)
);

create table terceiro_vendedor (
	id_terceiro int auto_increment primary key,
	nome varchar(100) not null,
    CNPJ char (14) not null unique,
    email varchar (100) not null unique,
    Telefone varchar (100),
    endereco varchar (100)
);

create table rastreio (
	id_rastreio int auto_increment primary key,
    codigo_rastreio char(13),
    data_atualizacao date
);

create table status_envio (
	id_status int auto_increment primary key,
    status_envio enum ('Objeto postado', 'Saiu para entrega', 'Tentativa de entrega não efetuada', 'Entregue')
);

create table metodo_pagamento (
	id_metodo_pagamento int auto_increment primary key,
    metodo_pagamento enum ('Pix','Cartão de Crédito','Cartão de Débito') not null
);

create table produto (
	id_produto int auto_increment primary key,
    descricao varchar (100) not null,
    categoria enum('Eletrônico','Vestimenta','Brinquedo','Alimentos','Móveis') not null,
    valor decimal (10,2) not null
);

create table pedido (
	id_pedido int auto_increment primary key,
    id_cliente int not null,
    id_rastreio int,
    data_pedido timestamp default current_timestamp,
    valor_pedido decimal (10,2) not null,
    foreign key (id_cliente) references cliente(id_cliente),
    foreign key (id_rastreio) references rastreio(id_rastreio)
);

create table pedido_historico (
	id_historico int auto_increment primary key,
    id_pedido int,
    id_status int,
    data_status datetime default current_timestamp,
    foreign key (id_pedido) references pedido(id_pedido),
    foreign key (id_status) references status_envio(id_status)
);

create table item_pedido (
    id_pedido int not null,
    id_produto int not null,
    quantidade int not null,
    valor_produto decimal (10,2) not null,
    primary key (id_pedido, id_produto),
    foreign key (id_pedido) references pedido(id_pedido),
    foreign key (id_produto) references produto(id_produto)
);

create table status_pagamento (
	id_status_pagamento int auto_increment primary key,
    status_pagamento enum('Aguardando pagamento','Autorizado','Recusado','Cancelado','Estornado')
);

create table pagamento (
	id_pagamento int auto_increment primary key,
    id_pedido int not null,
    id_metodo_pagamento int not null,
    id_status_pagamento int not null,
    valor decimal (10,2) not null,
    data_pagamento datetime default current_timestamp,
    foreign key (id_pedido) references pedido (id_pedido),
    foreign key (id_metodo_pagamento) references metodo_pagamento(id_metodo_pagamento),
    foreign key (id_status_pagamento) references status_pagamento(id_status_pagamento)
);

create table estoque_produto (
	id_estoque int not null,
    id_produto int not null,
    quantidade int not null,
    primary key (id_estoque, id_produto),
    foreign key (id_estoque) references estoque(id_estoque),
    foreign key (id_produto) references produto(id_produto)    
);

create table fornecedor_produto (
	id_fornecedor int not null,
    id_produto int not null,
    primary key (id_fornecedor, id_produto),
    foreign key (id_fornecedor) references fornecedor(id_fornecedor),
    foreign key (id_produto) references produto(id_produto)
);

create table vendedor_terceiro_produto (
	id_terceiro int not null,
    id_produto int not null,
    primary key (id_terceiro, id_produto),
    foreign key (id_terceiro) references terceiro_vendedor(id_terceiro),
    foreign key (id_produto) references produto(id_produto)
);

select * from cliente;

INSERT INTO cliente (tipo_cliente, endereco, telefone, email) VALUES
('PF','Rua A, 10','11911111111','pf1@email.com'),
('PF','Rua B, 20','11911111112','pf2@email.com'),
('PF','Rua C, 30','11911111113','pf3@email.com'),
('PF','Rua D, 40','11911111114','pf4@email.com'),
('PF','Rua E, 50','11911111115','pf5@email.com'),
('PF','Rua F, 60','11911111116','pf6@email.com'),
('PF','Rua G, 70','11911111117','pf7@email.com'),
('PF','Rua H, 80','11911111118','pf8@email.com'),
('PF','Rua I, 90','11911111119','pf9@email.com'),
('PF','Rua J, 100','11911111120','pf10@email.com'),
('PJ','Av Empresa 1','1133333331','pj1@email.com'),
('PJ','Av Empresa 2','1133333332','pj2@email.com'),
('PJ','Av Empresa 3','1133333333','pj3@email.com'),
('PJ','Av Empresa 4','1133333334','pj4@email.com'),
('PJ','Av Empresa 5','1133333335','pj5@email.com');

INSERT INTO clientePF VALUES
(1,'Joao','A','Silva','11111111111'),
(2,'Maria','B','Souza','22222222222'),
(3,'Pedro','C','Oliveira','33333333333'),
(4,'Ana','D','Costa','44444444444'),
(5,'Carlos','E','Pereira','55555555555'),
(6,'Lucas','F','Santos','66666666666'),
(7,'Julia','G','Ramos','77777777777'),
(8,'Marcos','H','Lima','88888888888'),
(9,'Paula','I','Rocha','99999999999'),
(10,'Rafael','J','Teixeira','10101010101');

INSERT INTO clientePJ VALUES
(11,'Empresa Alpha','11111111111111'),
(12,'Empresa Beta','22222222222222'),
(13,'Empresa Gama','33333333333333'),
(14,'Empresa Delta','44444444444444'),
(15,'Empresa Omega','55555555555555');

INSERT INTO produto (descricao, categoria, valor) VALUES
('Notebook','Eletrônico',3500),
('Mouse','Eletrônico',80),
('Teclado','Eletrônico',150),
('Camisa','Vestimenta',120),
('Calça','Vestimenta',200),
('Boneca','Brinquedo',90),
('Carrinho','Brinquedo',110),
('Arroz','Alimentos',35),
('Sofa','Móveis',2500),
('Mesa','Móveis',1200);

INSERT INTO estoque (local) VALUES
('SP'),('RJ'),('MG');

INSERT INTO estoque_produto VALUES
(1,1,50),(1,2,200),(1,3,150),
(2,4,100),(2,5,80),
(3,6,60),(3,7,70),
(1,8,300),(2,9,10),(3,10,15);

INSERT INTO status_envio (status_envio) VALUES
('Objeto postado'),
('Saiu para entrega'),
('Tentativa de entrega não efetuada'),
('Entregue');

INSERT INTO metodo_pagamento (metodo_pagamento) VALUES
('Pix'),('Cartão de Crédito'),('Cartão de Débito');

INSERT INTO status_pagamento (status_pagamento) VALUES
('Aguardando pagamento'),
('Autorizado'),
('Recusado'),
('Cancelado'),
('Estornado');

INSERT INTO rastreio (codigo_rastreio, data_atualizacao)
SELECT CONCAT('BR',LPAD(n,11,'0')), CURDATE()
FROM (
    SELECT 1 n UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5
    UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10
    UNION ALL SELECT 11 UNION ALL SELECT 12 UNION ALL SELECT 13 UNION ALL SELECT 14 UNION ALL SELECT 15
    UNION ALL SELECT 16 UNION ALL SELECT 17 UNION ALL SELECT 18 UNION ALL SELECT 19 UNION ALL SELECT 20
    UNION ALL SELECT 21 UNION ALL SELECT 22 UNION ALL SELECT 23 UNION ALL SELECT 24 UNION ALL SELECT 25
    UNION ALL SELECT 26 UNION ALL SELECT 27 UNION ALL SELECT 28 UNION ALL SELECT 29 UNION ALL SELECT 30
    UNION ALL SELECT 31 UNION ALL SELECT 32 UNION ALL SELECT 33 UNION ALL SELECT 34 UNION ALL SELECT 35
    UNION ALL SELECT 36 UNION ALL SELECT 37 UNION ALL SELECT 38 UNION ALL SELECT 39 UNION ALL SELECT 40
    UNION ALL SELECT 41 UNION ALL SELECT 42 UNION ALL SELECT 43 UNION ALL SELECT 44 UNION ALL SELECT 45
    UNION ALL SELECT 46 UNION ALL SELECT 47 UNION ALL SELECT 48 UNION ALL SELECT 49 UNION ALL SELECT 50
) t;

INSERT INTO pedido (id_cliente, id_rastreio, valor_pedido)
SELECT
    FLOOR(1 + RAND()*15),
    n,
    FLOOR(100 + RAND()*3000)
FROM (
    SELECT 1 n UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5
    UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10
    UNION ALL SELECT 11 UNION ALL SELECT 12 UNION ALL SELECT 13 UNION ALL SELECT 14 UNION ALL SELECT 15
    UNION ALL SELECT 16 UNION ALL SELECT 17 UNION ALL SELECT 18 UNION ALL SELECT 19 UNION ALL SELECT 20
    UNION ALL SELECT 21 UNION ALL SELECT 22 UNION ALL SELECT 23 UNION ALL SELECT 24 UNION ALL SELECT 25
    UNION ALL SELECT 26 UNION ALL SELECT 27 UNION ALL SELECT 28 UNION ALL SELECT 29 UNION ALL SELECT 30
    UNION ALL SELECT 31 UNION ALL SELECT 32 UNION ALL SELECT 33 UNION ALL SELECT 34 UNION ALL SELECT 35
    UNION ALL SELECT 36 UNION ALL SELECT 37 UNION ALL SELECT 38 UNION ALL SELECT 39 UNION ALL SELECT 40
    UNION ALL SELECT 41 UNION ALL SELECT 42 UNION ALL SELECT 43 UNION ALL SELECT 44 UNION ALL SELECT 45
    UNION ALL SELECT 46 UNION ALL SELECT 47 UNION ALL SELECT 48 UNION ALL SELECT 49 UNION ALL SELECT 50
) t;

INSERT INTO item_pedido
SELECT
    id_pedido,
    FLOOR(1 + RAND()*10),
    FLOOR(1 + RAND()*5),
    FLOOR(50 + RAND()*3000)
FROM pedido;

INSERT INTO pedido_historico (id_pedido, id_status)
SELECT id_pedido, FLOOR(1 + RAND()*4) FROM pedido;

INSERT INTO pagamento (id_pedido, id_metodo_pagamento, id_status_pagamento, valor)
SELECT
    id_pedido,
    FLOOR(1 + RAND()*3),
    2,
    valor_pedido
FROM pedido;

-- Criar procedure para criar inserções, modificações e exclusões no banco de dados
DROP PROCEDURE procedure_manage_cliente;
    
delimiter \\
create procedure procedure_manage_cliente (
    in option_p varchar(10),        -- Insert, Update, Delete
    in tipo_cliente_p  char(2),
    inout id_cliente_p int,			
    in endereco_p  varchar(200),
    in telefone_p  varchar(45),
    in email_p  varchar(100),
    -- dados PF
    in fname_p  varchar(10),
    in minit_p  char(3),
    in lname_p  varchar(20),
    in cpf_p  char(11),
    -- dados PJ
    in nome_pj_p  varchar(100),
    in cnpj_p  CHAR(14)
)
begin
    if option_p = 'Insert' then
        insert into cliente (tipo_cliente, endereco, telefone, email)
        values (tipo_cliente_p , endereco_p , telefone_p , email_p);
        set id_cliente_p = LAST_INSERT_ID();
        if tipo_cliente_p = 'PF' then
            insert into clientePF
            values (id_cliente_p, fname_p, minit_p, lname_p, cpf_p);
        elseif tipo_cliente_p = 'PJ' then
            insert into clientePJ
            values (id_cliente_p, nome_pj_p, cnpj_p);
        end if;
    
    elseif option_p = 'Update' then
        update cliente
        set endereco = ifnull (endereco_p, endereco),
            telefone = ifnull (telefone_p, telefone),
            email = ifnull (email_p, email)
       where id_cliente = id_cliente_p;
        if tipo_cliente_p = 'PF' then
            update clientePF
            set fname = ifnull (fname_p, fname),
                minit = ifnull (minit_p, minit),
                lname = ifnull (lname_p, lname),
                CPF = ifnull (cpf_p, cpf)
            where id_cliente = id_cliente_p;
        elseif tipo_cliente_p = 'PJ' then
            update clientePJ
            set nome = ifnull (nome_pj_p, nome),
                CNPJ = ifnull (cnpj_p, cnpj)
            where id_cliente = id_cliente_p;
        end if;

    elseif option_p = 'Delete' then
        if tipo_cliente_p = 'PF' then
            delete from clientePF where id_cliente = id_cliente_p;
        elseif tipo_cliente_p = 'PJ' then
            delete from clientePJ where id_cliente = id_cliente_p;
        end if;
        delete from cliente where id_cliente = id_cliente_p;
    end if;
end \\
delimiter ;

select * from cliente;

select 	id_cliente,
		tipo_cliente,
		coalesce(
			concat(c_pf.fname,' ',c_pf.minit,' ',c_pf.lname),
			c_pj.nome
		) as 'Nome do Cliente',
        coalesce(
			c_pf.cpf,
            c_pj.cnpj
		) as 'CPF / CNPJ',
        c.endereco,
        c.telefone,
        c.email
from cliente c
left join clientepf as c_pf using (id_cliente)
left join clientepj as c_pj using (id_cliente);

set @id_cliente = null;
call procedure_manage_cliente(
    'Insert',
    'PF',
    @id_cliente,
    'Rua A', '1199999999', 'joao@email.com', 'Joao', 'M', 'Silva', '22345678901', NULL, NULL
);
SELECT @id_cliente;

SET @id_cliente = 24;
call procedure_manage_cliente(
    'Update',
    'PF',
    @id_cliente,
    'Rua X', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL
);

SET @id_cliente = 24;
CALL procedure_manage_cliente(
    'Delete',
    'PF',
    @id_cliente,
    NULL, NULL, NULL,
    NULL, NULL, NULL, NULL,
    NULL, NULL
);
 
ALTER TABLE item_pedido
ADD CONSTRAINT fk_item_pedido_pedido
FOREIGN KEY (id_pedido)
REFERENCES pedido(id_pedido)
ON DELETE CASCADE;

ALTER TABLE pedido_historico
ADD CONSTRAINT fk_pedido_historico
FOREIGN KEY (id_pedido)
REFERENCES pedido(id_pedido)
ON DELETE CASCADE;

ALTER TABLE pagamento
ADD CONSTRAINT fk_pagamento_pedido
FOREIGN KEY (id_pedido)
REFERENCES pedido(id_pedido)
ON DELETE CASCADE;
 
-- Triggers criadas
 -- Criar tabela para guardar os pedidos excluídos
create table pedido_excluido (
	id_pedido int,
    id_cliente int,
    data_pedido datetime,
    valor_pedido decimal(10,2),
    data_exclusão datetime default current_timestamp
);
show triggers;
-- drop trigger trg_before_delete_pedido;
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
    -- delete from item_pedido where id_pedido = old.id_pedido;
    -- delete from pedido_historico where id_pedido = old.id_pedido;
    -- delete from pagamento where id_pedido = old.id_pedido;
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
select * from estoque_produto;

-- Transação de Insert Pedido
-- Necessário criar o Pedido, Itens do pedido e Pagamento
set @@autocommit=0;
start transaction;
insert into pedido(id_cliente, valor_pedido)
values(1,350.00);

set @id_pedido = last_insert_id();
-- Insere os itens do pedido
insert into item_pedido (id_pedido, id_produto, quantidade, valor_produto)
	values (@id_pedido, 3, 2, 120.00),
			(@id_pedido, 5, 1, 110.00);
-- Atualiza o valor do estoque
update estoque_produto
set quantidade = quantidade - 2
where id_produto = 3 and id_estoque = 1;
update estoque_produto
set quantidade = quantidade - 1
where id_produto = 5 and id_estoque = 2;
-- Registra o pagamento
insert into pagamento (id_pedido, id_metodo_pagamento, id_status_pagamento, valor)
	values(@id_pedido, 1, 1 , 350.00);
-- Verificação antes do commit
select * from pedido where id_pedido = @id_pedido;
select * from item_pedido where id_pedido = @id_pedido;
select * from pagamento where id_pedido = @id_pedido;
# rollback;
commit;


-- Transação de Update
SET SQL_SAFE_UPDATES = 0;
-- setar autocommit = off, ou false ou 0
set @@autocommit=0;
-- Aumento dos produtos de acordo com a categoria
-- Define o percentual por categoria
set @perc_eletronico = 0.08;
set @perc_vestimenta = 0.05;
set @perc_brinquedo  = 0.07;
set @perc_alimentos  = 0.03;
set @perc_moveis     = 0.12;
-- Verifica os valores atuais e reajustados
select id_produto, descricao, categoria, valor as valor_atual,
		round(
			valor * (1 + 
					case categoria	when 'Eletrônico' then @perc_eletronico
							when 'Vestimenta' then @perc_vestimenta
							when 'Brinquedo' then @perc_brinquedo
							when 'Alimentos' then @perc_alimentos
							when 'Móveis' then @perc_moveis
							else 0
					end
					),
                   2) as valor_reajustado
from produto
order by categoria, descricao;

SET SQL_SAFE_UPDATES = 0;
-- Executa o update
start transaction;
update produto
set valor = round(
	valor * ( 1 + 
			case categoria	when 'Eletrônico' then @perc_eletronico
							when 'Vestimenta' then @perc_vestimenta
							when 'Brinquedo' then @perc_brinquedo
							when 'Alimentos' then @perc_alimentos
							when 'Móveis' then @perc_moveis
							else 0
            end
			),
2);
-- Confere o update antes do commit
select id_produto, descricao, categoria, valor
from produto
order by categoria, descricao;
-- confirma alteração
# rollback;
commit;

select* from pedido;
select * from item_pedido;
select * from estoque_produto;

-- Transação de exclusão de um pedido
set @@autocommit=0;
start transaction;
select id_pedido from pedido where id_pedido = 10 for update;
-- Verifica a quantidade dos produtos do item pedido para reposição no estoque
select id_produto, quantidade from item_pedido where id_pedido = 10;
-- Atualiza o estoque dos produtos
update estoque_produto ep
join item_pedido ip on ep.id_produto=ip.id_produto
set ep.quantidade = ep.quantidade + ip.quantidade
where ip.id_pedido = 10 and ep.id_estoque = 3;
-- deleta o pedido
delete from pedido where id_pedido = 10;
-- Verificação antes do commit
select * from pedido where id_pedido = 10;
select * from item_pedido where id_pedido = 10;
rollback;
commit;

-- drop procedure procedure_atualizar_cliente;
-- Procedure com transação para atualizar cliente
delimiter \\
create procedure procedure_atualizar_cliente (
	in p_id_cliente int,
    in p_endereco varchar(200),
    in p_telefone varchar(45),
    in p_email varchar(100),
    -- dados PF
    in p_fname varchar(20),
    in p_minit char(3),
    in p_lname varchar(20),
    in p_cpf char(11),
    -- dados PJ
    in p_nome varchar(100),
    in p_cnpj char(14)
)
begin
    declare v_tipo_cliente enum('PF', 'PJ');
    -- tratamento de erro + rollback
    declare exit handler for sqlexception
    begin
		rollback;
        signal sqlstate '45000'
        set message_text = 'Erro ao analisar cliente. Transação desfeita.';
	end;
start transaction;
-- verifica o tipo de cliente
select tipo_cliente
into v_tipo_cliente
from cliente
where id_cliente=p_id_cliente
for update;

if v_tipo_cliente is null then
	signal sqlstate '45000'
    set message_text = 'Cliente não encontrado';
end if;

update cliente
set endereco = ifnull(p_endereco, endereco),
	telefone = ifnull(p_telefone, telefone),
    email = ifnull(p_email, email)
where id_cliente = p_id_cliente;

if v_tipo_cliente = 'PF' then
		update clientepf
        set fname = ifnull(p_fname, fname),
			minit = ifnull(p_minit,minit),
			lname = ifnull(p_lname, lname),
			cpf = ifnull(p_cpf, cpf)
        where id_cliente = p_id_cliente;
elseif v_tipo_cliente = 'PJ' then
	update clientePJ
	set nome = ifnull(p_nome, nome),
		cnpj = ifnull(p_cnpj, cnpj)
    where id_cliente = p_id_cliente;
end if;
commit;
end \\
delimiter ;

select c.id_cliente, c.tipo_cliente, c.endereco, c.telefone, c.email,
		coalesce(concat(pf.fname, ' ', coalesce(pf.minit, ' '), ' ', pf.lname), pj.nome) as nome,
		coalesce(pf.cpf, pj.cnpj) as documento
from cliente c
left join clientepf pf on c.id_cliente=pf.id_cliente
left join clientepj pj on c.id_cliente=pj.id_cliente
order by c.id_cliente
;
    
call procedure_atualizar_cliente(3, 'Rua X, 33', null, null, null, null, null, null, null, null);

call procedure_atualizar_cliente(null, 'Rua X, 33', null, null, null, null, null, null, null, null); 

SELECT * FROM cliente WHERE id_cliente = 3;
