-- acessando bd
USE DB_T04301_MAGALI_SANTOS;

CREATE TABLE TabelaA(
  Nome varchar(50) NULL
);

CREATE TABLE TabelaB(
  Nome varchar(50) NULL
);

-- inserindo registros nas tabelas
INSERT INTO TabelaA VALUES('Fernanda');
INSERT INTO TabelaA VALUES('Josefa');
INSERT INTO TabelaA VALUES('Luiz');
INSERT INTO TabelaA VALUES('Fernando');

INSERT INTO TabelaB VALUES('Carlos');
INSERT INTO TabelaB VALUES('Manoel');
INSERT INTO TabelaB VALUES('Luiz');
INSERT INTO TabelaB VALUES('Fernando');

-- excutando com inner_join
select*from TabelaA;
select*from TabelaB;

-- INNER_JOIN
SELECT A.Nome as NomeA,
       B.Nome as NomeB
     from TabelaA as A
     inner join TabelaB as B
     on A.nome =B.nome;
     
--     LEFT JOIN
     SELECT A.Nome as NomeA,
       B.Nome as NomeB
     from TabelaA as A
     LEFT join TabelaB as B
     on A.nome =B.nome;
     
	-- RIGHT JOIN
     SELECT A.Nome as NomeA,
       B.Nome as NomeB
     from TabelaA as A
     RIGHT join TabelaB as B
     on A.nome =B.nome;

-- FULL OUTER JOIN
     SELECT A.Nome as NomeA,
       B.Nome as NomeB
     from TabelaA as A
     LEFT join TabelaB as B
     on A.nome =B.nome
     UNION
     SELECT A.Nome as NomeA,
       B.Nome as NomeB
     from TabelaA as A
     RIGHT join TabelaB as B
     on A.nome =B.nome;

-- SCRUD JOIN WHERE
-- LEFT EXCLUDING JOIN
SELECT A.Nome as NomeA,
       B.Nome as NomeB
     from TabelaA as A
     LEFT join TabelaB as B
     on A.nome =B.nome
     WHERE B.Nome IS NULL;

-- RIGHT JOIN EXCLUIND JOIN
     SELECT A.Nome as NomeA,
       B.Nome as NomeB
     from TabelaA as A
     RIGHT join TabelaB as B
     on A.nome =B.nome
      WHERE A.Nome is null;
      
      -- FULL OUTER EXCLUDING JOIN
      SELECT A.Nome as NomeA,
       B.Nome as NomeB
     from TabelaA as A
     LEFT join TabelaB as B
     on A.nome =B.nome
     WHERE B.Nome IS NULL
     UNION
     SELECT A.Nome as NomeA,
       B.Nome as NomeB
     from TabelaA as A
     RIGHT join TabelaB as B
     on A.nome =B.nome
      WHERE A.Nome is null;
     