######################################################################## atividade01 ##############################################################################
create database universidade;
use universidade;
create table aluno(
	id_aluno int primary key auto_increment,
    nome varchar (255) not null,
    idade int not null,
    cpf bigint unique not null
    );
    
    
use universidade;
create table disciplina(
	id_disc int primary key auto_increment,
	aluno_id int not null,
	nome varchar (255),
	descricao varchar (255),
	constraint anulo_disciplina foreign key (aluno_id)
	references aluno(id_aluno)
	);
    
    ######################################################################## atividade02 ##############################################################################
    create database loja;
    use loja;
    create table vendedor (
		idVendedor int primary key auto_increment,
        nome varchar (100),
        salarioFixo double,
        faixaComissao char (1)
    );
    
	use loja;
    create table cliente(
		idCliente int primary key auto_increment,
        nome varchar (100),
        Logradouro varchar (100),
        numero varchar (6),
        complemento varchar (45),
        bairro varchar(50),
        cep varchar(15),
        cidade varchar(60),
		uf varchar(2)
    );
    
    use loja;
    create table produto(
		idProduto int primary key auto_increment,
        descricao varchar (100) not null,
        unidade int not null,
        valorUnitario double not null
    );
    
    use loja;
    create table pedido(
		idPedido int primary key auto_increment,
        idCliente int not null,
        idVendedor int not null,
        prazoEntrega int,
		foreign key(idCliente) references cliente(idCliente),
        foreign key (idVendedor) references vendedor(idVendedor)
    );
    
    use loja;
    create table itemPedido(
		idPedido int not null,
        idProduto int not null,
        quantidade int,
        foreign key (idPedido) references pedido(idPedido),
        foreign key (idProduto) references produto(idProduto)
    );
    









