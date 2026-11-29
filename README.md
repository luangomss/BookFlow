# BOOKFLOW — Sistema de Gerenciamento de Biblioteca

## Apresentação do Projeto

O BookFlow é um projeto acadêmico desenvolvido na disciplina de Banco de Dados, com o objetivo de representar um sistema de gerenciamento de biblioteca por meio de um banco de dados relacional.

O sistema foi planejado para organizar informações de leitores, funcionários, livros, exemplares, autores, editoras, categorias, carteirinhas e empréstimos.

A proposta é centralizar essas informações em um único banco de dados, permitindo cadastrar, consultar, atualizar e excluir registros, além de gerar relatórios para auxiliar na administração da biblioteca.

**Tecnologias utilizadas:**
- PostgreSQL.
- Supabase.
- SQL.
- Visual Studio Code.

---

# 1. Cenário

## 1.1 Descrição do cenário

O BookFlow representa uma biblioteca fictícia que necessita de um sistema informatizado para controlar suas atividades e organizar suas informações.

A biblioteca precisa administrar os cadastros dos leitores, controlar os livros disponíveis, registrar os empréstimos e acompanhar as devoluções dos exemplares.

Com o aumento da quantidade de leitores e livros, torna-se necessário utilizar um banco de dados que permita armazenar e relacionar todas essas informações de maneira organizada.

## 1.2 Problema identificado

A biblioteca apresenta dificuldades relacionadas à organização e ao controle das informações, principalmente:

- Cadastro e identificação dos leitores.
- Organização dos livros e exemplares físicos.
- Controle dos autores e editoras.
- Classificação dos livros por categorias.
- Registro dos empréstimos realizados.
- Acompanhamento das datas de devolução.
- Identificação dos funcionários responsáveis pelos empréstimos.
- Consulta ao histórico de movimentações.

O controle manual dessas informações pode ocasionar registros duplicados, dificuldades de localização e falhas no acompanhamento dos empréstimos.

## 1.3 Solução proposta

A solução consiste no desenvolvimento do BookFlow, um banco de dados relacional capaz de armazenar e relacionar as informações necessárias para o funcionamento da biblioteca.

O sistema permite:

- Cadastrar leitores e seus dados pessoais.
- Registrar telefones e carteirinhas.
- Cadastrar funcionários.
- Cadastrar livros, autores, editoras e categorias.
- Controlar os exemplares físicos.
- Registrar empréstimos e devoluções.
- Consultar o histórico de empréstimos.
- Gerar relatórios sobre as informações cadastradas.

## 1.4 Regras de negócio

Foram estabelecidas as seguintes regras:

1. Cada leitor possui um identificador único.
2. Cada leitor pode possuir uma carteirinha.
3. Um leitor pode possuir mais de um telefone.
4. Cada livro está associado a uma editora e a uma categoria principal.
5. Um livro pode possuir vários exemplares físicos.
6. Um livro pode possuir vários autores.
7. Um autor pode participar da publicação de vários livros.
8. Um leitor pode realizar vários empréstimos.
9. Cada empréstimo está relacionado a um leitor, um exemplar e um funcionário.
10. Um exemplar pode possuir apenas um empréstimo ativo por vez.
11. O período padrão de empréstimo é de 14 dias.
12. O limite planejado é de cinco empréstimos simultâneos por leitor.

---

# 2. Modelagem Conceitual

## 2.1 Objetivo

A modelagem conceitual representa a estrutura inicial do banco de dados, identificando as entidades, os atributos e os relacionamentos existentes.

Nessa etapa, o objetivo é compreender quais informações precisam ser armazenadas e como elas se relacionam, sem considerar inicialmente os detalhes técnicos da implementação.

Para representar essa estrutura, foi desenvolvido um Diagrama Entidade-Relacionamento (DER).

## 2.2 Diagrama Entidade-Relacionamento

O diagrama abaixo apresenta a estrutura conceitual do BookFlow.

![Diagrama Entidade-Relacionamento do BookFlow](diagramas/Sistema%20de%20biblioteca%20DER.png)

## 2.3 Explicação das entidades

| Entidade | Descrição |
|---|---|
| LEITOR | Armazena os dados pessoais e de identificação dos usuários da biblioteca. |
| CARTEIRINHA | Representa a identificação do leitor dentro da biblioteca. |
| FUNCIONARIO | Armazena os dados dos funcionários responsáveis pelo atendimento e pelos empréstimos. |
| LIVRO | Representa as obras cadastradas no sistema. |
| EXEMPLAR | Representa cada cópia física de um livro. |
| AUTOR | Armazena os dados dos autores das obras. |
| EDITORA | Representa as empresas responsáveis pela publicação dos livros. |
| CATEGORIA | Organiza os livros conforme sua classificação. |
| EMPRESTIMO | Registra as operações de empréstimo e devolução. |

## 2.4 Explicação dos atributos

Os atributos representam as características armazenadas em cada entidade.

| Tipo de atributo | Aplicação no BookFlow | Explicação |
|---|---|---|
| Simples | Nome, CPF e e-mail | Armazenam informações individuais. |
| Composto | Endereço | É formado por rua, número, bairro, cidade, estado e CEP. |
| Multivalorado | Telefone | Um leitor pode possuir mais de um número de contato. |
| Derivado | Idade | Pode ser calculada utilizando a data de nascimento. |
| Identificador | IDs das entidades | Identifica cada registro de maneira única. |

## 2.5 Explicação dos relacionamentos e cardinalidades

Os relacionamentos demonstram como as entidades estão associadas.

| Relacionamento | Cardinalidade | Explicação |
|---|---|---|
| LEITOR — CARTEIRINHA | 1:1 | Cada carteirinha pertence a um leitor e cada leitor pode possuir uma carteirinha. |
| LEITOR — EMPRESTIMO | 1:N | Um leitor pode realizar vários empréstimos. |
| FUNCIONARIO — EMPRESTIMO | 1:N | Um funcionário pode registrar vários empréstimos. |
| EXEMPLAR — EMPRESTIMO | 1:N | Um exemplar pode participar de vários empréstimos ao longo do tempo. |
| LIVRO — EXEMPLAR | 1:N | Um livro pode possuir vários exemplares físicos. |
| AUTOR — LIVRO | N:N | Um autor pode escrever vários livros e um livro pode possuir vários autores. |
| EDITORA — LIVRO | 1:N | Uma editora pode publicar vários livros. |
| CATEGORIA — LIVRO | 1:N | Uma categoria pode classificar vários livros. |

O modelo conceitual permite visualizar a organização geral do sistema e compreender como as informações da biblioteca estão relacionadas.

---

# 3. Modelagem Lógica

## 3.1 Objetivo

A modelagem lógica transforma o modelo conceitual em uma estrutura relacional, organizando as informações em tabelas.

Nessa etapa, são definidos os campos, os tipos de dados, as chaves primárias e as chaves estrangeiras.

O modelo lógico do BookFlow possui 11 tabelas, responsáveis por armazenar as informações do sistema.

## 3.2 Diagrama do Modelo Lógico

A imagem abaixo apresenta a estrutura das tabelas, seus campos, tipos de dados e relacionamentos.

![Diagrama do Modelo Lógico do BookFlow](diagramas/Modelo%20L%C3%B3gico.png)

## 3.3 Explicação das tabelas

### 1. Tabela LEITOR

Responsável por armazenar os dados pessoais dos leitores cadastrados na biblioteca.

| Campo | Tipo de dado | Chave/Restrição | Descrição |
|---|---|---|---|
| id_leitor | BIGINT | PK | Identificador do leitor. |
| nome | VARCHAR(120) | NOT NULL | Nome completo. |
| cpf | CHAR(11) | UNIQUE | CPF do leitor. |
| data_nascimento | DATE | NOT NULL | Data de nascimento. |
| email | VARCHAR(150) | UNIQUE | E-mail do leitor. |
| rua | VARCHAR(120) | — | Nome da rua. |
| numero | VARCHAR(15) | — | Número do endereço. |
| bairro | VARCHAR(80) | — | Bairro. |
| cidade | VARCHAR(80) | — | Cidade. |
| estado | CHAR(2) | — | Sigla do estado. |
| cep | CHAR(8) | — | Código postal. |

### 2. Tabela CARTEIRINHA

Armazena as informações das carteirinhas dos leitores.

| Campo | Tipo de dado | Chave/Restrição | Descrição |
|---|---|---|---|
| id_carteirinha | BIGINT | PK | Identificador da carteirinha. |
| numero | VARCHAR(30) | UNIQUE | Número da carteirinha. |
| data_emissao | DATE | — | Data de emissão. |
| validade | DATE | — | Data de validade. |
| id_leitor | BIGINT | FK, UNIQUE | Leitor proprietário da carteirinha. |

### 3. Tabela FUNCIONARIO

Armazena os dados dos funcionários responsáveis pelo atendimento e registro dos empréstimos.

| Campo | Tipo de dado | Chave/Restrição | Descrição |
|---|---|---|---|
| id_funcionario | BIGINT | PK | Identificador do funcionário. |
| nome | VARCHAR(120) | — | Nome completo. |
| cpf | CHAR(11) | UNIQUE | CPF do funcionário. |
| email | VARCHAR(150) | UNIQUE | E-mail. |
| cargo | VARCHAR(60) | — | Cargo exercido. |

### 4. Tabela LIVRO

Armazena as informações das obras cadastradas.

| Campo | Tipo de dado | Chave/Restrição | Descrição |
|---|---|---|---|
| id_livro | BIGINT | PK | Identificador do livro. |
| titulo | VARCHAR(200) | — | Título da obra. |
| isbn | VARCHAR(20) | UNIQUE | Código ISBN. |
| ano_publicacao | SMALLINT | — | Ano de publicação. |
| id_editora | BIGINT | FK | Editora responsável. |
| id_categoria | BIGINT | FK | Categoria principal. |

### 5. Tabela EXEMPLAR

Controla individualmente cada cópia física dos livros.

| Campo | Tipo de dado | Chave/Restrição | Descrição |
|---|---|---|---|
| id_exemplar | BIGINT | PK | Identificador do exemplar. |
| codigo_tombo | VARCHAR(30) | UNIQUE | Código de identificação patrimonial. |
| data_aquisicao | DATE | — | Data de aquisição. |
| id_livro | BIGINT | FK | Livro ao qual pertence. |

### 6. Tabela AUTOR

Armazena as informações dos autores das obras.

| Campo | Tipo de dado | Chave/Restrição | Descrição |
|---|---|---|---|
| id_autor | BIGINT | PK | Identificador do autor. |
| nome | VARCHAR(120) | — | Nome do autor. |
| nacionalidade | VARCHAR(60) | — | Nacionalidade. |
| data_nascimento | DATE | — | Data de nascimento. |

### 7. Tabela EDITORA

Armazena as informações das editoras responsáveis pelas publicações.

| Campo | Tipo de dado | Chave/Restrição | Descrição |
|---|---|---|---|
| id_editora | BIGINT | PK | Identificador da editora. |
| nome | VARCHAR(120) | — | Nome da editora. |
| cnpj | CHAR(14) | UNIQUE | CNPJ da empresa. |

### 8. Tabela CATEGORIA

Organiza os livros de acordo com suas classificações.

| Campo | Tipo de dado | Chave/Restrição | Descrição |
|---|---|---|---|
| id_categoria | BIGINT | PK | Identificador da categoria. |
| nome | VARCHAR(80) | UNIQUE | Nome da categoria. |
| descricao | TEXT | — | Descrição da categoria. |

### 9. Tabela LEITOR_TELEFONE

Permite armazenar vários números de telefone para um mesmo leitor.

| Campo | Tipo de dado | Chave/Restrição | Descrição |
|---|---|---|---|
| id_telefone | BIGINT | PK | Identificador do telefone. |
| telefone | VARCHAR(20) | NOT NULL | Número de telefone. |
| tipo | VARCHAR(20) | — | Tipo de telefone. |
| id_leitor | BIGINT | FK | Leitor relacionado. |

### 10. Tabela LIVRO_AUTOR

É a tabela associativa responsável por representar o relacionamento muitos para muitos entre livros e autores.

| Campo | Tipo de dado | Chave/Restrição | Descrição |
|---|---|---|---|
| id_livro | BIGINT | PK, FK | Identifica o livro. |
| id_autor | BIGINT | PK, FK | Identifica o autor. |

A combinação dos dois campos forma uma chave primária composta.

### 11. Tabela EMPRESTIMO

Armazena os registros de empréstimos realizados na biblioteca.

| Campo | Tipo de dado | Chave/Restrição | Descrição |
|---|---|---|---|
| id_emprestimo | BIGINT | PK | Identificador do empréstimo. |
| data_emprestimo | DATE | — | Data do empréstimo. |
| data_prevista_devolucao | DATE | — | Data prevista para devolução. |
| data_devolucao | DATE | NULL permitido | Data efetiva de devolução. |
| id_leitor | BIGINT | FK | Leitor responsável. |
| id_exemplar | BIGINT | FK | Exemplar emprestado. |
| id_funcionario | BIGINT | FK | Funcionário responsável. |

## 3.4 Explicação das chaves

**PK — Primary Key:** chave primária utilizada para identificar cada registro de forma única.

**FK — Foreign Key:** chave estrangeira utilizada para relacionar uma tabela a outra.

**UNIQUE:** restrição que impede a repetição de determinados valores.

**NOT NULL:** determina que o campo deve obrigatoriamente receber um valor.

O modelo lógico organiza os dados em tabelas relacionadas, evitando a repetição desnecessária de informações e facilitando a manutenção do banco de dados.

---

# 4. Modelagem Física

## 4.1 Implementação no Supabase

A modelagem física corresponde à implementação do modelo lógico em um sistema gerenciador de banco de dados.

No projeto BookFlow, foi utilizado o Supabase, que disponibiliza um banco de dados PostgreSQL.

A criação das tabelas foi realizada por meio do SQL Editor, utilizando comandos SQL.

## 4.2 Estrutura implementada

Foram implementadas as 11 tabelas definidas na modelagem lógica:

| Nº | Tabela | Finalidade |
|---|---|---|
| 1 | LEITOR | Cadastro de leitores. |
| 2 | LEITOR_TELEFONE | Telefones dos leitores. |
| 3 | CARTEIRINHA | Identificação dos leitores. |
| 4 | FUNCIONARIO | Cadastro de funcionários. |
| 5 | LIVRO | Cadastro das obras. |
| 6 | EXEMPLAR | Controle das cópias físicas. |
| 7 | AUTOR | Cadastro de autores. |
| 8 | EDITORA | Cadastro de editoras. |
| 9 | CATEGORIA | Classificação dos livros. |
| 10 | LIVRO_AUTOR | Associação entre livros e autores. |
| 11 | EMPRESTIMO | Registro de empréstimos. |

## 4.3 Tipos de dados e restrições

Foram utilizados tipos de dados adequados para cada informação, como BIGINT, VARCHAR, CHAR, DATE, SMALLINT e TEXT.

Também foram utilizadas chaves primárias, chaves estrangeiras, restrições de unicidade e campos obrigatórios para garantir a organização e a integridade dos dados.

## 4.4 Script de criação

O script responsável pela criação das tabelas está disponível em:

`sql/01_criacao_tabelas.sql`

As evidências da implementação estão disponíveis na pasta `prints`.

---

# 5. Dados

## 5.1 Inserção de registros

Após a criação das tabelas, foram inseridos dados de exemplo para testar o funcionamento do banco de dados.

A inserção foi realizada utilizando comandos SQL e a função GENERATE_SERIES do PostgreSQL, permitindo gerar vários registros automaticamente.

## 5.2 Quantidade de registros

Foram inseridos 500 registros em cada uma das 11 tabelas, totalizando 5.500 registros.

| Tabela | Quantidade de registros |
|---|---:|
| LEITOR | 500 |
| LEITOR_TELEFONE | 500 |
| CARTEIRINHA | 500 |
| FUNCIONARIO | 500 |
| LIVRO | 500 |
| EXEMPLAR | 500 |
| AUTOR | 500 |
| EDITORA | 500 |
| CATEGORIA | 500 |
| LIVRO_AUTOR | 500 |
| EMPRESTIMO | 500 |
| **Total** | **5.500** |

## 5.3 Integridade dos dados

A inserção foi realizada respeitando os relacionamentos existentes entre as tabelas.

Por exemplo, os empréstimos são associados a leitores, exemplares e funcionários. Os exemplares pertencem a livros, e os livros estão relacionados a editoras e categorias.

O script de inserção está disponível em:

`sql/02_insercao_dados.sql`

---

# 6. CRUD

## 6.1 Conceito

CRUD representa as quatro operações básicas utilizadas para manipular informações em um banco de dados:

- CREATE/INSERT: inserir registros.
- READ/SELECT: consultar registros.
- UPDATE: atualizar registros.
- DELETE: excluir registros.

No BookFlow, essas operações foram desenvolvidas e testadas utilizando a tabela LEITOR.

## 6.2 INSERT — Inserção

Foi realizado o cadastro de um leitor de teste, contendo nome, CPF, data de nascimento, e-mail e cidade.

O objetivo foi verificar se o banco de dados permitia adicionar novos registros corretamente.

## 6.3 SELECT — Consulta

Foi realizada uma consulta utilizando o e-mail do leitor de teste como condição de pesquisa.

O resultado confirmou que o registro havia sido inserido corretamente.

## 6.4 UPDATE — Atualização

Foi realizada a alteração da cidade do leitor de teste, de Jaboticabal para São Paulo.

Uma nova consulta foi executada para confirmar que a atualização havia sido realizada.

## 6.5 DELETE — Exclusão

Após a realização dos testes anteriores, o leitor de teste foi excluído utilizando seu e-mail como condição.

Uma nova consulta SELECT confirmou que o registro não estava mais presente na tabela.

## 6.6 Script CRUD

Os comandos utilizados estão disponíveis em:

`sql/03_crud.sql`

As capturas de tela das operações estão disponíveis na pasta `prints`.

---

# 7. Relatórios

## 7.1 Objetivo

Os relatórios foram desenvolvidos para demonstrar como as informações armazenadas no banco de dados podem ser consultadas, organizadas e analisadas.

Foram criadas dez consultas SQL utilizando recursos como SELECT, WHERE, ORDER BY, JOIN, GROUP BY, COUNT e CASE.

## 7.2 Relatórios desenvolvidos

| Nº | Relatório | Descrição |
|---|---|---|
| 1 | Livros, editoras e categorias | Apresenta os títulos dos livros e suas respectivas editoras e categorias. |
| 2 | Empréstimos por leitor | Apresenta a quantidade de empréstimos realizados por cada leitor. |
| 3 | Histórico de empréstimos | Apresenta os empréstimos que possuem data de devolução registrada. |
| 4 | Livros por categoria | Mostra a quantidade de livros associada a cada categoria. |
| 5 | Empréstimos em atraso | Identifica empréstimos não devolvidos cuja data prevista já passou. |
| 6 | Livros e autores | Apresenta os livros e seus respectivos autores. |
| 7 | Empréstimos por funcionário | Apresenta a quantidade de empréstimos registrados por cada funcionário. |
| 8 | Leitores por cidade | Mostra a quantidade de leitores cadastrados em cada cidade. |
| 9 | Exemplares por livro | Apresenta a quantidade de exemplares físicos de cada livro. |
| 10 | Situação dos empréstimos | Mostra a quantidade de empréstimos devolvidos e em andamento. |

## 7.3 Resultado dos testes

As consultas foram executadas no Supabase para verificar o funcionamento dos relacionamentos e das operações de agrupamento e ordenação.

Os resultados foram utilizados para demonstrar a capacidade do banco de dados de recuperar informações de diferentes tabelas.

O script completo está disponível em:

`sql/04_relatorios.sql`

As evidências dos resultados estão disponíveis na pasta `prints`.

---

# Considerações Finais

O desenvolvimento do BookFlow permitiu aplicar os principais conceitos de banco de dados relacionais, desde a identificação do problema até a implementação física utilizando SQL.

Durante o projeto, foram trabalhados conceitos de entidades, atributos, relacionamentos, cardinalidades, chaves primárias, chaves estrangeiras, tipos de dados, restrições e integridade referencial.

Também foram realizadas operações de inserção, consulta, atualização e exclusão, além da elaboração de dez relatórios SQL.

O resultado é uma estrutura de banco de dados organizada para representar as principais atividades de uma biblioteca e demonstrar, na prática, os conhecimentos adquiridos durante a disciplina.