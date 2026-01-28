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

-- Quantidade de pedidos
SELECT COUNT(*) FROM pedido;
-- Cada pedido tem item?
SELECT COUNT(DISTINCT id_pedido) FROM item_pedido;
-- Cada pedido tem histórico?
SELECT COUNT(DISTINCT id_pedido) FROM pedido_historico;
-- Cada pedido tem pagamento?
SELECT COUNT(DISTINCT id_pedido) FROM pagamento;

select * from item_pedido;

SET SQL_SAFE_UPDATES = 0;
UPDATE pedido p
SET valor_pedido = (
    SELECT SUM(ip.quantidade * ip.valor_produto)
    FROM item_pedido ip
    WHERE ip.id_pedido = p.id_pedido
);
SET SQL_SAFE_UPDATES = 1;

-- 5 clientes que mais geraram faturamento, considerando apenas status "Autorizado"

-- indice status_pagamento(status_pagamento)
-- • permite localizar rapidamente o id_status_pagamento autorizado
-- • evita table scan nesta tabela
-- índice pagamento(id_pedido, id_status_pagamento, valor)
-- • id_status_pagamento - usado no filtro
-- • id_pedido - usado no Join
-- • valor - usado no Sum()

CREATE INDEX idx_status_pagamento_nome ON status_pagamento (status_pagamento);
CREATE INDEX idx_pagamento_pedido_status_valor ON pagamento (id_pedido, id_status_pagamento, valor);

show index from pagamento;

select id_cliente as Cliente,
	sum(pg.valor) as total,
    count(distinct p.id_pedido) as qtd_pedidos
from pedido p
join cliente c using(id_cliente)
join pagamento pg using (id_pedido)
join status_pagamento sp on pg.id_status_pagamento = sp.id_status_pagamento
where sp.status_pagamento = 'Autorizado'
group by id_cliente
order by total desc
limit 5
;

SELECT
    c.id_cliente,
    f.total_faturado,
    f.qtd_pedidos
FROM cliente c
JOIN (
    SELECT
        p.id_cliente,
        SUM(pg.valor) AS total_faturado,
        COUNT(DISTINCT p.id_pedido) AS qtd_pedidos
    FROM pedido p
    JOIN pagamento pg ON pg.id_pedido = p.id_pedido
    JOIN status_pagamento sp 
      ON sp.id_status_pagamento = pg.id_status_pagamento
    WHERE sp.status_pagamento = 'Autorizado'
    GROUP BY p.id_cliente
) f ON f.id_cliente = c.id_cliente
ORDER BY f.total_faturado DESC
LIMIT 5;

select * from estoque_produto;


-- liste os produtos com estoque crítico
-- Produtos cujo estoque total (somando todos os estoques) é menor que a média de estoque de todos os produtos

-- soma total de estoque por produto
select id_produto,
	sum(quantidade) as estoque_total
from estoque_produto
group by id_produto;

-- Média do estoque de todos os produtos
SELECT
    round(AVG(estoque_total),1) AS media_estoque_produtos
FROM (
    SELECT
        id_produto,
        SUM(quantidade) AS estoque_total
    FROM estoque_produto
    GROUP BY id_produto
) t;

-- Estoque total de cada produto
select ep.id_produto,
	p.descricao,
	sum(ep.quantidade) as estoque_total
from estoque_produto ep
join produto p using(id_produto)
group by id_produto, descricao
order by estoque_total desc
;

-- Indices ideais para esta consulta
-- estoque_produto(id_produto) - acelera o acesso às linhas correpondentes de cada produto (é uma PK)
-- estoque_produto(id_produto, quantidade) - melhor performance, pois pode usar apenas o índice para SUM(quantidade)
CREATE INDEX idx_estoque_produto_id_qtd ON estoque_produto (id_produto, quantidade);

show index from estoque_produto;

SELECT
    p.id_produto,
    p.descricao,
    SUM(ep.quantidade) AS estoque_total
FROM produto p
JOIN estoque_produto ep ON ep.id_produto = p.id_produto
GROUP BY p.id_produto, p.descricao
HAVING estoque_total < (
    SELECT AVG(qtd_total)
    FROM (
        SELECT SUM(quantidade) AS qtd_total
        FROM estoque_produto
        GROUP BY id_produto
    ) t
)
order by estoque_total asc;


-- Quais produtos pertencem a categoria eletônico e possuem estoque total menor ou igual a 50 unidades?

-- Produtos que são da categoria eletrônico
select descricao, categoria from produto
where categoria = 'Eletrônico';

-- Estoque total de cada produto
select ep.id_produto,
	sum(ep.quantidade) as estoque_total
from estoque_produto ep
group by ep.id_produto
order by estoque_total desc
;

-- Indices ideais para esta consulta
-- produto (categoria, id_produto)
-- • categoria - utiliza no Where, filtra produtos por categoria
-- • id_produto - utiliza no Join
-- estoque_produto (id_produto, quantidade)
-- • id_produto - utiliza no Join e Group By
-- • quantidade - melhor performance, pois pode usar apenas o índice para SUM(quantidade) 
CREATE INDEX idx_produto_categoria_id ON produto (categoria, id_produto);
CREATE INDEX idx_estoque_produto_prod_qtd ON estoque_produto (id_produto, quantidade);

show index from produto;
show index from estoque_produto;

select p.id_produto,
	p.descricao,
    sum(ep.quantidade) as estoque_total
from estoque_produto ep
join produto p using(id_produto)
where p.categoria = 'Eletrônico'
group by p.id_produto, p.descricao
having estoque_total <= 50
order by estoque_total
;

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

