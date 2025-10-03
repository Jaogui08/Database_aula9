create database locacao;
use locacao;

create table cliente(
	codigo_cliente int primary key auto_increment,
    nome varchar(45),
    endereco varchar(45),
    bairro varchar(45),
    cidade varchar(45),
    uf varchar(2),
    telefone varchar(45)
);

create table titulo(
	codigo_titulo int primary key auto_increment,
    nome varchar(45),
    tipo varchar(45),
    locado int
);

create table locacoes(
	codigo_locacoes int primary key auto_increment,
    codigo_cliente int,
    codigo_titulo int,
    data_saida date,
    data_retorno date,
    constraint locacoes_cliente foreign key (codigo_cliente) references cliente(codigo_cliente),
    constraint locacoes_titulo foreign key (codigo_titulo) references titulo(codigo_titulo)
);

insert into cliente (nome, endereco, bairro, cidade, uf, telefone) values ('Roberto', 'Av 5 de Novembro', 'Jardim Colombo', 'Itapetininga', 'SP', '91223-4589'), 
('Ricardo', 'Av Darci Vieira', 'Jardim Itália', 'Itapetininga', 'SP', '42398-5734'), 
('Maria', 'St Ramos Batista', 'Vila Olímpia', 'São Paulo', 'SP', '89672-4532'), 
('Jonas', 'St Antonio Fogaça de Almeida', 'Jardim Itália', 'Itapetininga', 'SP', '92039-8343'), 
('Giovanna', 'St Brigadeiro Arthur Carlos Peralta', 'Boa Vista', 'Curitiba', 'PR', '89873-9633');

select * from cliente;

insert into titulo (nome, tipo, locado) values ('Kimetsu no Yaiba - To The Infinity Castle', 'Animação', 1), 
('Jurassic World', 'Ação', 1), 
('Five Nights At Freddy', 'Terror', 1), 
('Invocação do Mal', 'Terror', 1), 
('Chainsaw Man - Reze Arc', 'Animação', 1);

select * from titulo;

insert into locacoes (codigo_cliente, codigo_titulo, data_saida, data_retorno) values (4, 1, '2025-09-11', '2025-09-19'), 
(4, 5, '2025-10-30', '2025-11-06'), 
(1, 4, '2025-10-03', '2025-10-10'), 
(2, 2, '2025-10-03', '2025-10-10'), 
(5, 3, '2025-10-03', '2025-10-10');

select * from locacoes;

delete from locacoes
where codigo_locacoes = 1;

delete from locacoes
where codigo_locacoes = 3;

delete from locacoes
where codigo_locacoes = 4;
select * from locacoes;

delete from titulo
where codigo_titulo = 1;

delete from titulo
where codigo_titulo = 2;

delete from titulo
where codigo_titulo = 4;
select * from titulo;

delete from cliente
where codigo_cliente = 1;

delete from cliente
where codigo_cliente = 2;

delete from cliente
where codigo_cliente = 3;
select * from cliente;

update cliente
set telefone = '12345-6789'
where codigo_cliente = 4;

update cliente
set telefone = '98765-4321-'
where codigo_cliente = 5;
select * from cliente;

update titulo
set tipo = 'Ação'
where codigo_titulo = 5;

update titulo
set tipo = 'Ação'
where codigo_titulo = 3;
select * from titulo;

update locacoes
set data_retorno = '2026-01-31'
where codigo_locacoes = 2;

update locacoes
set data_retorno = '2026-01-31'
where codigo_locacoes = 5;
select * from locacoes;