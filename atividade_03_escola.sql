CREATE DATABASE bd_escola;
USE bd_escola;

CREATE TABLE estudantes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    turma VARCHAR(50) NOT NULL,
    idade INT NOT NULL,
    nota DECIMAL(4,2) NOT NULL,
    data_matricula DATE NOT NULL
);


INSERT INTO estudantes (nome, turma, idade, nota, data_matricula) VALUES
('Ana Ribeiro', '6A', 11, 8.5, '2023-02-10'),
('Bruno Martins', '6A', 12, 6.8, '2023-02-10'),
('Carla Souza', '7B', 13, 9.2, '2022-08-15'),
('Diego Lopes', '7B', 13, 5.4, '2022-08-15'),
('Eduarda Lima', '8C', 14, 7.3, '2021-03-01'),
('Felipe Mendes', '8C', 14, 4.9, '2021-03-01'),
('Gabriela Torres', '9A', 15, 8.0, '2020-02-20'),
('Hugo Freitas', '9A', 15, 6.1, '2020-02-20');


SELECT *
FROM estudantes
WHERE nota > 7.0
ORDER BY nota DESC;

SELECT *
FROM estudantes
WHERE nota < 7.0
ORDER BY nota ASC;


UPDATE estudantes
SET nota = 7.5
WHERE id = 2;

SELECT *
FROM estudantes
ORDER BY nota ASC;
