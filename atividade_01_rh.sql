CREATE DATABASE bd_rh;
USE bd_rh;

CREATE TABLE colaboradores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cargo VARCHAR(80) NOT NULL,
    departamento VARCHAR(80) NOT NULL,
    data_admissao DATE NOT NULL,
    salario DECIMAL(10,2) NOT NULL
);

INSERT INTO colaboradores (nome, cargo, departamento, data_admissao, salario) VALUES
('Ana Oliveira', 'Analista de RH', 'Recursos Humanos', '2022-03-10', 3500.00),
('Geovanna Silva', 'Assistente Administrativo', 'Administrativo', '2023-01-05', 1800.00),
('Maria Lima', 'Desenvolvedora Jr', 'TI', '2024-02-20', 4200.00),
('Pamela Mendes', 'Estagiária', 'TI', '2024-08-01', 1200.00),
('Patrícia Souza', 'Analista Financeiro', 'Financeiro', '2021-11-15', 2500.00);


SELECT *
FROM colaboradores
WHERE salario > 2000
ORDER BY salario DESC;


SELECT *
FROM colaboradores
WHERE salario < 2000
ORDER BY salario ASC;


UPDATE colaboradores
SET salario = 1500.00
WHERE id = 4;

SELECT *
FROM colaboradores
ORDER BY nome ASC;
