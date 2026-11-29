
-- CRUD: INSERT
INSERT INTO leitor (
    nome,
    cpf,
    data_nascimento,
    email,
    cidade,
    estado
)
VALUES (
    'Leitor de Teste',
    '99999999999',
    '2000-05-15',
    'crud.teste@bookflow.com',
    'Jaboticabal',
    'SP'
);

-- CRUD: SELECT
SELECT *
FROM leitor
WHERE email = 'crud.teste@bookflow.com';

-- CRUD: UPDATE
UPDATE leitor
SET cidade = 'São Paulo'
WHERE email = 'crud.teste@bookflow.com';

-- CRUD: DELETE
DELETE FROM leitor
WHERE email = 'crud.teste@bookflow.com';
