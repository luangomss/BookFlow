# BOOKFLOW
### Sistema de organização e gerenciamento de biblioteca

O BookFlow é um projeto acadêmico de banco de dados desenvolvido para representar as principais atividades de uma biblioteca. Sua proposta é organizar informações sobre leitores, funcionários, livros, autores, editoras, exemplares e empréstimos, permitindo que esses dados sejam armazenados e consultados de maneira relacionada.

O projeto foi desenvolvido utilizando PostgreSQL, por meio da plataforma Supabase. Seu desenvolvimento envolveu a identificação de uma necessidade, a elaboração dos modelos conceitual e lógico, a implementação das tabelas, a inclusão de dados e a realização de testes com comandos SQL.

**Tecnologias utilizadas:** PostgreSQL, Supabase, SQL e GitHub.

---

## Cenário

### Apresentação da situação

O BookFlow representa uma biblioteca fictícia que precisa manter organizadas as informações de seus leitores, funcionários e acervo.

Durante o funcionamento de uma biblioteca, diversas atividades precisam ser acompanhadas. É necessário cadastrar os leitores, identificar as obras disponíveis, registrar suas cópias físicas e acompanhar os empréstimos e as devoluções.

Uma mesma obra pode possuir vários exemplares, assim como um livro pode ter mais de um autor. Os leitores também podem informar diferentes números de telefone e realizar vários empréstimos ao longo do tempo.

Essas situações demonstram a importância de utilizar uma estrutura que permita relacionar as informações sem precisar repetir os mesmos dados em diferentes lugares.

### Necessidade identificada

A necessidade principal é reunir os dados da biblioteca em um banco organizado, facilitando a localização e a consulta das informações.

Entre as dificuldades que o sistema pretende ajudar a evitar estão:

- Dificuldade para localizar os dados dos leitores.
- Repetição de informações sobre livros e editoras.
- Falta de identificação individual dos exemplares.
- Dificuldade para consultar o histórico de empréstimos.
- Problemas para identificar o funcionário responsável por uma operação.
- Falta de organização das datas de retirada e devolução.

### Objetivo do BookFlow

O projeto tem como objetivo desenvolver uma estrutura relacional que represente as principais informações e movimentações de uma biblioteca.

Entre as funcionalidades representadas estão o cadastro de leitores e funcionários, a organização do acervo, a associação entre livros e autores e o registro de empréstimos.

### Regras consideradas

- Cada leitor possui um identificador próprio.
- O CPF do leitor não pode ser repetido.
- Uma carteirinha está vinculada a um único leitor.
- Um leitor pode possuir diferentes telefones.
- Cada livro está associado a uma editora e a uma categoria principal.
- Uma obra pode possuir vários exemplares.
- Um livro pode ter vários autores.
- Um empréstimo está associado a um leitor, um exemplar e um funcionário.
- Um exemplar não pode possuir dois empréstimos ativos simultaneamente.
- A data prevista de devolução não pode ser anterior à data do empréstimo.
- O prazo de 14 dias foi utilizado como referência nos dados de teste.
- O limite de cinco empréstimos simultâneos por leitor foi considerado uma regra planejada, mas não foi implementado como restrição automática no banco.

---

## Modelagem Conceitual

### Identificação das entidades

A modelagem conceitual foi utilizada para identificar os elementos que participam do funcionamento da biblioteca e as informações necessárias para representá-los.

Foram definidas nove entidades principais:

| Entidade | O que representa |
|---|---|
| LEITOR | Pessoa cadastrada que utiliza os serviços da biblioteca. |
| CARTEIRINHA | Identificação utilizada pelo leitor. |
| FUNCIONARIO | Profissional responsável pelas atividades da biblioteca. |
| LIVRO | Obra cadastrada no acervo. |
| EXEMPLAR | Cópia física de uma obra. |
| AUTOR | Pessoa responsável pela autoria de um livro. |
| EDITORA | Empresa responsável pela publicação de uma obra. |
| CATEGORIA | Classificação utilizada para organizar os livros. |
| EMPRESTIMO | Registro da retirada e devolução de exemplares. |

### Diagrama Entidade-Relacionamento

O DER apresenta as entidades, seus atributos e os relacionamentos definidos para o BookFlow.

![Diagrama Entidade-Relacionamento do BookFlow](diagramas/Sistema%20de%20biblioteca%20DER.png)

### Tipos de atributos utilizados

| Tipo de atributo | Exemplo | Explicação |
|---|---|---|
| Simples | Nome, CPF e e-mail | Armazena uma informação que não precisa ser dividida em partes menores. |
| Composto | Endereço | Pode ser separado em rua, número, bairro, cidade, estado e CEP. |
| Multivalorado | Telefone | Permite que um leitor tenha mais de um número de contato. |
| Derivado | Idade | Pode ser calculado a partir da data de nascimento. |
| Identificador | id_leitor | Diferencia um registro dos demais. |

### Relacionamentos e cardinalidades

| Entidades relacionadas | Cardinalidade | Explicação |
|---|---|---|
| LEITOR e CARTEIRINHA | 1:1 | Uma carteirinha pertence a um único leitor. |
| LEITOR e EMPRESTIMO | 1:N | Um leitor pode realizar diversos empréstimos. |
| FUNCIONARIO e EMPRESTIMO | 1:N | Um funcionário pode registrar vários empréstimos. |
| EXEMPLAR e EMPRESTIMO | 1:N | Um exemplar pode participar de vários empréstimos históricos. |
| LIVRO e EXEMPLAR | 1:N | Uma obra pode possuir diferentes cópias físicas. |
| AUTOR e LIVRO | N:N | Um autor pode escrever vários livros e um livro pode ter vários autores. |
| EDITORA e LIVRO | 1:N | Uma editora pode publicar diferentes obras. |
| CATEGORIA e LIVRO | 1:N | Uma categoria pode reunir vários livros. |

A relação entre LIVRO e AUTOR é muitos para muitos. Por isso, na modelagem lógica, foi criada uma tabela associativa chamada LIVRO_AUTOR.

---

## Modelagem Lógica

### Transformação das entidades em tabelas

Depois da elaboração do modelo conceitual, as entidades e os relacionamentos foram transformados em estruturas relacionais.

O modelo lógico do BookFlow possui onze tabelas, cada uma com uma finalidade específica.

### Diagrama do modelo lógico

![Modelo lógico do BookFlow](diagramas/Modelo%20L%C3%B3gico.png)

### Visão geral das tabelas

| Tabela | Responsabilidade dentro do sistema |
|---|---|
| LEITOR | Armazenar os dados pessoais e o endereço dos usuários. |
| LEITOR_TELEFONE | Registrar os números de contato dos leitores. |
| CARTEIRINHA | Guardar os dados de identificação e validade das carteirinhas. |
| FUNCIONARIO | Manter os dados dos profissionais da biblioteca. |
| LIVRO | Registrar as informações das obras cadastradas. |
| EXEMPLAR | Identificar individualmente as cópias físicas dos livros. |
| AUTOR | Armazenar os dados dos autores. |
| EDITORA | Registrar as editoras relacionadas às publicações. |
| CATEGORIA | Organizar os livros por classificação. |
| LIVRO_AUTOR | Relacionar livros e autores. |
| EMPRESTIMO | Registrar retiradas e devoluções. |

### Estrutura dos campos

As tabelas seguintes apresentam os principais campos, seus tipos e suas funções.

**LEITOR**

| Campo | Tipo de dado | Função |
|---|---|---|
| id_leitor | BIGINT | Identificador do leitor e chave primária. |
| nome | VARCHAR(120) | Nome completo. |
| cpf | CHAR(11) | Documento de identificação. |
| data_nascimento | DATE | Data de nascimento. |
| email | VARCHAR(150) | Endereço eletrônico. |
| rua | VARCHAR(120) | Nome da rua. |
| numero | VARCHAR(15) | Número do endereço. |
| bairro | VARCHAR(80) | Bairro de residência. |
| cidade | VARCHAR(80) | Cidade de residência. |
| estado | CHAR(2) | Sigla do estado. |
| cep | CHAR(8) | Código postal. |

**LEITOR_TELEFONE**

| Campo | Tipo de dado | Função |
|---|---|---|
| id_telefone | BIGINT | Identificador do telefone e chave primária. |
| telefone | VARCHAR(20) | Número de contato. |
| tipo | VARCHAR(20) | Classificação do telefone. |
| id_leitor | BIGINT | Referência ao leitor e chave estrangeira. |

**CARTEIRINHA**

| Campo | Tipo de dado | Função |
|---|---|---|
| id_carteirinha | BIGINT | Identificador da carteirinha. |
| numero | VARCHAR(30) | Número de identificação. |
| data_emissao | DATE | Data em que foi emitida. |
| validade | DATE | Data de vencimento. |
| id_leitor | BIGINT | Referência ao leitor. |

**FUNCIONARIO**

| Campo | Tipo de dado | Função |
|---|---|---|
| id_funcionario | BIGINT | Identificador do funcionário. |
| nome | VARCHAR(120) | Nome completo. |
| cpf | CHAR(11) | Documento de identificação. |
| email | VARCHAR(150) | Endereço eletrônico. |
| cargo | VARCHAR(60) | Função exercida. |

**LIVRO**

| Campo | Tipo de dado | Função |
|---|---|---|
| id_livro | BIGINT | Identificador da obra. |
| titulo | VARCHAR(200) | Título do livro. |
| isbn | VARCHAR(20) | Código de identificação da publicação. |
| ano_publicacao | SMALLINT | Ano de publicação. |
| id_editora | BIGINT | Referência à editora. |
| id_categoria | BIGINT | Referência à categoria. |

**EXEMPLAR**

| Campo | Tipo de dado | Função |
|---|---|---|
| id_exemplar | BIGINT | Identificador da cópia física. |
| codigo_tombo | VARCHAR(30) | Código de controle do exemplar. |
| data_aquisicao | DATE | Data de aquisição. |
| id_livro | BIGINT | Referência à obra correspondente. |

**AUTOR**

| Campo | Tipo de dado | Função |
|---|---|---|
| id_autor | BIGINT | Identificador do autor. |
| nome | VARCHAR(120) | Nome do autor. |
| nacionalidade | VARCHAR(60) | Nacionalidade. |
| data_nascimento | DATE | Data de nascimento. |

**EDITORA**

| Campo | Tipo de dado | Função |
|---|---|---|
| id_editora | BIGINT | Identificador da editora. |
| nome | VARCHAR(120) | Nome da empresa. |
| cnpj | CHAR(14) | Documento da editora. |

**CATEGORIA**

| Campo | Tipo de dado | Função |
|---|---|---|
| id_categoria | BIGINT | Identificador da categoria. |
| nome | VARCHAR(80) | Nome da classificação. |
| descricao | TEXT | Descrição da categoria. |

**LIVRO_AUTOR**

| Campo | Tipo de dado | Função |
|---|---|---|
| id_livro | BIGINT | Referência ao livro e parte da chave primária composta. |
| id_autor | BIGINT | Referência ao autor e parte da chave primária composta. |

**EMPRESTIMO**

| Campo | Tipo de dado | Função |
|---|---|---|
| id_emprestimo | BIGINT | Identificador do empréstimo. |
| data_emprestimo | DATE | Data da retirada. |
| data_prevista_devolucao | DATE | Data limite prevista para devolução. |
| data_devolucao | DATE | Data efetiva da devolução, quando realizada. |
| id_leitor | BIGINT | Referência ao leitor. |
| id_exemplar | BIGINT | Referência ao exemplar retirado. |
| id_funcionario | BIGINT | Referência ao funcionário responsável. |

### Identificação das chaves

| Chave ou restrição | Finalidade no BookFlow |
|---|---|
| PRIMARY KEY | Identificar exclusivamente cada registro. |
| FOREIGN KEY | Criar referências entre as tabelas. |
| UNIQUE | Impedir valores repetidos em campos específicos. |
| NOT NULL | Exigir o preenchimento de informações obrigatórias. |
| CHECK | Verificar condições estabelecidas para os dados. |

A tabela LIVRO_AUTOR possui uma chave primária composta por `id_livro` e `id_autor`. Essa combinação identifica cada associação entre uma obra e seu autor.

---

## Modelagem Física

### Implementação no Supabase

A implementação física foi realizada utilizando PostgreSQL por meio do Supabase.

O SQL Editor foi utilizado para executar os comandos de criação das tabelas e estabelecer as relações entre elas.

As estruturas foram criadas respeitando as dependências entre as tabelas, garantindo que as referências fossem estabelecidas corretamente.

### Tipos de dados empregados

| Tipo | Utilização |
|---|---|
| BIGINT | Identificadores das entidades e referências. |
| VARCHAR | Nomes, e-mails, títulos e outros textos. |
| CHAR | Campos de tamanho fixo, como CPF e estado. |
| DATE | Datas de nascimento, aquisição e empréstimo. |
| SMALLINT | Ano de publicação. |
| TEXT | Descrições com maior quantidade de caracteres. |

### Restrições de integridade

| Restrição | Aplicação |
|---|---|
| PRIMARY KEY | Identificação dos registros. |
| FOREIGN KEY | Relacionamento entre tabelas. |
| UNIQUE | Unicidade de CPF, e-mail, ISBN e outros campos definidos. |
| NOT NULL | Obrigatoriedade de informações essenciais. |
| CHECK | Validação das datas de emissão e devolução. |
| Índice único parcial | Impede dois empréstimos ativos para o mesmo exemplar. |

Um exemplo importante é a tabela EMPRESTIMO. Quando `data_devolucao` está vazia, o registro é considerado ativo. O índice criado utiliza essa condição para impedir que o mesmo exemplar seja associado a outro empréstimo ainda não finalizado.

### Arquivo de criação

O código responsável pela construção das tabelas está disponível em:

`sql/01_criacao_tabelas.sql`

---

## Dados

### Inserção dos registros

Depois da criação das estruturas, foram adicionados dados fictícios para testar o banco.

A inserção foi automatizada com comandos SQL, utilizando o recurso `GENERATE_SERIES` do PostgreSQL para gerar sequências de registros.

### Quantidade de registros

| Tabela | Registros inseridos |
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

### Organização dos dados

Os registros foram criados com identificadores e referências compatíveis entre as tabelas.

Isso permite, por exemplo, consultar um empréstimo e recuperar as informações do leitor, do funcionário e do exemplar correspondente.

Os dados fictícios também possibilitaram testar consultas que envolvem agrupamentos, relacionamentos e contagens.

O script de inserção está disponível em:

`sql/02_insercao_dados.sql`

---

## CRUD

### Testes de manipulação

As operações CRUD foram realizadas para demonstrar como os registros podem ser inseridos, consultados, atualizados e excluídos.

Para os testes, foi utilizado um cadastro temporário na tabela LEITOR.

| Operação | Comando SQL | O que foi realizado |
|---|---|---|
| Inserção | INSERT | Inclusão de um leitor de teste. |
| Consulta | SELECT | Localização do leitor pelo e-mail. |
| Atualização | UPDATE | Alteração da cidade do cadastro. |
| Exclusão | DELETE | Remoção do registro temporário. |

### Resultado dos testes

Na inserção, o banco confirmou a criação do novo leitor.

Na consulta, os dados foram recuperados utilizando o e-mail como filtro.

Na atualização, a cidade foi alterada de Jaboticabal para São Paulo e o resultado foi conferido por meio de uma nova consulta.

Na exclusão, o cadastro temporário foi removido. Uma consulta posterior não encontrou mais o registro.

Os comandos completos estão no arquivo:

`sql/03_crud.sql`

As capturas de tela das operações estão armazenadas na pasta `prints`.

---

## Relatórios

### Consultas desenvolvidas

Foram elaboradas dez consultas SQL para explorar os dados armazenados e demonstrar diferentes possibilidades de recuperação de informações.

| Consulta | Objetivo | Principais recursos utilizados |
|---|---|---|
| Livros, editoras e categorias | Mostrar as obras e suas informações de publicação. | SELECT, INNER JOIN, ORDER BY |
| Empréstimos por leitor | Contabilizar as operações relacionadas a cada leitor. | LEFT JOIN, COUNT, GROUP BY |
| Histórico de empréstimos | Apresentar registros com devolução realizada. | INNER JOIN, WHERE, ORDER BY |
| Livros por categoria | Contar as obras de cada classificação. | LEFT JOIN, COUNT, GROUP BY |
| Empréstimos em atraso | Identificar empréstimos não devolvidos e com prazo vencido. | WHERE, CURRENT_DATE |
| Livros e autores | Relacionar as obras aos seus autores. | INNER JOIN |
| Empréstimos por funcionário | Contabilizar os registros de cada funcionário. | LEFT JOIN, COUNT, GROUP BY |
| Leitores por cidade | Agrupar os leitores conforme sua cidade. | GROUP BY, COUNT |
| Exemplares por livro | Contar as cópias físicas de cada obra. | LEFT JOIN, COUNT |
| Situação dos empréstimos | Separar registros devolvidos e em andamento. | CASE, COUNT, GROUP BY |

### Interpretação dos resultados

As consultas permitiram observar diferentes informações do banco.

A consulta de empréstimos em atraso não encontrou registros, pois os empréstimos gerados para os testes estavam com a data de devolução preenchida.

Na consulta de leitores por cidade, foram encontrados 500 registros em Jaboticabal.

Já a consulta de situação dos empréstimos apresentou 500 registros como devolvidos.

Esses resultados demonstram como as condições utilizadas nas consultas influenciam as informações apresentadas.

O arquivo com os comandos está disponível em:

`sql/04_relatorios.sql`

As capturas de tela das execuções estão na pasta `prints`.

---

## Organização dos arquivos

| Arquivo ou diretório | Conteúdo |
|---|---|
| `diagramas/` | Diagramas conceitual e lógico. |
| `prints/` | Capturas de tela da implementação e dos testes. |
| `sql/01_criacao_tabelas.sql` | Script de criação das estruturas. |
| `sql/02_insercao_dados.sql` | Script de inclusão dos registros. |
| `sql/03_crud.sql` | Comandos de manipulação dos dados. |
| `sql/04_relatorios.sql` | Consultas SQL desenvolvidas. |
| `README.md` | Documentação do projeto. |

---

## Considerações finais

O desenvolvimento do BookFlow permitiu aplicar os conceitos de banco de dados em uma situação que envolve diferentes informações e relacionamentos.

Durante a construção do projeto, foram tomadas decisões sobre a separação das obras e seus exemplares, o armazenamento dos contatos dos leitores e a associação entre livros e autores.

A implementação no PostgreSQL possibilitou transformar o planejamento em tabelas reais, com chaves, referências e restrições de integridade.

Os testes de CRUD demonstraram as operações básicas de manipulação, enquanto os relatórios permitiram consultar e combinar informações de diferentes partes do banco.

Ao final, o BookFlow reuniu onze tabelas, 5.500 registros fictícios e dez consultas SQL, formando uma estrutura voltada à organização das informações de uma biblioteca.
