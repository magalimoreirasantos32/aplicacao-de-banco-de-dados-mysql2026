use DB_T04301_MAGALI_SANTOS;

-- CRIANDO A TABELA FUNCIONARIOS
CREATE TABLE tb_funcionarios (
    id_funcionario INT PRIMARY KEY,
    nome_funcionario VARCHAR(100),
    salario DECIMAL(10,2)
);
drop table tb_funcionarios;
-- CRIANDO A TABELA FAIXA
CREATE TABLE tb_faixa_salarial (
    id_faixa INT PRIMARY KEY,
    nivel VARCHAR(50),
    salario_min DECIMAL(10,2),
    salario_max DECIMAL(10,2)
);
drop table tb_faixa_salarial;

-- Funcionários
INSERT INTO tb_funcionarios (id_funcionario, nome_funcionario, salario) VALUES
(1, 'Ana', 1800.00),
(2, 'Bruno', 2500.00),
(3, 'Carlos', 3200.00),
(4, 'Daniela', 4500.00),
(5, 'Eduardo', 5200.00),
(6, 'Fernanda', 7000.00);

-- Faixas salariais
INSERT INTO tb_faixa_salarial (id_faixa, nivel, salario_min, salario_max) VALUES
(1, 'Junior', 0, 2000),
(2, 'Pleno', 2001, 5000),
(3, 'Senior', 5001, 99999);

-- Desafio 2 mostre o nome de cada funcionário e nível salarial júnior, pleno ou sênior de acordo com salario de cada um.
SELECT f.nome_funcionario,f.salario,fs.nivel AS nivel_salarial
FROM tb_funcionarios f
INNER JOIN tb_faixa_salarial fs ON f.salario BETWEEN fs.salario_min AND fs.salario_max
ORDER BY fs.salario_min, f.nome_funcionario;












