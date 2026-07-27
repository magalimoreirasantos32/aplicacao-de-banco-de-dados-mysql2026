use DB_T04301_MAGALI_SANTOS;
CREATE TABLE tb_pedidos_informatica (     
	id_pedido INT PRIMARY KEY AUTO_INCREMENT,     
    nome_cliente VARCHAR(100),     
    produto VARCHAR(100),     
    valor DECIMAL(10,2),     
    desconto DECIMAL(10,2),     
    forma_pagamento VARCHAR(50) );
 
 INSERT INTO tb_pedidos_informatica (nome_cliente, produto, valor, desconto, forma_pagamento) 
 VALUES ('Ana Silva', 'Notebook', 3500.00, 200.00, 'Cartão'), 
 ('Bruno Lima', 'Mouse', 80.00, NULL, 'Pix'), 
 ('Carlos Souza', 'Teclado', 150.00, 0.00, 'Boleto'), 
 ('Daniela Rocha', 'Monitor', 1200.00, 100.00, 'Cartão'), 
 ('Eduardo Mendes', 'Headset', 300.00, NULL, 'Pix'), 
 ('Fernanda Alves', 'Cadeira Gamer', 900.00, 50.00, 'Boleto'), 
 ('Gabriel Costa', 'Webcam', 250.00, 0.00, 'Cartão'), 
 ('Helena Martins', 'Notebook', 4000.00, NULL, 'Cartão'), 
 ('Igor Santos', 'Mouse Pad', 40.00, 5.00, 'Pix'), 
 ('Juliana Freitas', 'Monitor', 1100.00, 0.00, 'Boleto');

SELECT * FROM tb_pedidos_informatica ;

/* 1 - IF
nome do cliente
valor
'Alto' > 1000
'Baixo' */
SELECT nome_cliente Cliente,
       valor Valor,
       if(valor > '1000.00', 'Alto', 'Baixo') Classificação_Valor
FROM tb_pedidos_informatica;

/* 2 - IF
cliente
forma de pagamento
'à Vista' = PIX
'Parcelado' */
SELECT nome_cliente Cliente,
       forma_pagamento Forma_de_Pagamento,
       if(forma_pagamento = 'Pix', 'Á Vista', 'Parcelado') Parcelas
FROM tb_pedidos_informatica;

/* 3 - CASE
Classificação pedidos:
< 100 - 'Muito barato',
100 a 500 - 'Barato'
500 a 2000 - 'Caro'
> 2000 - 'Muito caro' */
SELECT id_pedido Pedido,
	   nome_cliente Cliente,
       produto Produto,
       valor Valor,
       CASE
			WHEN valor <= '100.00' THEN 'Muito barato'
            WHEN valor BETWEEN '100.00' AND '500.00' THEN 'Barato'
            WHEN valor BETWEEN '500.00' AND '2000.00' THEN 'Caro'
            ELSE 'Muito caro'
		END Classificação_Valor
FROM tb_pedidos_informatica;

/* 4 - CASE
Criar coluna categoria do produto
'Informatica' - Notebook, Mouse, Teclado, Webcam
'Móveis' - Cadeira gamer
'Outros' - restante */
SELECT produto Produto,
       CASE
			WHEN produto in ('Notebook', 'Mouse', 'Teclado', 'Webcam') THEN 'Informática'
            WHEN produto = 'Cadeira Gamer' THEN 'Móveis'
            ELSE 'Outros'
		END Categoria_Produto
FROM tb_pedidos_informatica;

/* 5 - IFNULL (tratamento NULL)
Cliente
Desconto
Se o desconto for NULL mostrar 0 */
SELECT nome_cliente Cliente,
	   ifnull(desconto, '0.00') Desconto
FROM tb_pedidos_informatica;