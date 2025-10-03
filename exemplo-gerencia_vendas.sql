create database gerencia_vendas;
use gerencia_vendas;

create table produtos(
	produto_id int primary key auto_increment,
    nome varchar(50),
    preco decimal(10,2),
    estoque int
);

create table vendas(
	venda_id int primary key auto_increment,
    produto_id int,
    quantidade int,
    data_venda date,
    constraint vendas_produtos foreign key (produto_id) references produtos(produto_id)
);

# comandos DML

insert into produtos (nome, preco, estoque) values ('Notebook Dell', 5000.00, 10);
insert into produtos (nome, preco, estoque) values ('Schecter Synyster Gates', 20000.00, 5), ('Galaxy S24', 2999.99, 20);

select * from produtos;

insert into vendas (produto_id, quantidade, data_venda) values (2, 3, '2025-10-03');
insert into vendas (produto_id, quantidade, data_venda) values (1, 2, '2025-10-03'), (3, 4, '2025-10-03'), (2, 1, '2025-10-03');

select * from vendas;

update produtos
set preco = 22900.00
where produto_id = 2;

update vendas
set quantidade = 6
where venda_id = 3;

delete from vendas
where venda_id = 2;

delete from produtos
where produto_id = 1;

select nome, preco from produtos;
select quantidade, data_venda from vendas;