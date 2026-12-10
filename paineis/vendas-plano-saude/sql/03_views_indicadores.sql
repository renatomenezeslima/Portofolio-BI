-- =====================================================================
-- 03 - Views com os indicadores do dashboard
-- Período de análise: Jan a Nov de 2026, comparado com Jan a Nov de 2025.
-- =====================================================================
SET search_path TO vidaplena;

-- Base analítica: contratos com todas as dimensões
CREATE OR REPLACE VIEW vw_contratos AS
SELECT ct.*,
       c.ano, c.mes, c.ano_mes,
       v.vendedor, v.equipe, v.senioridade,
       ca.canal, ci.cidade, ci.uf, ci.regional,
       mo.modalidade, p.linha, p.acomodacao, p.coparticipacao
FROM f_contratos ct
JOIN d_calendario c  ON c.data           = ct.data_venda
JOIN d_vendedor   v  ON v.id_vendedor    = ct.id_vendedor
JOIN d_canal      ca ON ca.id_canal      = ct.id_canal
JOIN d_cidade     ci ON ci.id_cidade     = ct.id_cidade
JOIN d_modalidade mo ON mo.id_modalidade = ct.id_modalidade
JOIN d_produto    p  ON p.id_produto     = ct.id_produto;

-- ---------------------------------------------------------------------
-- 1. KPIs do ano com metas e comparação ao ano anterior
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_kpis AS
WITH vendas AS (
    SELECT ano,
           SUM(mensalidade_liquida)                                   AS mensalidade,
           SUM(qtd_vidas)                                             AS vidas,
           COUNT(*)                                                   AS contratos,
           COUNT(*) FILTER (WHERE cancelado_90d = 'Sim')              AS cancelados_90d
    FROM vw_contratos WHERE mes <= 11 GROUP BY ano
), metas AS (
    SELECT LEFT(ano_mes, 4)::INT AS ano, SUM(meta_mensalidade) AS meta_mensalidade, SUM(meta_vidas) AS meta_vidas
    FROM f_metas WHERE RIGHT(ano_mes, 2)::INT <= 11 GROUP BY 1
), funil AS (
    SELECT LEFT(ano_mes, 4)::INT AS ano, SUM(leads) AS leads, SUM(contratos) AS contratos_funil
    FROM f_funil WHERE RIGHT(ano_mes, 2)::INT <= 11 GROUP BY 1
)
SELECT v.ano,
       ROUND(v.mensalidade, 2)                                          AS mensalidade_vendida,
       ROUND(v.mensalidade * 12, 2)                                     AS receita_anualizada,
       v.vidas, v.contratos,
       ROUND(v.mensalidade / v.vidas, 2)                                AS ticket_por_vida,
       ROUND(v.vidas::NUMERIC / v.contratos, 1)                         AS vidas_por_contrato,
       ROUND(v.mensalidade / m.meta_mensalidade * 100, 1)               AS meta_mensalidade_pct,
       ROUND(v.vidas::NUMERIC / m.meta_vidas * 100, 1)                  AS meta_vidas_pct,
       ROUND(f.contratos_funil::NUMERIC / f.leads * 100, 1)             AS conversao_pct,
       ROUND(v.cancelados_90d::NUMERIC / v.contratos * 100, 1)          AS cancelamento_90d_pct,
       ROUND((v.mensalidade / LAG(v.mensalidade) OVER (ORDER BY v.ano) - 1) * 100, 1) AS mensalidade_yoy_pct
FROM vendas v JOIN metas m USING (ano) JOIN funil f USING (ano);

-- ---------------------------------------------------------------------
-- 2. Mensalidade mensal x meta x ano anterior, com % acumulado da meta
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_mensal AS
WITH real AS (
    SELECT mes,
           SUM(mensalidade_liquida) FILTER (WHERE ano = 2026) AS real_2026,
           SUM(mensalidade_liquida) FILTER (WHERE ano = 2025) AS real_2025
    FROM vw_contratos GROUP BY mes
), meta AS (
    SELECT RIGHT(ano_mes, 2)::INT AS mes, SUM(meta_mensalidade) AS meta_2026
    FROM f_metas WHERE ano_mes LIKE '2026-%' GROUP BY 1
)
SELECT m.mes,
       ROUND(r.real_2026, 0) AS mensalidade_2026,
       ROUND(r.real_2025, 0) AS mensalidade_2025,
       ROUND(m.meta_2026, 0) AS meta_2026,
       ROUND(SUM(r.real_2026) OVER (ORDER BY m.mes) / SUM(m.meta_2026) OVER (ORDER BY m.mes) * 100, 1) AS meta_acumulada_pct
FROM meta m LEFT JOIN real r USING (mes)
ORDER BY m.mes;

-- ---------------------------------------------------------------------
-- 3. Ranking de vendedores com meta e farol
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_ranking_vendedores AS
WITH real AS (
    SELECT id_vendedor, vendedor, equipe,
           SUM(mensalidade_liquida) AS mensalidade, SUM(qtd_vidas) AS vidas, COUNT(*) AS contratos
    FROM vw_contratos WHERE ano = 2026 GROUP BY id_vendedor, vendedor, equipe
), meta AS (
    SELECT id_vendedor, SUM(meta_mensalidade) AS meta, SUM(meta_vidas) AS meta_vidas
    FROM f_metas WHERE ano_mes BETWEEN '2026-01' AND '2026-11' GROUP BY id_vendedor
)
SELECT RANK() OVER (ORDER BY r.mensalidade DESC) AS posicao,
       r.vendedor, r.equipe,
       ROUND(r.mensalidade, 0) AS mensalidade, r.vidas, r.contratos,
       ROUND(m.meta, 0)        AS meta,
       ROUND(r.mensalidade / m.meta * 100, 1) AS meta_pct,
       CASE WHEN r.mensalidade >= m.meta        THEN 'Verde'
            WHEN r.mensalidade >= m.meta * 0.9  THEN 'Amarelo'
            ELSE 'Vermelho' END                AS farol,
       CASE RANK() OVER (ORDER BY r.mensalidade DESC)
            WHEN 1 THEN '🥇' WHEN 2 THEN '🥈' WHEN 3 THEN '🥉' END AS medalha
FROM real r JOIN meta m USING (id_vendedor)
ORDER BY posicao;

-- ---------------------------------------------------------------------
-- 4. Equipes: realizado x meta (mensalidade e vidas)
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_equipes AS
SELECT v.equipe,
       ROUND(SUM(r.mensalidade), 0)                        AS mensalidade,
       ROUND(SUM(m.meta), 0)                               AS meta_mensalidade,
       ROUND(SUM(r.mensalidade) / SUM(m.meta) * 100, 1)    AS meta_mensalidade_pct,
       SUM(r.vidas)                                        AS vidas,
       SUM(m.meta_vidas)                                   AS meta_vidas,
       ROUND(SUM(r.vidas)::NUMERIC / SUM(m.meta_vidas) * 100, 1) AS meta_vidas_pct
FROM d_vendedor v
LEFT JOIN (SELECT id_vendedor, SUM(mensalidade_liquida) AS mensalidade, SUM(qtd_vidas) AS vidas
           FROM vw_contratos WHERE ano = 2026 GROUP BY id_vendedor) r USING (id_vendedor)
JOIN (SELECT id_vendedor, SUM(meta_mensalidade) AS meta, SUM(meta_vidas) AS meta_vidas
      FROM f_metas WHERE ano_mes BETWEEN '2026-01' AND '2026-11' GROUP BY id_vendedor) m USING (id_vendedor)
GROUP BY v.equipe
ORDER BY meta_mensalidade_pct DESC;

-- ---------------------------------------------------------------------
-- 5. Funil comercial por canal
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_funil AS
SELECT ca.canal,
       SUM(f.leads) AS leads, SUM(f.cotacoes) AS cotacoes, SUM(f.propostas) AS propostas, SUM(f.contratos) AS contratos,
       ROUND(SUM(f.cotacoes)  * 100.0 / SUM(f.leads), 1)     AS lead_para_cotacao_pct,
       ROUND(SUM(f.propostas) * 100.0 / SUM(f.cotacoes), 1)  AS cotacao_para_proposta_pct,
       ROUND(SUM(f.contratos) * 100.0 / SUM(f.propostas), 1) AS proposta_para_contrato_pct,
       ROUND(SUM(f.contratos) * 100.0 / SUM(f.leads), 1)     AS conversao_total_pct
FROM f_funil f JOIN d_canal ca USING (id_canal)
WHERE f.ano_mes LIKE '2026-%'
GROUP BY ROLLUP (ca.canal)          -- a linha com canal nulo é o total
ORDER BY ca.canal NULLS LAST;

-- ---------------------------------------------------------------------
-- 6. Canais: mensalidade, crescimento, conversão e comissão
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_canais AS
SELECT canal,
       ROUND(SUM(mensalidade_liquida) FILTER (WHERE ano = 2026), 0)          AS mensalidade_2026,
       SUM(qtd_vidas) FILTER (WHERE ano = 2026)                              AS vidas,
       COUNT(*)       FILTER (WHERE ano = 2026)                              AS contratos,
       ROUND((SUM(mensalidade_liquida) FILTER (WHERE ano = 2026)
            / SUM(mensalidade_liquida) FILTER (WHERE ano = 2025 AND mes <= 11) - 1) * 100, 1) AS crescimento_pct,
       ROUND(SUM(comissao) FILTER (WHERE ano = 2026)
            / SUM(mensalidade_liquida) FILTER (WHERE ano = 2026), 1)         AS comissao_x_1a_mensalidade
FROM vw_contratos
GROUP BY canal
ORDER BY mensalidade_2026 DESC;

-- ---------------------------------------------------------------------
-- 7. Modalidade e cancelamento precoce
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_modalidade AS
SELECT modalidade,
       ROUND(SUM(mensalidade_liquida), 0)                                            AS mensalidade,
       ROUND(SUM(mensalidade_liquida) * 100.0 / SUM(SUM(mensalidade_liquida)) OVER (), 1) AS participacao_pct,
       SUM(qtd_vidas)                                                                AS vidas,
       COUNT(*)                                                                      AS contratos,
       ROUND(COUNT(*) FILTER (WHERE cancelado_90d = 'Sim') * 100.0 / COUNT(*), 1)    AS cancelamento_90d_pct
FROM vw_contratos WHERE ano = 2026
GROUP BY modalidade
ORDER BY mensalidade DESC;

-- ---------------------------------------------------------------------
-- 8. Linha de produto x acomodação e ticket por vida
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_produtos AS
SELECT linha, acomodacao,
       ROUND(SUM(mensalidade_liquida), 0)                  AS mensalidade,
       SUM(qtd_vidas)                                      AS vidas,
       ROUND(SUM(mensalidade_liquida) / SUM(qtd_vidas), 2) AS ticket_por_vida
FROM vw_contratos WHERE ano = 2026
GROUP BY GROUPING SETS ((linha, acomodacao), (linha))   -- detalhe e subtotal por linha
ORDER BY linha, acomodacao NULLS LAST;

-- ---------------------------------------------------------------------
-- 9. Pirâmide etária (faixas da ANS) e ticket por faixa
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_piramide AS
SELECT fx.ordem, fx.faixa_etaria,
       COUNT(*) FILTER (WHERE vi.sexo = 'F') AS mulheres,
       COUNT(*) FILTER (WHERE vi.sexo = 'M') AS homens,
       ROUND(AVG(vi.mensalidade), 2)         AS ticket_medio
FROM f_vidas vi
JOIN f_contratos    ct ON ct.id_contrato = vi.id_contrato
JOIN d_faixa_etaria fx ON fx.id_faixa    = vi.id_faixa
WHERE EXTRACT(YEAR FROM ct.data_venda) = 2026
GROUP BY fx.ordem, fx.faixa_etaria
ORDER BY fx.ordem;

-- ---------------------------------------------------------------------
-- 10. Cidades e regionais: ranking e crescimento
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_cidades AS
SELECT DENSE_RANK() OVER (ORDER BY SUM(mensalidade_liquida) FILTER (WHERE ano = 2026) DESC) AS posicao,
       cidade, uf, regional,
       ROUND(SUM(mensalidade_liquida) FILTER (WHERE ano = 2026), 0) AS mensalidade_2026,
       ROUND((SUM(mensalidade_liquida) FILTER (WHERE ano = 2026)
            / SUM(mensalidade_liquida) FILTER (WHERE ano = 2025 AND mes <= 11) - 1) * 100, 1) AS crescimento_pct
FROM vw_contratos
GROUP BY cidade, uf, regional
ORDER BY posicao;

-- 11. Mapa de calor: vidas por regional e mês
CREATE OR REPLACE VIEW vw_vidas_regional_mes AS
SELECT regional, mes, SUM(qtd_vidas) AS vidas
FROM vw_contratos WHERE ano = 2026
GROUP BY regional, mes
ORDER BY regional, mes;
