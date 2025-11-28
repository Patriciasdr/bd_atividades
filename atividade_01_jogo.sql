DROP DATABASE IF EXISTS db_generation_game_online;
CREATE DATABASE db_generation_game_online;
USE db_generation_game_online;

CREATE TABLE tb_classes(
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    descricao VARCHAR(255) NOT NULL
);

INSERT INTO tb_classes (nome, descricao) VALUES
("Guerreiro", "Classe focada em força física e combate corpo a corpo"),
("Mago", "Especialista em magia elemental e dano à distância"),
("Arqueiro", "Atirador de longa distância com alta precisão"),
("Assassino", "Dano explosivo e furtividade"),
("Curandeiro", "Especialista em cura e suporte");

CREATE TABLE tb_personagens (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    poder_ataque INT NOT NULL,
    poder_defesa INT NOT NULL,
    nivel INT NOT NULL,
    classe_id BIGINT,
    CONSTRAINT fk_personagem_classe 
	FOREIGN KEY (classe_id) REFERENCES tb_classes(id)
);


INSERT INTO tb_personagens (nome, poder_ataque, poder_defesa, nivel, classe_id) VALUES
("Ucas", 2500, 1800, 35, 1),    
("Mafe", 3200, 900, 40, 2),      
("Cadia", 1500, 2000, 22, 5),
("Jojo", 2100, 1100, 30, 3),     
("Tricia", 3500, 800, 45, 4),    
("Pam", 1800, 1200, 25, 1),      
("Tui", 900, 1600, 18, 5),       
("Anax", 2700, 950, 33, 3);

SELECT *
FROM tb_personagens
WHERE poder_ataque > 2000
ORDER BY poder_ataque ASC;

SELECT *
FROM tb_personagens
WHERE poder_defesa BETWEEN 1000 AND 2000
ORDER BY poder_defesa ASC;

SELECT *
FROM tb_personagens
WHERE nome LIKE "%C%"
ORDER BY nome ASC;

SELECT 
    tb_personagens.id,
    tb_personagens.nome,
    tb_personagens.poder_ataque,
    tb_personagens.poder_defesa,
    tb_classes.nome AS classe
FROM tb_personagens
INNER JOIN tb_classes 
ON tb_personagens.classe_id = tb_classes.id
ORDER BY tb_classes.nome ASC;

SELECT 
    tb_personagens.nome,
    tb_personagens.nivel,
    tb_classes.nome AS classe
FROM tb_personagens
INNER JOIN tb_classes 
ON tb_personagens.classe_id = tb_classes.id
WHERE tb_classes.nome = "Arqueiro"
ORDER BY tb_personagens.nome ASC;


SELECT 
    tb_classes.nome AS classe,
    MAX(tb_personagens.nivel) AS maior_nivel
FROM tb_personagens
INNER JOIN tb_classes 
ON tb_personagens.classe_id = tb_classes.id
GROUP BY tb_classes.nome
ORDER BY maior_nivel DESC;
