use DB_T04301_MAGALI_SANTOS;
CREATE TABLE tb_produtos_cafeteria (
	id_produto INT PRIMARY KEY,
    nome_produto VARCHAR(100),
    preco DECIMAL(10,2)
);
-- Insert de produtos de padaria (5 produtos)
INSERT INTO tb_produtos_cafeteria (id_produto, nome_produto, preco)
VALUES (1, 'Café Espresso Premium 250g', 29.90),
       (2, 'Pão de Queijo Congelado 1kg', 39.90),
       (3, 'Chá Verde Orgânico 100g', 24.20),
       (4, 'Café Espresso Premium 250g', 19.60),
       (5, 'Bolo de Cenoura com Cobertura', 49.90),
       (6, 'Café Moído Reserva Especial 500g', 54.80),
       (7, 'Cookies de Chocolate 200g', 14.50);
 
-- Consulta tabela
SELECT * FROM tb_produtos_cafeteria;

-- Mostrar Nome dos produtos em MAIUSCULA
SELECT UPPER(nome_produto) Produto,
       preco Preço
FROM tb_produtos_cafeteria;

-- Mostrar Nome dos produtos em minuscula
SELECT LOWER(nome_produto) Produto,
       preco Preço
FROM tb_produtos_cafeteria;

-- Contar quantas letras tem o nome
SELECT nome_produto Produto,
       LENGTH (nome_produto) Qde_caracteres
FROM tb_produtos_cafeteria
ORDER BY 2;

-- Exibir as 3 primeiras letras do nome
SELECT nome_produto Produto,
       LEFT (nome_produto, 3) Primeiras_carac
FROM tb_produtos_cafeteria;

-- Arredondar preço
SELECT nome_produto Produto,
       preco Preço_original,
       ROUND(preco, 0) Preço
FROM tb_produtos_cafeteria;  

-- Mostra a data atual com os produtos
SELECT nome_produto Produtos,
       CURDATE() Data_atual
FROM tb_produtos_cafeteria;