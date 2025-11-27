CREATE DATABASE bd_ecommerce;
USE bd_ecommerce;


CREATE TABLE produtos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    categoria VARCHAR(80) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    estoque INT NOT NULL,
    data_cadastro DATE NOT NULL
);


INSERT INTO produtos (nome, categoria, preco, estoque, data_cadastro) VALUES
('Notebook Lenovo Ideapad', 'Eletrônicos', 3500.00, 15, '2024-09-01'),
('Smartphone Samsung Galaxy A15', 'Eletrônicos', 899.90, 30, '2024-07-15'),
('Fone Bluetooth JBL Tune 520', 'Acessórios', 299.90, 50, '2024-10-02'),
('Cadeira Gamer ThunderX3', 'Móveis', 1299.00, 12, '2024-08-22'),
('Mouse Logitech M720', 'Acessórios', 159.90, 70, '2024-11-01'),
('Monitor LG 27" IPS', 'Eletrônicos', 1450.00, 8, '2024-06-18'),
('Luminária LED Articulada', 'Decoração', 120.00, 40, '2024-05-11'),
('Teclado Mecânico Redragon Kumara', 'Acessórios', 230.00, 25, '2024-09-30');



SELECT * 
FROM produtos
WHERE preco > 500
ORDER BY preco DESC;


SELECT * 
FROM produtos
WHERE preco < 500
ORDER BY preco ASC;



UPDATE produtos
SET estoque = 60
WHERE id = 3;

SELECT *
FROM produtos
ORDER BY preco ASC;
