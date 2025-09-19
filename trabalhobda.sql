CREATE schema biblioteca;

CREATE TABLE alunos (
    id_aluno INTEGER PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    matricula VARCHAR(20) UNIQUE NOT NULL,
    ativo BOOLEAN DEFAULT TRUE,
    criado_em TIMESTAMP DEFAULT NOW()
);

CREATE TABLE autores (
    id_autor INT PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    nacionalidade VARCHAR(120)
);

CREATE TABLE livros (
    id_livro INT PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    ano_publicacao SMALLINT CHECK (ano_publicacao >= 1500),
    editora VARCHAR(120),
    classificacao_cdd VARCHAR(20)
);

CREATE TABLE livros_autores (
    id_livro INT REFERENCES livros(id_livro),
    id_autor INT REFERENCES autores(id_autor),
    PRIMARY KEY(id_livro, id_autor)
);

CREATE TABLE exemplares (
    id_exemplar INT PRIMARY KEY,
    id_livro INT REFERENCES livros(id_livro),
    codigo_barras VARCHAR(40) UNIQUE NOT NULL,
    situacao VARCHAR(20) DEFAULT 'disponível'
);

CREATE TABLE emprestimos (
    id_emprestimo INT PRIMARY KEY,
    id_exemplar INT REFERENCES exemplares(id_exemplar),
    id_aluno INT REFERENCES alunos(id_aluno),
    data_emprestimo DATE DEFAULT CURRENT_DATE,
    data_prevista_devolucao DATE NOT NULL,
    multa_total NUMERIC(10,2) DEFAULT 0
);
INSERT INTO alunos (id_aluno, nome, email, matricula, ativo, criado_em) VALUES
(1, 'Rayane', 'ray@hotmail.com', '57ju84', true, '2025-09-04'),
(2, 'Heloisa', 'helo@hotmail.com', '6h93j2', true, '2025-02-02'),
(3, 'Carlos', 'carloa#@hotmail.com', '83p3v2', true, '2024-02-01'),
(4, 'Fernanda Oliveira', 'fernanda.oli@email.com', '9k2h4f', TRUE, '2025-04-10'),
(5, 'João Pedro', 'joao.pedro@email.com', '7g8h2j', TRUE, '2025-05-12'),
(6, 'Ana Beatriz', 'ana.b@email.com', '3f9k2l', TRUE, '2025-06-18');

INSERT INTO autores (id_autor, nome, nacionalidade) VALUES
(1, 'Brittainy', 'Australiana'),
(2, 'Lauren', 'Argentina'),
(3, 'Rafael', 'Brasileiro'),
(4, 'Lauren', 'Argentina'),
(5, 'Won-pyung Sohn', 'Coreia do Sul'),
(6, 'Rick Riordan', 'Americano'),
(7, 'Machado de Assis', 'Brasileiro'),
(8, 'J.K. Rowling', 'Britânica');

INSERT INTO livros (id_livro, titulo, ano_publicacao, editora, classificacao_cdd) VALUES
(1, 'Amêndoas', 2023, 'Rocco', '12'),
(2, 'Silêncio das Águas', 2017, 'Record', '16'),
(3, 'O Mar de Monstros', 2006, 'Intríseca', '12'),
(4, 'Puro Impulso', 2024, 'Intríseca', '18'),
(5, 'O Impulso', 2023, 'Rocco', '14'),
(6, 'Percy Jackson e o Ladrão de Raios', 2005, 'Intrínseca', '12'),
(7, 'Dom Casmurro', 1899, 'Nova Fronteira', '85'),
(8, 'Harry Potter e a Pedra Filosofal', 1997, 'Rocco', '12');

INSERT INTO livros_autores (id_livro, id_autor) VALUES
(1, 2),
(2, 1),
(6, 6),
(7, 7),
(8, 8);

INSERT INTO exemplares (id_exemplar, id_livro, codigo_barras, situacao) VALUES
(1, 1, '5638', 'disponível'),
(2, 2, '4356', 'disponível'),
(3, 3, '5363', 'disponível'),
(4, 4, '8765', 'disponível'),
(5, 5, '8430', 'disponível'),
(6, 6, 'EX006', 'disponível'),
(7, 7, 'EX007', 'disponível'),
(8, 8, 'EX008', 'disponível');

INSERT INTO emprestimos (id_emprestimo, id_exemplar, id_aluno, data_emprestimo, data_prevista_devolucao, multa_total) VALUES
(1, 1, 1, '2025-05-03', '2025-05-10', 6.00),
(2, 2, 2, '2024-04-13', '2024-04-20', 6.00),
(3, 6, 3, '2025-09-05', '2025-09-12', 0.00),
(4, 7, 4, '2025-09-06', '2025-09-13', 0.00);

UPDATE exemplares
SET situacao = 'emprestado'
WHERE id_exemplar IN (1, 2,6,7);

SELECT 
    l.titulo AS "Título do Livro",
    a.nome AS "Autor"
FROM 
    livros l
JOIN 
    livros_autores la ON l.id_livro = la.id_livro
JOIN 
    autores a ON la.id_autor = a.id_autor
ORDER BY 
    l.titulo, a.nome;
	
SELECT 
    emp.id_emprestimo,
    l.titulo AS "Título do Livro",
    e.id_exemplar,
    a.nome AS "Nome do Aluno",
    emp.data_emprestimo,
    emp.data_prevista_devolucao,
    emp.multa_total
FROM 
    emprestimos emp
JOIN 
    exemplares e ON emp.id_exemplar = e.id_exemplar
JOIN 
    livros l ON e.id_livro = l.id_livro
JOIN 
    alunos a ON emp.id_aluno = a.id_aluno
WHERE 
    e.situacao = 'emprestado'
ORDER BY 
    emp.data_prevista_devolucao;

SELECT 
    a.nome AS "Nome do Aluno",
    COUNT(emp.id_emprestimo) AS "Empréstimos em Aberto"
FROM 
    alunos a
JOIN 
    emprestimos emp ON a.id_aluno = emp.id_aluno
JOIN 
    exemplares e ON emp.id_exemplar = e.id_exemplar
WHERE 
    e.situacao = 'emprestado'
GROUP BY 
    a.nome
ORDER BY 
    COUNT(emp.id_emprestimo) DESC;

UPDATE alunos
SET email = 'carlosdenk@email.com'
WHERE id_aluno = 3;
/* para dar erro (parte 12.1)
DELETE FROM autores
WHERE id_autor = 2;
*/
DELETE FROM autores
WHERE id_autor = 3;

SELECT * FROM alunos
WHERE ativo = FALSE
AND id_aluno NOT IN (
    SELECT DISTINCT id_aluno FROM emprestimos
);

DELETE FROM alunos
WHERE ativo = FALSE
AND id_aluno NOT IN (
    SELECT DISTINCT id_aluno FROM emprestimos
);

SELECT * from alunos;
SELECT * from autores;
SELECT * from livros;
select * from livros_autores;
select * from exemplares;
select * from emprestimos;