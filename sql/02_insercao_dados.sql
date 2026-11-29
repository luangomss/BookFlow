
-- BOOKFLOW: INSERÇÃO DE 500 REGISTROS EM CADA TABELA

-- 1. LEITOR
INSERT INTO leitor (nome, cpf, data_nascimento, email, rua, numero, bairro, cidade, estado, cep)
SELECT
    'Leitor ' || i,
    LPAD(i::TEXT, 11, '0'),
    DATE '1980-01-01' + i,
    'leitor' || i || '@bookflow.com',
    'Rua das Flores',
    i::TEXT,
    'Centro',
    'Jaboticabal',
    'SP',
    LPAD(i::TEXT, 8, '0')
FROM generate_series(1, 500) AS s(i);

-- 2. FUNCIONARIO
INSERT INTO funcionario (nome, cpf, email, cargo)
SELECT
    'Funcionario ' || i,
    LPAD(i::TEXT, 11, '0'),
    'funcionario' || i || '@bookflow.com',
    'Atendente'
FROM generate_series(1, 500) AS s(i);

-- 3. EDITORA
INSERT INTO editora (nome, cnpj)
SELECT
    'Editora ' || i,
    LPAD(i::TEXT, 14, '0')
FROM generate_series(1, 500) AS s(i);

-- 4. CATEGORIA
INSERT INTO categoria (nome, descricao)
SELECT
    'Categoria ' || i,
    'Descricao da categoria ' || i
FROM generate_series(1, 500) AS s(i);

-- 5. AUTOR
INSERT INTO autor (nome, nacionalidade, data_nascimento)
SELECT
    'Autor ' || i,
    'Brasileira',
    DATE '1950-01-01' + i
FROM generate_series(1, 500) AS s(i);

-- 6. CARTEIRINHA
INSERT INTO carteirinha (numero, data_emissao, validade, id_leitor)
SELECT
    'CARD-' || LPAD(i::TEXT, 5, '0'),
    DATE '2026-01-01',
    DATE '2027-01-01',
    i
FROM generate_series(1, 500) AS s(i);

-- 7. LEITOR_TELEFONE
INSERT INTO leitor_telefone (telefone, tipo, id_leitor)
SELECT
    '119' || LPAD(i::TEXT, 8, '0'),
    'Celular',
    i
FROM generate_series(1, 500) AS s(i);

-- 8. LIVRO
INSERT INTO livro (titulo, isbn, ano_publicacao, id_editora, id_categoria)
SELECT
    'Livro ' || i,
    'ISBN-' || LPAD(i::TEXT, 10, '0'),
    (1500 + (i % 526))::SMALLINT,
    i,
    i
FROM generate_series(1, 500) AS s(i);

-- 9. EXEMPLAR
INSERT INTO exemplar (codigo_tombo, data_aquisicao, id_livro)
SELECT
    'TOMBO-' || LPAD(i::TEXT, 5, '0'),
    DATE '2025-01-01' + i,
    i
FROM generate_series(1, 500) AS s(i);

-- 10. LIVRO_AUTOR
INSERT INTO livro_autor (id_livro, id_autor)
SELECT i, i
FROM generate_series(1, 500) AS s(i);

-- 11. EMPRESTIMO
INSERT INTO emprestimo (
    data_emprestimo,
    data_prevista_devolucao,
    data_devolucao,
    id_leitor,
    id_exemplar,
    id_funcionario
)
SELECT
    DATE '2024-01-01' + i,
    DATE '2024-01-01' + i + 14,
    DATE '2024-01-01' + i + 14,
    i,
    i,
    i
FROM generate_series(1, 500) AS s(i);
