-- =====================================================
-- PROJETO: Entrada de notas fiscais (XML) com RPA
-- Banco: PostgreSQL
-- Autor: Victor Hugo
-- =====================================================


-- =====================================================
-- PARTE 1 - CRIAR AS TABELAS
-- =====================================================

-- Tabela 1: FORNECEDORES
-- Guarda quem vende as peças para a loja.
-- SERIAL = o próprio banco gera o número do id (1, 2, 3...)
-- PRIMARY KEY = identifica cada linha de forma única
-- UNIQUE = não deixa cadastrar o mesmo CNPJ duas vezes
CREATE TABLE fornecedores (
    id    SERIAL PRIMARY KEY,
    nome  VARCHAR(100) NOT NULL,
    cnpj  VARCHAR(18)  NOT NULL UNIQUE
);

-- Tabela 2: PRODUTOS
-- Guarda o cadastro das peças (código do fabricante, descrição, marca).
CREATE TABLE produtos (
    id         SERIAL PRIMARY KEY,
    codigo     VARCHAR(30)  NOT NULL UNIQUE,
    descricao  VARCHAR(150) NOT NULL,
    marca      VARCHAR(50)
);

-- Tabela 3: NOTAS
-- Guarda o cabeçalho de cada nota fiscal.
-- REFERENCES = chave estrangeira: a nota só pode apontar para
-- um fornecedor que já existe na tabela fornecedores.
-- UNIQUE (numero, id_fornecedor) = impede dar entrada na mesma
-- nota duas vezes (proteção contra duplicidade).
CREATE TABLE notas (
    id             SERIAL PRIMARY KEY,
    numero         VARCHAR(20)   NOT NULL,
    data_emissao   DATE          NOT NULL,
    id_fornecedor  INT           NOT NULL REFERENCES fornecedores(id),
    valor_total    NUMERIC(12,2) NOT NULL,
    data_entrada   TIMESTAMP     DEFAULT NOW(),
    UNIQUE (numero, id_fornecedor)
);

-- Tabela 4: ITENS_NOTA
-- Guarda cada produto que veio dentro de uma nota.
-- Uma nota tem vários itens (relação 1 para muitos).
-- CHECK = não aceita quantidade zero ou negativa.
CREATE TABLE itens_nota (
    id              SERIAL PRIMARY KEY,
    id_nota         INT           NOT NULL REFERENCES notas(id),
    id_produto      INT           NOT NULL REFERENCES produtos(id),
    quantidade      INT           NOT NULL CHECK (quantidade > 0),
    valor_unitario  NUMERIC(10,2) NOT NULL
);

-- Tabela 5: ESTOQUE
-- Guarda quantas unidades de cada produto existem hoje.
-- O robô vai somar aqui a cada nota que der entrada.
CREATE TABLE estoque (
    id_produto        INT PRIMARY KEY REFERENCES produtos(id),
    quantidade_atual  INT NOT NULL DEFAULT 0
);


-- =====================================================
-- PARTE 2 - TESTE (rode depois da Parte 1)
-- Serve só para ver se tudo funcionou.
-- =====================================================

-- Cadastra um fornecedor fictício
INSERT INTO fornecedores (nome, cnpj)
VALUES ('Distribuidora Teste Ltda', '00.000.000/0001-00');

-- Cadastra duas peças
INSERT INTO produtos (codigo, descricao, marca)
VALUES ('N252', 'Pastilha de freio', 'COBREQ'),
       ('GI04', 'Filtro de combustível', 'TEC FIL');

-- Cadastra uma nota fictícia
INSERT INTO notas (numero, data_emissao, id_fornecedor, valor_total)
VALUES ('1001', '2026-12-14', 1, 500.00);

-- Cadastra os itens dessa nota
INSERT INTO itens_nota (id_nota, id_produto, quantidade, valor_unitario)
VALUES (1, 1, 10, 30.00),
       (1, 2, 20, 10.00);

-- Atualiza o estoque com o que entrou
INSERT INTO estoque (id_produto, quantidade_atual)
VALUES (1, 10),
       (2, 20);

-- CONSULTA COM JOIN: junta as tabelas para mostrar a nota completa
SELECT n.numero,
       f.nome        AS fornecedor,
       p.codigo,
       p.descricao,
       i.quantidade,
       i.valor_unitario
FROM notas n
JOIN fornecedores f ON f.id = n.id_fornecedor
JOIN itens_nota i   ON i.id_nota = n.id
JOIN produtos p     ON p.id = i.id_produto;


-- =====================================================
-- PARTE 3 - LIMPAR OS DADOS DE TESTE
-- Rode estas linhas ANTES de começar a usar com o robô.
-- (Apaga os dados, mas mantém as tabelas.)
-- =====================================================

-- TRUNCATE itens_nota, notas, estoque, produtos, fornecedores RESTART IDENTITY CASCADE;
