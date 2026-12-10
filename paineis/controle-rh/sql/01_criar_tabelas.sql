-- =====================================================================
-- Painel de Controle de RH | Grupo Horizonte
-- 01 - Criação do schema e das tabelas (PostgreSQL)
-- =====================================================================
DROP SCHEMA IF EXISTS rh CASCADE;
CREATE SCHEMA rh;
SET search_path TO rh;

-- ---------- Dimensões ----------
CREATE TABLE d_calendario (
    data       DATE PRIMARY KEY,
    ano        SMALLINT   NOT NULL,
    mes        SMALLINT   NOT NULL,
    ano_mes    CHAR(7)    NOT NULL,
    nome_mes   VARCHAR(3) NOT NULL,
    trimestre  CHAR(2)    NOT NULL
);
CREATE TABLE d_area (
    id_area    INT PRIMARY KEY,
    area       VARCHAR(30) NOT NULL,
    diretoria  VARCHAR(30) NOT NULL
);
CREATE TABLE d_nivel (
    id_nivel   INT PRIMARY KEY,
    nivel      VARCHAR(20) NOT NULL,
    ordem      SMALLINT    NOT NULL,
    lideranca  VARCHAR(3)  NOT NULL   -- 'Sim' para coordenação, gerência e diretoria
);
CREATE TABLE d_unidade (
    id_unidade  INT PRIMARY KEY,
    unidade     VARCHAR(40) NOT NULL,
    uf          CHAR(2)     NOT NULL
);
CREATE TABLE d_metas (
    indicador  VARCHAR(50) PRIMARY KEY,
    meta       NUMERIC(8,4) NOT NULL,
    regra      VARCHAR(20)  NOT NULL   -- 'menor é melhor' ou 'maior é melhor'
);
-- Cadastro de colaboradores (dimensão principal, com datas de admissão e desligamento)
CREATE TABLE d_funcionario (
    id_funcionario       INT PRIMARY KEY,
    nome                 VARCHAR(60)  NOT NULL,
    sexo                 CHAR(1)      NOT NULL,
    data_nascimento      DATE         NOT NULL,
    data_admissao        DATE         NOT NULL,
    data_desligamento    DATE,                    -- nulo = ativo
    tipo_desligamento    VARCHAR(15),             -- Voluntário / Involuntário
    motivo_desligamento  VARCHAR(40),
    id_area              INT NOT NULL REFERENCES d_area (id_area),
    id_nivel             INT NOT NULL REFERENCES d_nivel (id_nivel),
    id_unidade           INT NOT NULL REFERENCES d_unidade (id_unidade),
    salario_base         NUMERIC(12,2) NOT NULL,
    escolaridade         VARCHAR(20)  NOT NULL,
    fonte_recrutamento   VARCHAR(30)  NOT NULL,
    dias_para_contratar  INT          NOT NULL
);

-- ---------- Fatos (pessoa x mês e pessoa x ano) ----------
CREATE TABLE f_absenteismo (
    ano_mes           CHAR(7) NOT NULL,
    id_funcionario    INT     NOT NULL REFERENCES d_funcionario (id_funcionario),
    horas_previstas   NUMERIC(6,1) NOT NULL,
    horas_ausentes    NUMERIC(6,1) NOT NULL,
    motivo_principal  VARCHAR(50),
    PRIMARY KEY (ano_mes, id_funcionario)
);
CREATE TABLE f_horas_extras (
    ano_mes             CHAR(7) NOT NULL,
    id_funcionario      INT     NOT NULL REFERENCES d_funcionario (id_funcionario),
    horas_extras        NUMERIC(6,1)  NOT NULL,
    valor_horas_extras  NUMERIC(12,2) NOT NULL,
    PRIMARY KEY (ano_mes, id_funcionario)
);
CREATE TABLE f_folha (
    ano_mes         CHAR(7) NOT NULL,
    id_funcionario  INT     NOT NULL REFERENCES d_funcionario (id_funcionario),
    salario         NUMERIC(12,2) NOT NULL,
    encargos        NUMERIC(12,2) NOT NULL,
    beneficios      NUMERIC(12,2) NOT NULL,
    horas_extras    NUMERIC(12,2) NOT NULL,
    PRIMARY KEY (ano_mes, id_funcionario)
);
CREATE TABLE f_treinamento (
    ano                SMALLINT NOT NULL,
    id_funcionario     INT      NOT NULL REFERENCES d_funcionario (id_funcionario),
    horas_treinamento  NUMERIC(6,1) NOT NULL,
    PRIMARY KEY (ano, id_funcionario)
);
CREATE INDEX ix_func_admissao     ON d_funcionario (data_admissao);
CREATE INDEX ix_func_desligamento ON d_funcionario (data_desligamento);
