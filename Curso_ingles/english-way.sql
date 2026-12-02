DROP DATABASE IF EXISTS curso_ingles;
CREATE DATABASE curso_ingles CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE curso_ingles;

CREATE TABLE cidade (
  id_cidade INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(80) NOT NULL,
  uf CHAR(2) NOT NULL
);

CREATE TABLE aluno (
  id_aluno INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  cpf CHAR(11) NOT NULL UNIQUE,
  email VARCHAR(100) NOT NULL,
  data_nascimento DATE NOT NULL,
  data_cadastro DATE NOT NULL,
  id_cidade INT NOT NULL,
  FOREIGN KEY (id_cidade) REFERENCES cidade(id_cidade)
);

CREATE TABLE telefone_aluno (
  id_telefone INT AUTO_INCREMENT PRIMARY KEY,
  id_aluno INT NOT NULL,
  numero VARCHAR(15) NOT NULL,
  tipo VARCHAR(15) NOT NULL,
  FOREIGN KEY (id_aluno) REFERENCES aluno(id_aluno) ON DELETE CASCADE
);

CREATE TABLE professor (
  id_professor INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL,
  data_contratacao DATE NOT NULL
);

CREATE TABLE certificacao_professor (
  id_certificacao INT AUTO_INCREMENT PRIMARY KEY,
  id_professor INT NOT NULL,
  certificacao VARCHAR(60) NOT NULL,
  FOREIGN KEY (id_professor) REFERENCES professor(id_professor) ON DELETE CASCADE
);

CREATE TABLE disponibilidade_professor (
  id_disponibilidade INT AUTO_INCREMENT PRIMARY KEY,
  id_professor INT NOT NULL,
  dia_semana VARCHAR(10) NOT NULL,
  FOREIGN KEY (id_professor) REFERENCES professor(id_professor) ON DELETE CASCADE
);

CREATE TABLE nivel (
  id_nivel INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(30) NOT NULL,
  descricao VARCHAR(100) NOT NULL
);

CREATE TABLE curso (
  id_curso INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(80) NOT NULL,
  carga_horaria INT NOT NULL,
  valor_mensalidade DECIMAL(8,2) NOT NULL,
  id_nivel INT NOT NULL,
  FOREIGN KEY (id_nivel) REFERENCES nivel(id_nivel)
);

CREATE TABLE sala (
  id_sala INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(30) NOT NULL,
  capacidade INT NOT NULL
);

CREATE TABLE turma (
  id_turma INT AUTO_INCREMENT PRIMARY KEY,
  id_curso INT NOT NULL,
  id_professor INT NOT NULL,
  id_sala INT NOT NULL,
  dia_semana VARCHAR(10) NOT NULL,
  horario_inicio TIME NOT NULL,
  horario_fim TIME NOT NULL,
  data_inicio DATE NOT NULL,
  data_fim DATE NOT NULL,
  FOREIGN KEY (id_curso) REFERENCES curso(id_curso),
  FOREIGN KEY (id_professor) REFERENCES professor(id_professor),
  FOREIGN KEY (id_sala) REFERENCES sala(id_sala)
);

-- Tabela associativa: resolve o relacionamento N:N entre aluno e turma
CREATE TABLE matricula (
  id_matricula INT AUTO_INCREMENT PRIMARY KEY,
  id_aluno INT NOT NULL,
  id_turma INT NOT NULL,
  data_matricula DATE NOT NULL,
  status VARCHAR(15) NOT NULL DEFAULT 'Ativa',
  UNIQUE (id_aluno, id_turma),
  FOREIGN KEY (id_aluno) REFERENCES aluno(id_aluno),
  FOREIGN KEY (id_turma) REFERENCES turma(id_turma)
);

CREATE TABLE pagamento (
  id_pagamento INT AUTO_INCREMENT PRIMARY KEY,
  id_matricula INT NOT NULL,
  data_vencimento DATE NOT NULL,
  data_pagamento DATE NULL,           -- NULL = ainda não pago
  valor DECIMAL(8,2) NOT NULL,
  forma_pagamento VARCHAR(20) NOT NULL,
  FOREIGN KEY (id_matricula) REFERENCES matricula(id_matricula)
);


INSERT INTO cidade (id_cidade, nome, uf) VALUES
(1, 'São Paulo', 'SP'),
(2, 'Guarulhos', 'SP'),
(3, 'Osasco', 'SP'),
(4, 'Santo André', 'SP'),
(5, 'Rio de Janeiro', 'RJ');

INSERT INTO aluno (id_aluno, nome, cpf, email, data_nascimento, data_cadastro, id_cidade) VALUES
(1, 'Ana Souza',     '11122233344', 'ana.souza@email.com',     '2000-03-15', '2026-01-10', 1),
(2, 'Bruno Lima',    '22233344455', 'bruno.lima@email.com',    '1995-07-22', '2026-01-15', 2),
(3, 'Carla Mendes',  '33344455566', 'carla.mendes@email.com',  '2002-11-05', '2026-02-01', 1),
(4, 'Diego Martins', '44455566677', 'diego.martins@email.com', '1988-01-30', '2026-02-10', 3),
(5, 'Marina Alves',  '55566677788', 'marina.alves@email.com',  '1999-09-12', '2026-03-05', 4),
(6, 'Mateus Rocha',  '66677788899', 'mateus.rocha@email.com',  '2004-05-20', '2026-03-12', 5);

INSERT INTO telefone_aluno (id_telefone, id_aluno, numero, tipo) VALUES
(1, 1, '11987650001', 'celular'),
(2, 1, '1130000001',  'residencial'),
(3, 2, '11987650002', 'celular'),
(4, 3, '11987650003', 'celular'),
(5, 4, '11987650004', 'celular');

INSERT INTO professor (id_professor, nome, email, data_contratacao) VALUES
(1, 'Helen Carter',   'helen.carter@englishway.com',   '2020-02-01'),
(2, 'John Smith',     'john.smith@englishway.com',     '2019-08-15'),
(3, 'Patricia Gomes', 'patricia.gomes@englishway.com', '2021-05-10'),
(4, 'Rafael Costa',   'rafael.costa@englishway.com',   '2022-03-01'),
(5, 'Sofia Nunes',    'sofia.nunes@englishway.com',    '2023-01-20');

INSERT INTO certificacao_professor (id_certificacao, id_professor, certificacao) VALUES
(1, 1, 'CELTA'),
(2, 1, 'TOEFL'),
(3, 2, 'Cambridge CAE'),
(4, 3, 'IELTS'),
(5, 4, 'TOEFL'),
(6, 5, 'CELTA');

INSERT INTO disponibilidade_professor (id_disponibilidade, id_professor, dia_semana) VALUES
(1, 1, 'Segunda'),
(2, 1, 'Quarta'),
(3, 2, 'Terça'),
(4, 3, 'Quinta'),
(5, 4, 'Sexta'),
(6, 5, 'Sábado');

INSERT INTO nivel (id_nivel, nome, descricao) VALUES
(1, 'Beginner',           'Nível A1 - iniciante'),
(2, 'Elementary',         'Nível A2 - básico'),
(3, 'Intermediate',       'Nível B1 - intermediário'),
(4, 'Upper-Intermediate', 'Nível B2 - intermediário avançado'),
(5, 'Advanced',           'Nível C1 - avançado');

INSERT INTO curso (id_curso, nome, carga_horaria, valor_mensalidade, id_nivel) VALUES
(1, 'English Basics',        60, 250.00, 1),
(2, 'English Elementary',    60, 270.00, 2),
(3, 'English Intermediate',  80, 320.00, 3),
(4, 'Business English',      80, 400.00, 4),
(5, 'Conversation Advanced', 60, 380.00, 5);

INSERT INTO sala (id_sala, nome, capacidade) VALUES
(1, 'Sala 101', 15),
(2, 'Sala 102', 12),
(3, 'Sala 201', 20),
(4, 'Sala 202', 10),
(5, 'Sala 301', 8);

INSERT INTO turma (id_turma, id_curso, id_professor, id_sala, dia_semana, horario_inicio, horario_fim, data_inicio, data_fim) VALUES
(1, 1, 1, 1, 'Segunda', '19:00:00', '20:30:00', '2026-02-02', '2026-07-30'),
(2, 2, 2, 2, 'Terça',   '19:00:00', '20:30:00', '2026-02-03', '2026-07-31'),
(3, 3, 3, 3, 'Quinta',  '18:00:00', '19:30:00', '2026-02-05', '2026-07-31'),
(4, 4, 4, 4, 'Sexta',   '19:00:00', '21:00:00', '2026-03-06', '2026-08-28'),
(5, 5, 5, 5, 'Sábado',  '09:00:00', '10:30:00', '2026-03-07', '2026-08-29');

INSERT INTO matricula (id_matricula, id_aluno, id_turma, data_matricula, status) VALUES
(1, 1, 1, '2026-01-12', 'Ativa'),
(2, 2, 3, '2026-01-20', 'Ativa'),
(3, 3, 2, '2026-02-02', 'Ativa'),
(4, 4, 4, '2026-02-15', 'Trancada'),
(5, 5, 1, '2026-03-06', 'Ativa'),
(6, 1, 5, '2026-03-10', 'Ativa'),
(7, 6, 2, '2026-03-14', 'Ativa'),
(8, 2, 4, '2026-03-20', 'Cancelada');

INSERT INTO pagamento (id_pagamento, id_matricula, data_vencimento, data_pagamento, valor, forma_pagamento) VALUES
(1,  1, '2026-02-10', '2026-02-09', 250.00, 'Pix'),
(2,  1, '2026-03-10', '2026-03-10', 250.00, 'Cartão'),
(3,  2, '2026-02-10', '2026-02-08', 320.00, 'Boleto'),
(4,  2, '2026-03-10', NULL,         320.00, 'Boleto'),
(5,  3, '2026-03-10', '2026-03-10', 270.00, 'Pix'),
(6,  4, '2026-03-10', '2026-03-05', 400.00, 'Cartão'),
(7,  5, '2026-04-10', '2026-04-09', 250.00, 'Pix'),
(8,  6, '2026-04-10', NULL,         380.00, 'Boleto'),
(9,  7, '2026-04-10', '2026-04-10', 270.00, 'Cartão'),
(10, 1, '2026-04-10', '2026-04-10', 250.00, 'Pix');


-- 1) INNER JOIN + ORDER BY
-- Contexto: a secretaria quer a lista de alunos com a cidade onde moram.
SELECT a.nome AS aluno, c.nome AS cidade, c.uf
FROM aluno a
INNER JOIN cidade c ON c.id_cidade = a.id_cidade
ORDER BY a.nome;
-- Resposta:
-- Ana Souza | São Paulo | SP
-- Bruno Lima | Guarulhos | SP
-- Carla Mendes | São Paulo | SP
-- Diego Martins | Osasco | SP
-- Marina Alves | Santo André | SP
-- Mateus Rocha | Rio de Janeiro | RJ

-- 2) WHERE + ORDER BY
-- Contexto: a direção quer ver os cursos com mensalidade acima de R$ 300, do mais caro ao mais barato.
SELECT nome, valor_mensalidade
FROM curso
WHERE valor_mensalidade > 300
ORDER BY valor_mensalidade DESC;
-- Resposta:
-- Business English | 400.00
-- Conversation Advanced | 380.00
-- English Intermediate | 320.00

-- 3) LIKE
-- Contexto: buscar alunos cujo nome começa com "Ma" (busca na recepção).
SELECT id_aluno, nome, email
FROM aluno
WHERE nome LIKE 'Ma%';
-- Resposta:
-- 5 | Marina Alves | marina.alves@email.com
-- 6 | Mateus Rocha | mateus.rocha@email.com

-- 4) BETWEEN
-- Contexto: o financeiro quer os pagamentos com vencimento em março de 2026.
SELECT id_pagamento, data_vencimento, valor
FROM pagamento
WHERE data_vencimento BETWEEN '2026-03-01' AND '2026-03-31'
ORDER BY id_pagamento;
-- Resposta:
-- 2 | 2026-03-10 | 250.00
-- 4 | 2026-03-10 | 320.00
-- 5 | 2026-03-10 | 270.00
-- 6 | 2026-03-10 | 400.00

-- 5) SUM
-- Contexto: quanto a escola já recebeu em mensalidades (pagamentos com data de pagamento preenchida)?
SELECT SUM(valor) AS total_recebido
FROM pagamento
WHERE data_pagamento IS NOT NULL;
-- Resposta:
-- 2260.00

-- 6) INNER JOIN (3 tabelas) + COUNT + GROUP BY + ORDER BY
-- Contexto: quantas matrículas cada curso possui?
SELECT c.nome AS curso, COUNT(m.id_matricula) AS total_matriculas
FROM matricula m
INNER JOIN turma t ON t.id_turma = m.id_turma
INNER JOIN curso c ON c.id_curso = t.id_curso
GROUP BY c.nome
ORDER BY total_matriculas DESC, c.nome;
-- Resposta:
-- Business English | 2
-- English Basics | 2
-- English Elementary | 2
-- Conversation Advanced | 1
-- English Intermediate | 1

-- 7) GROUP BY + HAVING
-- Contexto: quais alunos estão matriculados em mais de uma turma?
SELECT a.nome AS aluno, COUNT(*) AS total_matriculas
FROM aluno a
INNER JOIN matricula m ON m.id_aluno = a.id_aluno
GROUP BY a.id_aluno, a.nome
HAVING COUNT(*) > 1
ORDER BY a.nome;
-- Resposta:
-- Ana Souza | 2
-- Bruno Lima | 2

-- 8) INNER JOIN (4 tabelas)
-- Contexto: grade de horários, com curso, professor, sala, dia e horário de cada turma.
SELECT c.nome AS curso, p.nome AS professor, s.nome AS sala, t.dia_semana, t.horario_inicio
FROM turma t
INNER JOIN curso c ON c.id_curso = t.id_curso
INNER JOIN professor p ON p.id_professor = t.id_professor
INNER JOIN sala s ON s.id_sala = t.id_sala
ORDER BY t.id_turma;
-- Resposta:
-- English Basics | Helen Carter | Sala 101 | Segunda | 19:00:00
-- English Elementary | John Smith | Sala 102 | Terça | 19:00:00
-- English Intermediate | Patricia Gomes | Sala 201 | Quinta | 18:00:00
-- Business English | Rafael Costa | Sala 202 | Sexta | 19:00:00
-- Conversation Advanced | Sofia Nunes | Sala 301 | Sábado | 09:00:00

-- 9) LEFT JOIN + IS NULL
-- Contexto: quais matrículas nunca tiveram nenhum pagamento registrado?
SELECT a.nome AS aluno, c.nome AS curso, m.status
FROM matricula m
INNER JOIN aluno a ON a.id_aluno = m.id_aluno
INNER JOIN turma t ON t.id_turma = m.id_turma
INNER JOIN curso c ON c.id_curso = t.id_curso
LEFT JOIN pagamento p ON p.id_matricula = m.id_matricula
WHERE p.id_pagamento IS NULL;
-- Resposta:
-- Bruno Lima | Business English | Cancelada

-- 10) AVG, MAX e MIN
-- Contexto: panorama de preços dos cursos (média, maior e menor mensalidade).
SELECT ROUND(AVG(valor_mensalidade), 2) AS media,
       MAX(valor_mensalidade) AS maior,
       MIN(valor_mensalidade) AS menor
FROM curso;
-- Resposta:
-- 324.00 | 400.00 | 250.00

-- 11) INNER JOIN (5 tabelas) + WHERE IS NULL + ORDER BY
-- Contexto: lista de cobrança, com alunos que têm mensalidade em aberto.
SELECT a.nome AS aluno, c.nome AS curso, p.data_vencimento, p.valor
FROM pagamento p
INNER JOIN matricula m ON m.id_matricula = p.id_matricula
INNER JOIN aluno a ON a.id_aluno = m.id_aluno
INNER JOIN turma t ON t.id_turma = m.id_turma
INNER JOIN curso c ON c.id_curso = t.id_curso
WHERE p.data_pagamento IS NULL
ORDER BY p.data_vencimento;
-- Resposta:
-- Bruno Lima | English Intermediate | 2026-03-10 | 320.00
-- Ana Souza | Conversation Advanced | 2026-04-10 | 380.00

-- 12) SUM + COUNT + GROUP BY
-- Contexto: qual forma de pagamento rende mais para a escola?
SELECT forma_pagamento, COUNT(*) AS quantidade, SUM(valor) AS total
FROM pagamento
WHERE data_pagamento IS NOT NULL
GROUP BY forma_pagamento
ORDER BY total DESC;
-- Resposta:
-- Pix | 4 | 1020.00
-- Cartão | 3 | 920.00
-- Boleto | 1 | 320.00

-- 13) INNER JOIN + COUNT + GROUP BY
-- Contexto: quantas certificações internacionais cada professor possui?
SELECT p.nome AS professor, COUNT(cp.id_certificacao) AS total_certificacoes
FROM professor p
INNER JOIN certificacao_professor cp ON cp.id_professor = p.id_professor
GROUP BY p.id_professor, p.nome
ORDER BY total_certificacoes DESC, p.nome;
-- Resposta:
-- Helen Carter | 2
-- John Smith | 1
-- Patricia Gomes | 1
-- Rafael Costa | 1
-- Sofia Nunes | 1

-- 14) INNER JOIN (4 tabelas) + SUM + GROUP BY
-- Contexto: quanto cada curso já gerou de receita (somente pagamentos efetivados)?
SELECT c.nome AS curso, SUM(p.valor) AS receita
FROM pagamento p
INNER JOIN matricula m ON m.id_matricula = p.id_matricula
INNER JOIN turma t ON t.id_turma = m.id_turma
INNER JOIN curso c ON c.id_curso = t.id_curso
WHERE p.data_pagamento IS NOT NULL
GROUP BY c.nome
ORDER BY receita DESC;
-- Resposta:
-- English Basics | 1000.00
-- English Elementary | 540.00
-- Business English | 400.00
-- English Intermediate | 320.00

-- 15) COUNT + GROUP BY
-- Contexto: situação geral das matrículas (ativas, trancadas e canceladas).
SELECT status, COUNT(*) AS quantidade
FROM matricula
GROUP BY status
ORDER BY quantidade DESC, status;
