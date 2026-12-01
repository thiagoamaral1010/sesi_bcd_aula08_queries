drop database if exists gestao_pedidos;
create database gestao_pedidos;
use gestao_pedidos;

create table produto(
    id int not null primary key auto_increment,
    nome varchar(100) not null
);

create table cliente(
    id int not null primary key auto_increment,
    nome varchar(100) not null,
    cep varchar(11) not null,
    numero varchar(10),
    complemento varchar(100)
);

create table telefone(
    id int not null primary key auto_increment,
    id_cliente int not null,
    numero varchar(100) not null unique,
    tipo enum('Residencial', 'Comercial', 'Celular') not null
);

create table pedido(
    id int not null primary key auto_increment,
    id_cliente int not null,
    id_produto int not null,
    quantidade int not null,
    valor_unitario decimal(10,2) not null,
    subtotal decimal(10,2) default (valor_unitario * quantidade)
);

alter table telefone add constraint fk_telefones foreign key (id_cliente) references cliente(id);
alter table pedido add constraint fk_faz foreign key (id_cliente) references cliente(id);
alter table pedido add constraint fk_possui foreign key (id_produto) references produto(id);

-- DML - População dos dados
insert into cliente(nome, cep, numero, complemento) values 
("Ana Maria Silva", "13905-522", "21", null),
("Valentina Oliveira", "13903-333", "12", "Ap:19 Bloco:2"),
("Enzo Martins", "13903-235", " 195B", "Ap: 19"),
('Timóteo Matos', '13905-714', '27', 'Ap44 bl01'),
('Xeila Teixeira de Souza', '13907-100', null, 'Fundos'),
('Raul Bispo Filho', '13907-100', '100', ''), -- Corrigido null para string vazia pois CEP é NOT NULL
('Hugo Souza', '13904-906', '9090', 'Fundos'),
('Brito Bispo Martim', '13904-906', '1313', null),
('Hugo Silva Alves', '13904-452', '1010', null),
('Valter Martins', '13904-071', '1245', null),
('Antônio Martins', '13905-520', '2345', null),
('Zélia Júnior', '13901-329', '13', null),
('Evandro Martins de Oliveira', '13905-682', '17', 'BL12 AP44');

insert into telefone(id_cliente, numero, tipo) values 
(1, "19 99987-8789", "Celular"),
(1, "19 99980-4848", "Celular"),
(2, "19 98450-1212", "Residencial"),
(3, "19 99988-2121", "Celular"),
(3, "19 99777-2222", "Residencial"),
(3, "19 99900-1010", "Comercial"),
(4, "19-90952-7709", "Celular"), -- Corrigida a ordem das colunas
(4, "19-86960-6613", "Residencial"),
(5, "19-59052-5910", "Celular"),
(5, "19-70278-3889", "Residencial"),
(6, "19-95184-7473", "Celular"),
(7, "19-18092-0669", "Celular"),
(8, "19-19025-8194", "Celular"),
(9, "19-54195-3946", "Celular"),
(9, "19-09467-9337", "Residencial"),
(10, "19-85553-5217", "Celular"),
(11, "19-76827-0808", "Celular"),
(12, "19-03094-9372", "Celular"),
(12, "19-87797-0571", "Residencial"),
(12, "19-06019-6601", "Comercial"),
(13, "19-53922-8414", "Celular");

insert into produto(nome) values 
("Impressora laser"),
("Impressora deskjet"),
("Impressora matricial"),
("Impressora mobile"),
("Impressora térmica"),
("Impressora fotográfica"),
("Impressora multifuncional"),
("Impressora sublimática"),
("Impressora de etiquetas"),
("Impressora 3D"),
("Impressora tanque de tinta"),
("Impressora jato de tinta"),
("Impressora LED"),
("Impressora portátil");

insert into pedido(id_cliente, id_produto, quantidade, valor_unitario) values 
(1, 1, 1, 899.90),
(1, 7, 2, 749.90),
(1, 12, 1, 649.90),
(2, 2, 1, 599.90),
(2, 6, 1, 3499.90),
(3, 3, 2, 799.90),
(3, 9, 1, 1299.90),
(3, 11, 1, 1199.90),
(4, 4, 1, 999.90),
(4, 5, 3, 449.90),
(5, 8, 1, 899.90),
(5, 10, 2, 1299.90),
(6, 13, 1, 1599.90),
(6, 14, 2, 499.90),
(7, 1, 1, 899.90),
(7, 6, 1, 3499.90),
(8, 7, 2, 749.90),
(8, 12, 1, 649.90),
(9, 2, 1, 599.90),
(9, 9, 1, 1299.90),
(9, 5, 2, 449.90),
(10, 3, 1, 799.90),
(10, 11, 1, 1199.90),
(11, 4, 2, 999.90),
(11, 10, 1, 1299.90),
(12, 8, 1, 899.90),
(12, 13, 1, 1599.90),
(12, 14, 1, 499.90),
(13, 1, 1, 899.90),
(13, 6, 1, 3499.90),
(13, 12, 2, 649.90);

select * from cliente;
select * from telefone;
select * from produto;
select * from pedido;
