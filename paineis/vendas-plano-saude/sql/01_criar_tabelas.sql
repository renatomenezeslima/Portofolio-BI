-- =====================================================================
-- Dashboard Comercial | Vendas de Planos de Saúde (VidaPlena Saúde)
-- 01 - Criação do schema e das tabelas (PostgreSQL)
-- =====================================================================
DROP SCHEMA IF EXISTS vidaplena CASCADE;
CREATE SCHEMA vidaplena;
SET search_path TO vidaplena;

-- ---------- Dimensões ----------
CREATE TABLE d_calendario (
    data       DATE PRIMARY KEY,
    ano        SMALLINT   NOT NULL,
    mes        SMALLINT   NOT NULL,
    nome_mes   VARCHAR(3) NOT NULL,
    ano_mes    CHAR(7)    NOT NULL,
    trimestre  CHAR(2)    NOT NULL,
    dia_util   VARCHAR(3) NOT NULL
);
CREATE TABLE d_canal (
    id_canal  INT PRIMARY KEY,
    canal     VARCHAR(40) NOT NULL
);
CREATE TABLE d_cidade (
    id_cidade  INT PRIMARY KEY,
    cidade     VARCHAR(40) NOT NULL,
    uf         CHAR(2)     NOT NULL,
    regional   VARCHAR(30) NOT NULL
);
CREATE TABLE d_faixa_etaria (
    id_faixa       INT PRIMARY KEY,
    faixa_etaria   VARCHAR(5)   NOT NULL,   -- faixas da ANS
    ordem          SMALLINT     NOT NULL,
    fator_ans      NUMERIC(4,2) NOT NULL
);
CREATE TABLE d_modalidade (
    id_modalidade  INT PRIMARY KEY,
    modalidade     VARCHAR(40) NOT NULL
);
CREATE TABLE d_produto (
    id_produto      INT PRIMARY KEY,
    produto         VARCHAR(40)  NOT NULL,
    linha           VARCHAR(20)  NOT NULL,
    acomodacao      VARCHAR(20)  NOT NULL,
    coparticipacao  VARCHAR(25)  NOT NULL,
    abrangencia     VARCHAR(15)  NOT NULL,
    fator_preco     NUMERIC(5,3) NOT NULL
);
CREATE TABLE d_vendedor (
    id_vendedor  INT PRIMARY KEY,
    vendedor     VARCHAR(60) NOT NULL,
    equipe       VARCHAR(30) NOT NULL,
    senioridade  VARCHAR(10) NOT NULL
);

-- ---------- Fatos ----------
CREATE TABLE f_contratos (
    id_contrato          INT PRIMARY KEY,
    data_venda           DATE NOT NULL REFERENCES d_calendario (data),
    id_vendedor          INT  NOT NULL REFERENCES d_vendedor (id_vendedor),
    id_canal             INT  NOT NULL REFERENCES d_canal (id_canal),
    id_cidade            INT  NOT NULL REFERENCES d_cidade (id_cidade),
    id_modalidade        INT  NOT NULL REFERENCES d_modalidade (id_modalidade),
    id_produto           INT  NOT NULL REFERENCES d_produto (id_produto),
    qtd_vidas            INT  NOT NULL,
    mensalidade_bruta    NUMERIC(14,2) NOT NULL,
    desconto_pct         NUMERIC(5,2)  NOT NULL,
    mensalidade_liquida  NUMERIC(14,2) NOT NULL,
    comissao             NUMERIC(14,2) NOT NULL,
    cancelado_90d        VARCHAR(3)    NOT NULL   -- 'Sim' / 'Não'
);
CREATE TABLE f_vidas (
    id_vida      INT PRIMARY KEY,
    id_contrato  INT NOT NULL REFERENCES f_contratos (id_contrato),
    id_faixa     INT NOT NULL REFERENCES d_faixa_etaria (id_faixa),
    sexo         CHAR(1) NOT NULL,
    mensalidade  NUMERIC(10,2) NOT NULL
);
CREATE TABLE f_metas (
    ano_mes           CHAR(7) NOT NULL,
    id_vendedor       INT     NOT NULL REFERENCES d_vendedor (id_vendedor),
    meta_vidas        INT     NOT NULL,
    meta_mensalidade  NUMERIC(14,2) NOT NULL,
    PRIMARY KEY (ano_mes, id_vendedor)
);
CREATE TABLE f_funil (
    ano_mes    CHAR(7) NOT NULL,
    id_canal   INT     NOT NULL REFERENCES d_canal (id_canal),
    leads      INT     NOT NULL,
    cotacoes   INT     NOT NULL,
    propostas  INT     NOT NULL,
    contratos  INT     NOT NULL,
    PRIMARY KEY (ano_mes, id_canal)
);
CREATE INDEX ix_contratos_data     ON f_contratos (data_venda);
CREATE INDEX ix_contratos_vendedor ON f_contratos (id_vendedor);
CREATE INDEX ix_vidas_contrato     ON f_vidas (id_contrato);
