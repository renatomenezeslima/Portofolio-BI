-- =====================================================================
-- 03 - Views com os indicadores do painel de RH
-- Período de análise: Jan a Nov de 2026, comparado com Jan a Nov de 2025.
-- =====================================================================
SET search_path TO rh;

-- Cadastro com as descrições das dimensões
CREATE OR REPLACE VIEW vw_funcionarios AS
SELECT f.*, a.area, a.diretoria, n.nivel, n.ordem AS ordem_nivel, n.lideranca, u.unidade, u.uf
FROM d_funcionario f
JOIN d_area    a ON a.id_area    = f.id_area
JOIN d_nivel   n ON n.id_nivel   = f.id_nivel
JOIN d_unidade u ON u.id_unidade = f.id_unidade;

-- ---------------------------------------------------------------------
-- 1. Movimentação mensal: headcount, admissões, desligamentos e turnover
--    Headcount = admitido até a data e sem desligamento até a data
--    Turnover mensal = desligamentos ÷ headcount médio do mês
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_movimentacao_mensal AS
WITH meses AS (
    SELECT DISTINCT ano, mes, ano_mes,
           MIN(data) OVER (PARTITION BY ano_mes) AS inicio,
           MAX(data) OVER (PARTITION BY ano_mes) AS fim
    FROM d_calendario
    WHERE data <= DATE '2026-11-30'
)
SELECT m.ano, m.mes, m.ano_mes,
       hc_ini.qtd                                   AS headcount_inicio,
       hc_fim.qtd                                   AS headcount_fim,
       adm.qtd                                      AS admissoes,
       des.qtd                                      AS desligamentos,
       des.voluntarios, des.involuntarios,
       ROUND(des.qtd / ((hc_ini.qtd + hc_fim.qtd) / 2.0) * 100, 2) AS turnover_pct
FROM meses m
CROSS JOIN LATERAL (SELECT COUNT(*) AS qtd FROM d_funcionario
                    WHERE data_admissao < m.inicio
                      AND (data_desligamento IS NULL OR data_desligamento >= m.inicio)) hc_ini
CROSS JOIN LATERAL (SELECT COUNT(*) AS qtd FROM d_funcionario
                    WHERE data_admissao <= m.fim
                      AND (data_desligamento IS NULL OR data_desligamento > m.fim)) hc_fim
CROSS JOIN LATERAL (SELECT COUNT(*) AS qtd FROM d_funcionario
                    WHERE data_admissao BETWEEN m.inicio AND m.fim) adm
CROSS JOIN LATERAL (SELECT COUNT(*) AS qtd,
                           COUNT(*) FILTER (WHERE tipo_desligamento = 'Voluntário')   AS voluntarios,
                           COUNT(*) FILTER (WHERE tipo_desligamento = 'Involuntário') AS involuntarios
                    FROM d_funcionario
                    WHERE data_desligamento BETWEEN m.inicio AND m.fim) des
ORDER BY m.ano_mes;

-- ---------------------------------------------------------------------
-- 2. KPIs do ano (Jan-Nov) com comparação ao ano anterior
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_kpis AS
WITH mov AS (
    SELECT ano,
           SUM(admissoes)                         AS admissoes,
           SUM(desligamentos)                     AS desligamentos,
           ROUND(AVG(turnover_pct), 2)            AS turnover_mensal_pct,
           ROUND(SUM(turnover_pct) * 12 / COUNT(*), 1) AS turnover_anualizado_pct,
           MAX(headcount_fim) FILTER (WHERE mes = 11) AS headcount_nov
    FROM vw_movimentacao_mensal WHERE mes <= 11 GROUP BY ano
), deslig AS (
    SELECT EXTRACT(YEAR FROM data_desligamento)::INT AS ano,
           ROUND(COUNT(*) FILTER (WHERE tipo_desligamento = 'Voluntário') * 100.0 / COUNT(*), 1)           AS voluntario_pct,
           ROUND(COUNT(*) FILTER (WHERE data_desligamento - data_admissao <= 90) * 100.0 / COUNT(*), 1)    AS turnover_precoce_pct
    FROM d_funcionario
    WHERE data_desligamento IS NOT NULL AND EXTRACT(MONTH FROM data_desligamento) <= 11
    GROUP BY 1
), aus AS (
    SELECT LEFT(ano_mes, 4)::INT AS ano, ROUND(SUM(horas_ausentes) / SUM(horas_previstas) * 100, 2) AS absenteismo_pct
    FROM f_absenteismo WHERE RIGHT(ano_mes, 2)::INT <= 11 GROUP BY 1
), contr AS (
    SELECT EXTRACT(YEAR FROM data_admissao)::INT AS ano, ROUND(AVG(dias_para_contratar), 1) AS dias_para_contratar
    FROM d_funcionario WHERE EXTRACT(MONTH FROM data_admissao) <= 11 GROUP BY 1
), trein AS (
    SELECT ano, ROUND(AVG(horas_treinamento), 1) AS treinamento_per_capita FROM f_treinamento GROUP BY ano
)
SELECT * FROM mov
JOIN deslig USING (ano) JOIN aus USING (ano) JOIN contr USING (ano) JOIN trein USING (ano)
ORDER BY ano;

-- ---------------------------------------------------------------------
-- 3. Perfil do quadro ativo em 30/11/2026
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_quadro_ativo AS
SELECT *,
       DATE_PART('year', AGE(DATE '2026-11-30', data_nascimento))::INT AS idade,
       ROUND((DATE '2026-11-30' - data_admissao) / 365.25, 1)          AS anos_de_casa,
       CASE
           WHEN DATE '2026-11-30' - data_admissao <= 365  THEN '1. Até 1 ano'
           WHEN DATE '2026-11-30' - data_admissao <= 730  THEN '2. 1 a 2 anos'
           WHEN DATE '2026-11-30' - data_admissao <= 1826 THEN '3. 2 a 5 anos'
           WHEN DATE '2026-11-30' - data_admissao <= 3652 THEN '4. 5 a 10 anos'
           ELSE '5. Mais de 10'
       END AS faixa_tempo_casa
FROM vw_funcionarios
WHERE data_admissao <= DATE '2026-11-30'
  AND (data_desligamento IS NULL OR data_desligamento > DATE '2026-11-30');

CREATE OR REPLACE VIEW vw_perfil_quadro AS
SELECT COUNT(*)                                                        AS headcount,
       ROUND(AVG((DATE '2026-11-30' - data_nascimento) / 365.25), 1)    AS idade_media,
       ROUND(AVG(anos_de_casa), 1)                                     AS tempo_medio_casa,
       ROUND(COUNT(*) FILTER (WHERE sexo = 'F') * 100.0 / COUNT(*), 1) AS mulheres_pct,
       ROUND(COUNT(*) FILTER (WHERE sexo = 'F' AND lideranca = 'Sim') * 100.0
             / COUNT(*) FILTER (WHERE lideranca = 'Sim'), 1)           AS mulheres_lideranca_pct
FROM vw_quadro_ativo;

-- Headcount por área, nível e tempo de casa (com % do total)
CREATE OR REPLACE VIEW vw_headcount_area AS
SELECT area, COUNT(*) AS headcount, ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1) AS participacao_pct
FROM vw_quadro_ativo GROUP BY area ORDER BY headcount DESC;

CREATE OR REPLACE VIEW vw_headcount_nivel AS
SELECT ordem_nivel, nivel, lideranca, COUNT(*) AS headcount,
       ROUND(COUNT(*) FILTER (WHERE sexo = 'F') * 100.0 / COUNT(*), 1) AS mulheres_pct
FROM vw_quadro_ativo GROUP BY ordem_nivel, nivel, lideranca ORDER BY ordem_nivel;

CREATE OR REPLACE VIEW vw_tempo_casa AS
SELECT faixa_tempo_casa, COUNT(*) AS headcount
FROM vw_quadro_ativo GROUP BY faixa_tempo_casa ORDER BY faixa_tempo_casa;

-- ---------------------------------------------------------------------
-- 4. Turnover anualizado por área (2026)
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_turnover_area AS
WITH fins AS (
    SELECT ano_mes, MAX(data) AS fim FROM d_calendario
    WHERE ano = 2026 AND data <= DATE '2026-11-30' GROUP BY ano_mes
), hc AS (   -- headcount médio de cada área (média das fotos de fim de mês)
    SELECT f.id_area, AVG(cnt) AS headcount_medio
    FROM (SELECT fu.id_area, fi.ano_mes, COUNT(*) AS cnt
          FROM fins fi JOIN d_funcionario fu
            ON fu.data_admissao <= fi.fim AND (fu.data_desligamento IS NULL OR fu.data_desligamento > fi.fim)
          GROUP BY fu.id_area, fi.ano_mes) f
    GROUP BY f.id_area
), des AS (
    SELECT id_area, COUNT(*) AS desligamentos FROM d_funcionario
    WHERE data_desligamento BETWEEN DATE '2026-01-01' AND DATE '2026-11-30' GROUP BY id_area
)
SELECT a.area, des.desligamentos,
       ROUND(des.desligamentos / hc.headcount_medio * 12 / 11 * 100, 1) AS turnover_anualizado_pct,
       CASE WHEN des.desligamentos / hc.headcount_medio * 12 / 11 <= (SELECT meta FROM d_metas WHERE indicador = 'Turnover anualizado')
            THEN 'Dentro da meta' ELSE 'Fora da meta' END AS situacao
FROM d_area a JOIN hc USING (id_area) JOIN des USING (id_area)
ORDER BY turnover_anualizado_pct DESC;

-- ---------------------------------------------------------------------
-- 5. Motivos de desligamento e tempo de casa de quem saiu (2026)
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_motivos_desligamento AS
SELECT tipo_desligamento, motivo_desligamento, COUNT(*) AS desligamentos,
       ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1) AS participacao_pct
FROM d_funcionario
WHERE data_desligamento BETWEEN DATE '2026-01-01' AND DATE '2026-11-30'
GROUP BY tipo_desligamento, motivo_desligamento
ORDER BY desligamentos DESC;

CREATE OR REPLACE VIEW vw_desligamento_tempo_casa AS
SELECT CASE WHEN data_desligamento - data_admissao <= 90   THEN '1. Até 90 dias'
            WHEN data_desligamento - data_admissao <= 365  THEN '2. 3 a 12 meses'
            WHEN data_desligamento - data_admissao <= 730  THEN '3. 1 a 2 anos'
            WHEN data_desligamento - data_admissao <= 1825 THEN '4. 2 a 5 anos'
            ELSE '5. Mais de 5 anos' END AS tempo_de_casa,
       COUNT(*) AS desligamentos
FROM d_funcionario
WHERE data_desligamento BETWEEN DATE '2026-01-01' AND DATE '2026-11-30'
GROUP BY 1 ORDER BY 1;

-- Recrutamento por fonte (admissões de 2026)
CREATE OR REPLACE VIEW vw_recrutamento_fonte AS
SELECT fonte_recrutamento, COUNT(*) AS admissoes, ROUND(AVG(dias_para_contratar), 1) AS dias_para_contratar
FROM d_funcionario
WHERE data_admissao BETWEEN DATE '2026-01-01' AND DATE '2026-11-30'
GROUP BY fonte_recrutamento ORDER BY admissoes DESC;

-- ---------------------------------------------------------------------
-- 6. Absenteísmo (mensal, por área e por motivo) e horas extras
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_absenteismo_mensal AS
SELECT ano_mes, ROUND(SUM(horas_ausentes) / SUM(horas_previstas) * 100, 2) AS absenteismo_pct
FROM f_absenteismo GROUP BY ano_mes ORDER BY ano_mes;

CREATE OR REPLACE VIEW vw_absenteismo_area AS
SELECT fu.area, ROUND(SUM(ab.horas_ausentes) / SUM(ab.horas_previstas) * 100, 2) AS absenteismo_pct
FROM f_absenteismo ab JOIN vw_funcionarios fu USING (id_funcionario)
WHERE ab.ano_mes BETWEEN '2026-01' AND '2026-11'
GROUP BY fu.area ORDER BY absenteismo_pct DESC;

CREATE OR REPLACE VIEW vw_absenteismo_motivo AS
SELECT motivo_principal, ROUND(SUM(horas_ausentes) * 100.0 / SUM(SUM(horas_ausentes)) OVER (), 1) AS participacao_pct
FROM f_absenteismo
WHERE ano_mes BETWEEN '2026-01' AND '2026-11' AND motivo_principal IS NOT NULL
GROUP BY motivo_principal ORDER BY participacao_pct DESC;

CREATE OR REPLACE VIEW vw_horas_extras AS
SELECT he.ano_mes, fu.area, SUM(he.horas_extras) AS horas, ROUND(SUM(he.valor_horas_extras), 2) AS custo
FROM f_horas_extras he JOIN vw_funcionarios fu USING (id_funcionario)
GROUP BY he.ano_mes, fu.area ORDER BY he.ano_mes, custo DESC;

-- ---------------------------------------------------------------------
-- 7. Folha, salário por nível e equidade de gênero (nov/2026)
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_custo_folha_mensal AS
SELECT ano_mes,
       ROUND(SUM(salario), 2) AS salario, ROUND(SUM(encargos), 2) AS encargos,
       ROUND(SUM(beneficios), 2) AS beneficios, ROUND(SUM(horas_extras), 2) AS horas_extras,
       ROUND(SUM(salario + encargos + beneficios + horas_extras), 2) AS custo_total,
       COUNT(*) AS colaboradores,
       ROUND(SUM(salario + encargos + beneficios + horas_extras) / COUNT(*), 2) AS custo_por_colaborador
FROM f_folha GROUP BY ano_mes ORDER BY ano_mes;

CREATE OR REPLACE VIEW vw_equidade_salarial AS
SELECT fu.ordem_nivel, fu.nivel,
       ROUND(AVG(fo.salario), 2)                              AS salario_medio,
       ROUND(MIN(fo.salario), 2)                              AS salario_minimo,
       ROUND(MAX(fo.salario), 2)                              AS salario_maximo,
       ROUND(AVG(fo.salario) FILTER (WHERE fu.sexo = 'F'), 2) AS salario_medio_mulheres,
       ROUND(AVG(fo.salario) FILTER (WHERE fu.sexo = 'M'), 2) AS salario_medio_homens,
       ROUND((AVG(fo.salario) FILTER (WHERE fu.sexo = 'F') / AVG(fo.salario) FILTER (WHERE fu.sexo = 'M') - 1) * 100, 1) AS diferenca_pct
FROM f_folha fo JOIN vw_funcionarios fu USING (id_funcionario)
WHERE fo.ano_mes = '2026-11'
GROUP BY fu.ordem_nivel, fu.nivel ORDER BY fu.ordem_nivel;

-- ---------------------------------------------------------------------
-- 8. Treinamento per capita por área x meta
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_treinamento_area AS
SELECT fu.area, ROUND(AVG(t.horas_treinamento), 1) AS horas_per_capita,
       CASE WHEN AVG(t.horas_treinamento) >= (SELECT meta FROM d_metas WHERE indicador = 'Horas de treinamento per capita (ano)')
            THEN 'Dentro da meta' ELSE 'Abaixo da meta' END AS situacao
FROM f_treinamento t JOIN vw_funcionarios fu USING (id_funcionario)
WHERE t.ano = 2026
GROUP BY fu.area ORDER BY horas_per_capita DESC;
