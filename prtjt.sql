-- COMANDOS DDL: LINGUAGEM DE DEFINIÇÃO DE DADOS
/*
    CREATE: CRIAR
    ALTER: ALTERAR/MODIFICAR
    DROP: EXCLUIR


    constraints: PRIMARY KEY, NOT NULL, DEFAULT, UNIQUE
*/

-- Tabela para representar um aluno
CREATE TABLE tbl_aluno(
    id_aluno SERIAL PRIMARY KEY,
    nome VARCHAR(15) NOT NULL,
    sobrenome VARCHAR(45) NOT NULL,
    idade INT NOT NULL,
    telefone VARCHAR(11) NOT NULL,
    cpf VARCHAR(11) NOT NULL,
    data_nasc DATE NOT NULL,
    criado_em DATE DEFAULT CURRENT_DATE
)
-- Tabela para representar o professor

CREATE TABLE tbl_professor(
    id_professor SERIAL PRIMARY KEY,
    nome VARCHAR(15) NOT NULL,
    sobrenome VARCHAR(45) NOT NULL,
    telefone VARCHAR(11) NOT NULL,
    cpf VARCHAR(11) NOT NULL,
    data_nasc DATE NOT NULL,
    criado_em DATE DEFAULT CURRENT_DATE,
    salario DECIMAL(10, 2) NOT NULL
)

-- Alterar as tabelas adicionando UNIQUE para as colunas cpf.
ALTER TABLE tbl_aluno ADD CONSTRAINT tbl_aluno_uniqueCpf
UNIQUE (cpf);

ALTER TABLE tbl_professor ADD CONSTRAINT tbl_professor_uniqueCpf
UNIQUE (cpf);

-- Tabela para representar um curso
CREATE TABLE tbl_curso(
    id_curso SERIAL PRIMARY KEY,
    nome VARCHAR(45) NOT NULL,
    descricao TEXT DEFAULT 'Sem informações adicionais',
    carga_horaria INT NOT NULL,
    criado_em DATE DEFAULT CURRENT_DATE
);


/*
    COMANDOS DML: LINGUAGEM DE MANIPULAÇÃO DE DADOS

    INSERT INTO: Cadastrar instâncias de dados nas tabelas
    UPDATE SET: Atualizar os dados
    DELETE FROM: Excluir os dados
*/


CREATE DATABASE biblioteca_escolar;
USE biblioteca_escolar;

-- TABELA AUTORES
CREATE TABLE autores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    nacionalidade VARCHAR(50)
);

-- TABELA LIVROS
CREATE TABLE livros (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    ano_publicacao INT,
    genero VARCHAR(50),
    fk_autor INT,
    FOREIGN KEY (fk_autor) REFERENCES autores(id)
);

-- TABELA ALUNOS
CREATE TABLE alunos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    curso VARCHAR(100),
    matricula VARCHAR(20) UNIQUE
);

-- TABELA EMPRÉSTIMOS
CREATE TABLE emprestimos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fk_aluno INT,
    fk_livro INT,
    data_emprestimo DATE,
    data_devolucao DATE,
    FOREIGN KEY (fk_aluno) REFERENCES alunos(id),
    FOREIGN KEY (fk_livro) REFERENCES livros(id)
);


-- AUTORES
INSERT INTO autores (nome, nacionalidade) VALUES
('Machado de Assis', 'Brasileiro'),
('J.K. Rowling', 'Britânica'),
('George Orwell', 'Britânico');

-- LIVROS
INSERT INTO livros (titulo, ano_publicacao, genero, fk_autor) VALUES
('Dom Casmurro', 1899, 'Romance', 1),
('Harry Potter e a Pedra Filosofal', 1997, 'Fantasia', 2),
('1984', 1949, 'Distopia', 3);

-- ALUNOS
INSERT INTO alunos (nome, curso, matricula) VALUES
('João Silva', 'Informática', 'A001'),
('Maria Santos', 'Administração', 'A002'),
('Lucas Pereira', 'Enfermagem', 'A003');

-- EMPRÉSTIMOS
INSERT INTO emprestimos (fk_aluno, fk_livro, data_emprestimo, data_devolucao) VALUES
(1, 2, '2025-12-01', '2025-12-08'),
(2, 1, '2025-12-02', '2025-12-09'),
(3, 3, '2025-12-03', '2025-12-10');






