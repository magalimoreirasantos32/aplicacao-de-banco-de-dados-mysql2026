use DB_T04301_MAGALI_SANTOS;

-- Tabela de Produtos
CREATE TABLE produtos06 (
    id_produto INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL
);

-- Tabela de Vendas
CREATE TABLE vendas06 (
    id_venda INT PRIMARY KEY,
    id_produto INT,
    quantidade INT NOT NULL,
    data_venda DATE,
    FOREIGN KEY (id_produto) REFERENCES produtos06(id_produto)
);

CREATE TABLE faixa_preco (
    id_faixa INT PRIMARY KEY,
    descricao VARCHAR(50) NOT NULL,
    preco_min DECIMAL(10,2) NOT NULL,
    preco_max DECIMAL(10,2)
);

-- Inserindo Produtos
INSERT INTO produtos06 (id_produto, nome, preco) VALUES
(1, 'Caderno', 10.00),
(2, 'Caneta', 2.50),
(3, 'Mochila', 120.00),
(4, 'Notebook', 3500.00),
(5, 'Mouse', 80.00),
(6, 'Teclado', 150.00),
(7, 'Garrafa', 25.00),
(8, 'Livro', 60.00),
(9, 'Fone de Ouvido', 250.00),
(10, 'Calculadora', 90.00);

-- Inserindo Vendas
INSERT INTO vendas06 (id_venda, id_produto, quantidade, data_venda) VALUES
(1, 1, 3, '2025-08-01'),
(2, 2, 10, '2025-08-02'),
(3, 3, 1, '2025-08-02'),
(4, 5, 2, '2025-08-03'),
(5, 1, 1, '2025-08-04'),
(6, 9, 4, '2025-08-04'),
(7, 10, 1, '2025-08-05'),
(8, 2, 5, '2025-08-05'),
(9, 5, 1, '2025-08-06'),
(10, 8, 2, '2025-08-07');

INSERT INTO faixa_preco (id_faixa, descricao, preco_min, preco_max) VALUES
(1, 'Barato', 0.00, 50.00),
(2, 'Intermediário', 50.01, 500.00),
(3, 'Caro', 500.01, 5000.00);

-- 1-listar todos os produtos disponiveis, 
SELECT id_produto, nome, preco
FROM produtos06
ORDER BY nome;

-- Quantas vezes cada um foi vendido , mesmo que nunca tenha sido vendido.
SELECT p.id_produto,p.nome,
    (SELECT SUM(1) 
     FROM vendas06 v 
     WHERE v.id_produto = p.id_produto) AS vezes_vendido
	FROM produtos06 p;
    
    -- 2 Classificar os produtos em categoria de preço.
    SELECT p.id_produto,p.nome,p.preco,f.descricao AS categoria_preco
    FROM produtos06 p
    INNER JOIN faixa_preco f ON p.preco BETWEEN f.preco_min AND f.preco_max;









