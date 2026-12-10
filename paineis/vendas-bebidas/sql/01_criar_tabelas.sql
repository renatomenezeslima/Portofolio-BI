-- =====================================================================
-- Dashboard Comercial | Rubra Bebidas
-- 01 - Criação do schema e das tabelas (PostgreSQL)
-- Modelo estrela: 1 fato de vendas, 1 fato de metas e 5 dimensões
-- =====================================================================
DROP SCHEMA IF EXISTS rubra CASCADE;
CREATE SCHEMA rubra;
SET search_path TO rubra;

-- ---------- Dimensões ----------
CREATE TABLE d_calendario (
    data        DATE PRIMARY KEY,
    ano         SMALLINT    NOT NULL,
    mes         SMALLINT    NOT NULL,
    nome_mes    VARCHAR(3)  NOT NULL,
    ano_mes     CHAR(7)     NOT NULL,   -- 'AAAA-MM'
    trimestre   CHAR(2)     NOT NULL,
    dia_semana  VARCHAR(3)  NOT NULL,
    estacao     VARCHAR(10) NOT NULL
);

CREATE TABLE d_regiao (
    id_regiao  INT PRIMARY KEY,
    uf         CHAR(2)     NOT NULL,
    regiao     VARCHAR(20) NOT NULL
);

CREATE TABLE d_canal (
    id_canal    INT PRIMARY KEY,
    canal       VARCHAR(40) NOT NULL,
    tipo_canal  VARCHAR(20) NOT NULL   -- Direto, Indireto ou Digital
);

CREATE TABLE d_cliente (
    id_cliente  INT PRIMARY KEY,
    cliente     VARCHAR(20) NOT NULL,
    id_regiao   INT NOT NULL REFERENCES d_regiao (id_regiao),
    id_canal    INT NOT NULL REFERENCES d_canal (id_canal),
    porte       VARCHAR(10) NOT NULL
);

CREATE TABLE d_produto (
    id_produto      INT PRIMARY KEY,
    sku             VARCHAR(10)   NOT NULL,
    produto         VARCHAR(60)   NOT NULL,
    marca           VARCHAR(30)   NOT NULL,
    categoria       VARCHAR(20)   NOT NULL,
    zero_acucar     VARCHAR(3)    NOT NULL,   -- 'Sim' / 'Não'
    embalagem       VARCHAR(25)   NOT NULL,
    litros_unidade  NUMERIC(5,2)  NOT NULL,
    preco_lista     NUMERIC(10,2) NOT NULL,
    custo_unitario  NUMERIC(10,2) NOT NULL
);

-- ---------- Fatos ----------
CREATE TABLE f_vendas (
    id_venda         INT PRIMARY KEY,
    data             DATE NOT NULL REFERENCES d_calendario (data),
    id_cliente       INT  NOT NULL REFERENCES d_cliente (id_cliente),
    id_produto       INT  NOT NULL REFERENCES d_produto (id_produto),
    quantidade       INT  NOT NULL,
    preco_unitario   NUMERIC(10,2) NOT NULL,
    desconto_pct     NUMERIC(5,2)  NOT NULL,
    receita_bruta    NUMERIC(14,2) NOT NULL,
    receita_liquida  NUMERIC(14,2) NOT NULL,
    custo_total      NUMERIC(14,2) NOT NULL,
    litros           NUMERIC(14,2) NOT NULL
);

CREATE TABLE f_metas (
    ano_mes               CHAR(7)       NOT NULL,
    regiao                VARCHAR(20)   NOT NULL,
    meta_receita_liquida  NUMERIC(14,2) NOT NULL,
    PRIMARY KEY (ano_mes, regiao)
);

-- Índices para as consultas mais usadas no painel
CREATE INDEX ix_vendas_data    ON f_vendas (data);
CREATE INDEX ix_vendas_produto ON f_vendas (id_produto);
CREATE INDEX ix_vendas_cliente ON f_vendas (id_cliente);
