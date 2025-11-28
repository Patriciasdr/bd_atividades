DROP DATABASE IF EXISTS db_pizzaria_legal;
CREATE DATABASE db_pizzaria_legal;
USE db_pizzaria_legal;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    tipo VARCHAR(50) NOT NULL,
    descricao VARCHAR(255) NOT NULL
);

INSERT INTO tb_categorias (nome, tipo, descricao) VALUES
("Tradicional", "Salgada", "Pizzas clássicas da casa"),
("Premium", "Salgada", "Sabores sofisticados e especiais"),
("Doce", "Doce", "Pizzas doces variadas"),
("Vegana", "Salgada", "Ingredientes totalmente veganos"),
("Especial", "Salgada", "Combinações únicas e exclusivas");

CREATE TABLE tb_pizzas (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(60) NOT NULL,
    descricao VARCHAR(255) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    tamanho VARCHAR(20) NOT NULL,
    categoria_id BIGINT,
    CONSTRAINT fk_pizza_categoria
	FOREIGN KEY (categoria_id)
	REFERENCES tb_categorias(id)
);

INSERT INTO tb_pizzas (nome, descricao, preco, tamanho, categoria_id) VALUES
("Calabresa", "Calabresa fatiada com cebola e queijo", 48.00, "Grande", 1),
("Margherita", "Molho, tomate fresco e manjericão", 55.00, "Média", 2),
("Chocolate", "Chocolate ao leite com granulado", 42.00, "Grande", 3),
("Brigadeiro", "Chocolate e granulado especial", 50.00, "Grande", 3),
("Vegana Verde", "Queijo vegano e legumes selecionados", 60.00, "Média", 4),
("4 Queijos", "Mistura especial de queijos", 70.00, "Grande", 2),
("Frango Catupiry", "Frango desfiado e catupiry", 58.00, "Grande", 1),
("Pepperoni", "Pepperoni importado e queijo", 65.00, "Grande", 5);

SELECT *
FROM tb_pizzas
WHERE preco > 45.00
ORDER BY preco ASC;

SELECT *
FROM tb_pizzas
WHERE preco BETWEEN 50.00 AND 100.00
ORDER BY preco ASC;

SELECT *
FROM tb_pizzas
WHERE nome LIKE "%M%"
ORDER BY nome ASC;

SELECT 
    tb_pizzas.id,
    tb_pizzas.nome,
    tb_pizzas.preco,
    tb_pizzas.tamanho,
    tb_categorias.nome AS categoria
FROM tb_pizzas
INNER JOIN tb_categorias 
ON tb_pizzas.categoria_id = tb_categorias.id
ORDER BY categoria ASC;

SELECT 
    tb_pizzas.nome,
    tb_pizzas.preco,
    tb_categorias.nome AS categoria
FROM tb_pizzas
INNER JOIN tb_categorias
ON tb_pizzas.categoria_id = tb_categorias.id
WHERE tb_categorias.tipo = "Doce"
ORDER BY tb_pizzas.nome ASC;

SELECT 
    tb_categorias.nome AS categoria,
    ROUND(AVG(tb_pizzas.preco), 2) AS preco_medio
FROM tb_pizzas
INNER JOIN tb_categorias
ON tb_pizzas.categoria_id = tb_categorias.id
GROUP BY tb_categorias.nome
ORDER BY preco_medio DESC;
