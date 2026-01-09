/*Quero que o banco de dados mostre apenas os livros que o usuário de id 1 leu*/

create database biblioteca;
use biblioteca;

create table leitor(
id int primary key auto_increment,
nome varchar(255)
);

create table livros(
id int primary key auto_increment,
nome varchar(255),
id_leitor int,
foreign key (id_leitor) references leitor(id)
);

insert into leitor (nome) values('João');
insert into leitor (nome) values('Lucas');
insert into leitor (nome) values('Maria');
insert into leitor (nome) values('Luana');

insert into livros (nome,id_leitor) values('Dom Quixote',1);
insert into livros (nome,id_leitor) values('O Pequeno Princípe',1);
insert into livros (nome,id_leitor) values('A Culpa É Das Estrelas',2);
insert into livros(nome,id_leitor) values('Quem é você Alaska',3);




select livros.nome as livros, leitor.nome as leitor
from livros join leitor on livros.id_leitor = leitor.id
where leitor.id = 1;