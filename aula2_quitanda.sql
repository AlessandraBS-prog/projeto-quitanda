CREATE DATABASE db_quitanda;

USE db_quitanda;

-- Criar Tabela
CREATE TABLE tb_produtos(
    id bigint AUTO_INCREMENT,
    nome varchar(255) NOT NULL,
    quantidade int, 
    data_validade date,
    preco decimal NOT NULL, 
    PRIMARY KEY (id)
);

-- Inserir dados na tabela
INSERT INTO tb_produtos(nome, quantidade, data_validade, preco)
VALUES ("tomate",100, "2022-04-10", 8.00);

INSERT INTO tb_produtos(nome, quantidade, data_validade, preco)
VALUES ("maçã",20, "2022-04-12", 5.00);

INSERT INTO tb_produtos(nome, quantidade, data_validade, preco)
VALUES ("laranja",50, "2022-04-10", 10.00);

INSERT INTO tb_produtos(nome, quantidade, data_validade, preco)
VALUES ("banana",200, "2022-04-13", 12.00);

INSERT INTO tb_produtos(nome, quantidade, data_validade, preco)
VALUES ("uva",1200, "2022-04-14", 30.00);

INSERT INTO tb_produtos(nome, quantidade, data_validade, preco)
VALUES ("pêra",500, "2022-04-15", 2.90);

-- Visualiza todos os dados
SELECT * FROM tb_produtos;

-- Visualizar somente o nome e o preço
SELECT nome, preco FROM tb_produtos;

-- Visualizar nome e preço formatado para Reais
SELECT nome, CONCAT('R$ ', FORMAT(preco, 2, 'pt_BR')) AS preço FROM tb_produtos;

-- Visualizar nome, preço e data formatada
SELECT nome, 
       CONCAT('R$ ', FORMAT(preco, 2, 'pt_BR')) AS preço, 
       DATE_FORMAT(data_validade, '%d/%m/%Y') AS validade 
FROM tb_produtos;

-- Produtos com preço acima de R$ 10,00
SELECT nome, preco 
FROM tb_produtos 
WHERE preco > 10;

-- Produtos com validade até 12/04/2022
SELECT nome, data_validade 
FROM tb_produtos 
WHERE data_validade <= '2022-04-12';

-- Produtos com preço entre R$ 5,00 e R$ 15,00
SELECT nome, preco 
FROM tb_produtos 
WHERE preco BETWEEN 5 AND 15;

-- Ordenar os produtos por nome (A → Z)
SELECT nome, preco 
FROM tb_produtos 
ORDER BY nome ASC;

-- Ordenar os produtos por preço (menor para maior)
SELECT nome, preco 
FROM tb_produtos 
ORDER BY preco ASC;

-- Ordenar os produtos por data de validade (mais próxima primeiro)
SELECT nome, data_validade 
FROM tb_produtos 
ORDER BY data_validade ASC;

-- Produtos com preço acima de R$ 10,00 e validade até 14/04/2022
SELECT nome, preco, data_validade 
FROM tb_produtos 
WHERE preco > 10 AND data_validade <= '2022-04-14';

-- Produtos com preço acima de R$ 10,00 ou validade até 14/04/2022
SELECT nome, preco, data_validade 
FROM tb_produtos 
WHERE preco > 10 OR data_validade <= '2022-04-14';























