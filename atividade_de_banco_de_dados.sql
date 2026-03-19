/* CRIAÇÃO DO BANCO DE DADOS */
CREATE DATABASE agendabd;

/* SELECIONANDO O BANCO DE DADOS */
USE agendabd;

/* CRIAÇÃO DA TABELA CONTATO
Esta tabela armazenará as informações básicas das pessoas */
CREATE TABLE contato (
  ID_cont INT PRIMARY KEY AUTO_INCREMENT, /* chave primária com incremento automático */
  NOME VARCHAR(100) NOT NULL, /* nome obrigatório */
  SOBRENOME VARCHAR(100), /* sobrenome opcional */
  DATA_NASCIMENTO DATE /* data de nascimento */
);

/* CRIAÇÃO DA TABELA TELEFONE
Cada telefone pode ser associado a um contato */
CREATE TABLE telefone(
  ID_tel INT PRIMARY KEY AUTO_INCREMENT, /* identificador do telefone */
  NUMERO VARCHAR(20) NOT NULL, /* número do telefone */
  TIPO VARCHAR(20) NOT NULL /* tipo do telefone (celular, residencial, etc.) */
);

/* CRIAÇÃO DA TABELA EMAIL
Tabela responsável por armazenar emails dos contatos */
CREATE TABLE email (
  ID_ema INT PRIMARY KEY AUTO_INCREMENT, /* identificador do email */
  ENDERECO VARCHAR(100) NOT NULL, /* endereço de email */
  TIPO VARCHAR(20) NOT NULL /* tipo do email (pessoal ou trabalho) */
);

/* INSERINDO UMA COLUNA NA TABELA TELEFONE PARA FAZER RELAÇÃO COM CONTATO */
ALTER TABLE telefone ADD COLUMN ID_cont INT;

/* INSERINDO UMA COLUNA NA TABELA EMAIL PARA RELACIONAR COM CONTATO */
ALTER TABLE email ADD COLUMN fk_ID_cont INT;

/* O comando ALTER pode tanto inserir quanto excluir colunas */
ALTER TABLE email DROP COLUMN ID_cont; /* removendo coluna caso exista */

/* ALTERANDO A TABELA TELEFONE E ADICIONANDO FOREIGN KEY
Essa chave estrangeira relaciona telefone com contato */
ALTER TABLE telefone 
ADD CONSTRAINT fk_tel_contato
FOREIGN KEY(ID_cont) REFERENCES contato(ID_cont);

/* ALTERANDO A TABELA EMAIL E ADICIONANDO FOREIGN KEY */
ALTER TABLE email 
ADD CONSTRAINT fk_email_contato
FOREIGN KEY(fk_ID_cont) REFERENCES contato(ID_cont);

/* MOSTRAR TODAS AS TABELAS DO BANCO */
SHOW TABLES;

/* EXCLUIR UMA TABELA */
DROP TABLE contato;

/* EXCLUIR UM BANCO DE DADOS */
DROP DATABASE AGENDABD;

/* CONTAR QUANTIDADE DE REGISTROS NA TABELA CONTATO */
SELECT COUNT(*) FROM contato;

/* INSERÇÃO DE DADOS NA TABELA CONTATO
É possível inserir vários registros em um único INSERT */
INSERT INTO contato (NOME, SOBRENOME, DATA_NASCIMENTO) VALUES
('Ana','Silva','1995-03-12'),
('Bruno','Oliveira','1990-07-21'),
('Carlos','Souza','1988-11-05'),
('Daniela','Costa','1992-01-30'),
('Eduardo','Pereira','1998-09-14'),
('Fernanda','Rodrigues','1994-04-18'),
('Gabriel','Almeida','1996-12-02'),
('Helena','Nascimento','1991-06-25'),
('Igor','Lima','1989-08-09'),
('Juliana','Araújo','1993-10-11'),
('Kleber','Fernandes','1990-05-07'),
('Larissa','Carvalho','1997-02-16'),
('Marcelo','Gomes','1987-03-28'),
('Natália','Martins','1995-11-19'),
('Otávio','Rocha','1992-07-03'),
('Patrícia','Barbosa','1996-09-22'),
('Rafael','Ribeiro','1994-12-15'),
('Sabrina','Freitas','1991-04-01'),
('Thiago','Batista','1988-06-17'),
('Vanessa','Teixeira','1993-08-29'),
('William','Correia','1990-10-13'),
('Yasmin','Monteiro','1998-01-05'),
('Zeca','Moraes','1986-02-20'),
('Aline','Duarte','1997-05-31'),
('Beto','Cavalcanti','1992-09-09'),
('Caio','Peixoto','1994-03-14'),
('Debora','Farias','1991-07-27'),
('Elisa','Queiroz','1996-11-30'),
('Felipe','Sales','1989-12-12'),
('Gustavo','Pinto','1993-01-19'),
('Hugo','Torres','1995-04-23'),
('Isabela','Vasconcelos','1997-06-08'),
('João','Andrade','1990-09-15'),
('Karina','Meireles','1992-02-11'),
('Leandro','Bezerra','1988-05-20'),
('Mariana','Aguiar','1996-08-01'),
('Nicolas','Lacerda','1994-10-06'),
('Olivia','Borges','1993-12-18'),
('Paulo','Campos','1991-01-29'),
('Renata','Rezende','1995-03-09'),
('Sergio','Braga','1987-07-07'),
('Tatiane','Ferraz','1998-04-16'),
('Ubiratan','Vieira','1989-09-24'),
('Valeria','Guimarães','1990-11-02'),
('Wagner','Pacheco','1992-06-14'),
('Xavier','Tavares','1986-08-30'),
('Yuri','Bittencourt','1994-02-03'),
('Zilda','Prado','1997-12-27'),
('André','Paiva','1993-05-12'),
('Bianca','Nogueira','1996-07-19');

/* EXCLUIR UM REGISTRO */
DELETE FROM contato WHERE ID_cont=2;

/* LISTAR TODOS OS REGISTROS DA TABELA CONTATO */
SELECT * FROM contato;

/* INNER JOIN
Retorna apenas registros que possuem correspondência nas duas tabelas */
SELECT c.ID_cont, c.NOME, c.SOBRENOME, t.NUMERO 
FROM contato c
INNER JOIN telefone t ON c.ID_cont = t.ID_cont;

/* LEFT JOIN
Retorna todos os contatos, mesmo que não tenham telefone */
SELECT c.ID_cont, c.NOME, c.SOBRENOME, t.NUMERO 
FROM contato c
LEFT JOIN telefone t ON c.ID_cont = t.ID_cont;

/* RIGHT JOIN
Retorna todos os telefones mesmo que não tenham contato */
SELECT c.ID_cont, c.NOME, c.SOBRENOME, t.NUMERO 
FROM contato c
RIGHT JOIN telefone t ON c.ID_cont = t.ID_cont;

/* CROSS JOIN
Faz combinação de todas as linhas das duas tabelas */
SELECT c.ID_cont, c.NOME, c.SOBRENOME, t.NUMERO 
FROM contato c
CROSS JOIN telefone t;

/* UNION
Une resultados de duas consultas eliminando duplicados */
SELECT ID_cont FROM contato
UNION
SELECT fk_ID_cont FROM email;

/* ALIAS
Permite dar um nome temporário a uma coluna */
SELECT SOBRENOME AS SEGUNDO_NOME
FROM contato;

SELECT SOBRENOME AS SEGUNDO_NOME, NOME AS APELIDO
FROM contato;

SELECT SOBRENOME AS SEGUNDO_NOME, NOME AS APELIDO
FROM contato WHERE ID_cont = 1;

/* CRIAÇÃO DE FUNÇÃO
Funções retornam um valor após executar um cálculo */
CREATE FUNCTION fn_valor (a DECIMAL(10,2), b INT)
RETURNS INT
RETURN a * b;

/* EXECUTANDO A FUNÇÃO */
SELECT fn_valor(2.5,4) AS RESULTADO;

/* CRIAÇÃO DE TABELA PARA TESTE DE FUNÇÃO */
CREATE TABLE salario(
Id int(11) primary key auto_increment,
salario decimal(10,2));

/* INSERÇÃO DE VALORES NA TABELA SALARIO */
INSERT INTO salario (salario) VALUES
(100),
(200),
(300);

/* UTILIZANDO A FUNÇÃO CRIADA PARA CALCULAR UM NOVO SALÁRIO */
SELECT salario, fn_valor(salario,4) AS 'NOVO_SALARIO'
FROM salario WHERE Id= 3;

/* EXCLUIR FUNÇÃO */
DROP FUNCTION fn_valor2;

/* CRIAÇÃO DE PROCEDURE
Procedures executam conjuntos de comandos SQL */
CREATE PROCEDURE verSalario (varValor DOUBLE)
SELECT CONCAT('Os salarios são: ',salario) AS Novo_Salario
FROM salario
WHERE Id = varValor;

/* EXECUTANDO PROCEDURE */
CALL verSalario(2);

/* EXCLUINDO PROCEDURE */
DROP PROCEDURE verSalario;

/* VERIFICAR ÍNDICES DA TABELA */
SHOW INDEX FROM contato;

/* EXPLAIN
Mostra como o banco executa uma consulta */
EXPLAIN SELECT * FROM contato WHERE ID_cont=1;
EXPLAIN SELECT * FROM contato WHERE nome='Italo';

/* CRIAÇÃO DE ÍNDICE PARA MELHORAR PERFORMANCE */
CREATE INDEX idx_nome ON contato(nome);

/* EXCLUIR ÍNDICE */
use agendabd;
DROP INDEX idx_nome ON contato;