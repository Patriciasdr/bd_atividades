DROP DATABASE IF EXISTS db_farmacia_bem_estar;
CREATE DATABASE db_farmacia_bem_estar;
USE db_farmacia_bem_estar;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    descricao VARCHAR(255) NOT NULL
);

INSERT INTO tb_categorias (nome, descricao) VALUES
("Medicamentos", "Produtos destinados a tratamentos e alívio de sintomas"),
("Higiene", "Produtos para cuidados diários e limpeza pessoal"),
("Cosméticos", "Produtos voltados à estética e beleza"),
("Vitaminas", "Suplementos vitamínicos e minerais"),
("Infantil", "Produtos destinados ao público infantil");

CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    estoque INT NOT NULL,
    fabricante VARCHAR(100) NOT NULL,
    categoria_id BIGINT,
    CONSTRAINT fk_produtos_categorias
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_produtos (nome, preco, estoque, fabricante, categoria_id) VALUES
("Paracetamol 750mg", 12.50, 150, "Medley", 1),
("Shampoo Anticaspa", 32.90, 80, "Clear", 2),
("Creme Hidratante Facial", 65.00, 50, "Nivea", 3),
("Vitamina C 500mg", 45.00, 120, "Sundown", 4),
("Protetor Solar FPS 50", 89.90, 40, "La Roche", 3),
("Lenços Umedecidos", 8.00, 200, "Pampers", 5),
("Dipirona 500mg", 6.50, 180, "Neo Química", 1),
("Escova Dental Macia", 9.90, 300, "Colgate", 2);

SELECT *
FROM tb_produtos
WHERE preco > 50.00
ORDER BY preco ASC;

SELECT *
FROM tb_produtos
WHERE preco BETWEEN 5.00 AND 60.00
ORDER BY preco ASC;

SELECT *
FROM tb_produtos
WHERE nome LIKE "%C%"
ORDER BY nome ASC;

SELECT 
    tb_produtos.id,
    tb_produtos.nome,
    tb_produtos.preco,
    tb_produtos.fabricante,
    tb_categorias.nome AS categoria
FROM tb_produtos
INNER JOIN tb_categorias 
ON tb_produtos.categoria_id = tb_categorias.id
ORDER BY tb_categorias.nome ASC;

SELECT 
    tb_produtos.nome,
    tb_produtos.preco,
    tb_categorias.nome AS categoria
FROM tb_produtos
INNER JOIN tb_categorias 
ON tb_produtos.categoria_id = tb_categorias.id
WHERE tb_categorias.nome = "Cosméticos"
ORDER BY tb_produtos.nome ASC;

SELECT 
    tb_categorias.nome AS categoria,
    MAX(tb_produtos.preco) AS maior_preco
FROM tb_produtos
INNER JOIN tb_categorias 
ON tb_produtos.categoria_id = tb_categorias.id
GROUP BY tb_categorias.nome
ORDER BY maior_preco DESC;
