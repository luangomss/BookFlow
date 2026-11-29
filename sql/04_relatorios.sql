
-- RELATORIO 1: LIVROS, EDITORAS E CATEGORIAS
SELECT
    livro.titulo,
    editora.nome AS editora,
    categoria.nome AS categoria
FROM livro
INNER JOIN editora
    ON livro.id_editora = editora.id_editora
INNER JOIN categoria
    ON livro.id_categoria = categoria.id_categoria
ORDER BY livro.titulo;


-- RELATORIO 2: QUANTIDADE DE EMPRESTIMOS POR LEITOR
SELECT
    leitor.nome AS leitor,
    COUNT(emprestimo.id_emprestimo) AS total_emprestimos
FROM leitor
LEFT JOIN emprestimo
    ON leitor.id_leitor = emprestimo.id_leitor
GROUP BY leitor.id_leitor, leitor.nome
ORDER BY total_emprestimos DESC;


-- RELATORIO 3: HISTORICO DE EMPRESTIMOS
SELECT
    leitor.nome AS leitor,
    livro.titulo AS livro,
    emprestimo.data_emprestimo,
    emprestimo.data_prevista_devolucao,
    emprestimo.data_devolucao
FROM emprestimo
INNER JOIN leitor
    ON emprestimo.id_leitor = leitor.id_leitor
INNER JOIN exemplar
    ON emprestimo.id_exemplar = exemplar.id_exemplar
INNER JOIN livro
    ON exemplar.id_livro = livro.id_livro
WHERE emprestimo.data_devolucao IS NOT NULL
ORDER BY emprestimo.data_emprestimo DESC;


-- RELATORIO 4: QUANTIDADE DE LIVROS POR CATEGORIA
SELECT
    categoria.nome AS categoria,
    COUNT(livro.id_livro) AS total_livros
FROM categoria
LEFT JOIN livro
    ON categoria.id_categoria = livro.id_categoria
GROUP BY categoria.id_categoria, categoria.nome
ORDER BY total_livros DESC;


-- RELATORIO 5: EMPRESTIMOS EM ATRASO
SELECT
    leitor.nome AS leitor,
    livro.titulo AS livro,
    emprestimo.data_prevista_devolucao
FROM emprestimo
INNER JOIN leitor
    ON emprestimo.id_leitor = leitor.id_leitor
INNER JOIN exemplar
    ON emprestimo.id_exemplar = exemplar.id_exemplar
INNER JOIN livro
    ON exemplar.id_livro = livro.id_livro
WHERE emprestimo.data_devolucao IS NULL
AND emprestimo.data_prevista_devolucao < CURRENT_DATE
ORDER BY emprestimo.data_prevista_devolucao;


-- RELATORIO 6: LIVROS E SEUS AUTORES
SELECT
    livro.titulo AS livro,
    autor.nome AS autor
FROM livro
INNER JOIN livro_autor
    ON livro.id_livro = livro_autor.id_livro
INNER JOIN autor
    ON livro_autor.id_autor = autor.id_autor
ORDER BY autor.nome;


-- RELATORIO 7: EMPRESTIMOS POR FUNCIONARIO
SELECT
    funcionario.nome AS funcionario,
    funcionario.cargo,
    COUNT(emprestimo.id_emprestimo) AS total_emprestimos
FROM funcionario
LEFT JOIN emprestimo
    ON funcionario.id_funcionario = emprestimo.id_funcionario
GROUP BY funcionario.id_funcionario, funcionario.nome, funcionario.cargo
ORDER BY total_emprestimos DESC;


-- RELATORIO 8: LEITORES POR CIDADE
SELECT
    cidade,
    COUNT(id_leitor) AS total_leitores
FROM leitor
GROUP BY cidade
ORDER BY total_leitores DESC;


-- RELATORIO 9: EXEMPLARES POR LIVRO
SELECT
    livro.titulo AS livro,
    COUNT(exemplar.id_exemplar) AS total_exemplares
FROM livro
LEFT JOIN exemplar
    ON livro.id_livro = exemplar.id_livro
GROUP BY livro.id_livro, livro.titulo
ORDER BY total_exemplares DESC;


-- RELATORIO 10: SITUACAO DOS EMPRESTIMOS
SELECT
    CASE
        WHEN data_devolucao IS NULL THEN 'Em andamento'
        ELSE 'Devolvido'
    END AS situacao,
    COUNT(*) AS total
FROM emprestimo
GROUP BY situacao
ORDER BY total DESC;
