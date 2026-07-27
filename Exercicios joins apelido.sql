Use DB_T04301_MAGALI_SANTOS;
-- Clientes
CREATE TABLE Clientes ( 
        id_cliente INT PRIMARY KEY, 
        nome VARCHAR(50) 
); 

-- Produtos
CREATE TABLE Produtos ( 
       id_produto INT PRIMARY KEY, 
       nome_produto VARCHAR(50) 
); 

-- Pedidos
CREATE TABLE Pedidos ( 
       id_pedido INT PRIMARY KEY, 
       id_cliente INT,
       id_produto INT 
);
 -- Clientes 
INSERT INTO Clientes (id_cliente, nome) VALUES 
(1, 'Amanda'), 
(2, 'Bernardo'), 
(3, 'Camila');

 -- Produtos 
INSERT INTO Produtos (id_produto, nome_produto) VALUES 
(101, 'Notebook'), 
(102, 'Mouse'), 
(103, 'Teclado'); 

-- Pedidos 
INSERT INTO Pedidos (id_pedido, id_cliente, id_produto) VALUES 
(1, 1, 101), -- Amanda comprou Notebook 
(2, 2, 102), -- Bernardo comprou Mouse 
(3, 4, 101), -- Cliente inexistente 
(4, 2, 105); -- Produto inexistente


-- 1 liste os pedidos com nome do cliente e nome do produto apenas com pedidos validos
SELECT p.id_pedido,c.nome AS nome_cliente,pr.nome_produto
FROM Pedidos p
INNER JOIN Clientes c ON p.id_cliente = c.id_cliente
INNER JOIN Produtos pr ON p.id_produto = pr.id_produto;

-- 2 Mostre todos os clientes, com os produtos que compraram ( se compraram)
SELECT c.id_cliente,c.nome AS nome_cliente,pr.nome_produto
FROM Clientes c
LEFT JOIN Pedidos p ON c.id_cliente = p.id_cliente
LEFT JOIN Produtos pr ON p.id_produto = pr.id_produto;


-- 3 Mostre todos os pedidos, mesmo os que nao tem cliente na base
SELECT p.id_pedido,c.nome AS nome_cliente,pr.nome_produto
FROM Clientes c
RIGHT JOIN Pedidos p ON c.id_cliente = p.id_cliente
LEFT JOIN Produtos pr ON p.id_produto = pr.id_produto;

-- Quais clientes ainda nao fizeram nenhum pedido ?
SELECT c.id_cliente,c.nome
FROM Clientes c
LEFT JOIN Pedidos p ON c.id_cliente = p.id_cliente
WHERE p.id_pedido IS NULL;

-- Quais pedidos estão com produto inexistente?
SELECT p.id_pedido,p.id_cliente,p.id_produto AS id_produto_invalido
FROM Pedidos p
LEFT JOIN Produtos pr ON p.id_produto = pr.id_produto
WHERE pr.id_produto IS NULL;

-- Quais produtodos ainda não foram vendidos?
SELECT pr.id_produto,pr.nome_produto
FROM Produtos pr
LEFT JOIN Pedidos p ON pr.id_produto = p.id_produto
WHERE p.id_pedido IS NULL;













