-- =====================================================================
-- 03 - Views com os indicadores do dashboard
-- Cada view alimenta um visual do Power BI.
-- Período de análise: Jan a Nov, comparando 2026 com 2025.
-- =====================================================================
SET search_path TO rubra;

-- Base analítica: fato de vendas já unida às dimensões
CREATE OR REPLACE VIEW vw_vendas AS
SELECT v.*,
       c.ano, c.mes, c.ano_mes, c.trimestre,
       p.produto, p.marca, p.categoria, p.zero_acucar, p.embalagem,
       r.uf, r.regiao,
       ca.canal, ca.tipo_canal
FROM f_vendas v
JOIN d_calendario c  ON c.data        = v.data
JOIN d_produto    p  ON p.id_produto  = v.id_produto
JOIN d_cliente    cl ON cl.id_cliente = v.id_cliente
JOIN d_regiao     r  ON r.id_regiao   = cl.id_regiao
JOIN d_canal      ca ON ca.id_canal   = cl.id_canal;

-- ---------------------------------------------------------------------
-- 1. KPIs do ano (Jan-Nov) com comparação ao ano anterior
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_kpis AS
WITH base AS (
    SELECT ano,
           SUM(receita_liquida)                                  AS receita_liquida,
           SUM(receita_bruta)                                    AS receita_bruta,
           SUM(custo_total)                                      AS custo,
           SUM(litros)                                           AS litros,
           COUNT(*)                                              AS pedidos,
           COUNT(DISTINCT id_cliente)                            AS clientes_ativos,
           SUM(receita_liquida) FILTER (WHERE zero_acucar = 'Sim' AND categoria <> 'Água') AS receita_zero,
           SUM(receita_liquida) FILTER (WHERE categoria <> 'Água') AS receita_refrigerantes
    FROM vw_vendas
    WHERE mes <= 11
    GROUP BY ano
)
SELECT b.ano,
       ROUND(b.receita_liquida, 2)                                         AS receita_liquida,
       ROUND(b.litros, 0)                                                  AS litros,
       ROUND((b.receita_liquida - b.custo) / b.receita_liquida * 100, 1)   AS margem_bruta_pct,
       b.pedidos,
       ROUND(b.receita_liquida / b.pedidos, 2)                             AS ticket_medio,
       b.clientes_ativos,
       ROUND((1 - b.receita_liquida / b.receita_bruta) * 100, 1)           AS desconto_medio_pct,
       ROUND(b.receita_liquida / b.litros, 2)                              AS preco_por_litro,
       ROUND(b.receita_zero / b.receita_refrigerantes * 100, 1)            AS mix_zero_pct,
       ROUND((b.receita_liquida / LAG(b.receita_liquida) OVER (ORDER BY b.ano) - 1) * 100, 1) AS receita_yoy_pct,
       ROUND((b.litros / LAG(b.litros) OVER (ORDER BY b.ano) - 1) * 100, 1)                   AS litros_yoy_pct,
       ROUND(b.receita_liquida / NULLIF(m.meta, 0) * 100, 1)              AS atingimento_meta_pct
FROM base b
LEFT JOIN (SELECT LEFT(ano_mes, 4)::INT AS ano, SUM(meta_receita_liquida) AS meta
           FROM f_metas WHERE RIGHT(ano_mes, 2)::INT <= 11 GROUP BY 1) m ON m.ano = b.ano;

-- ---------------------------------------------------------------------
-- 2. Receita mensal x meta x ano anterior
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_receita_mensal AS
SELECT c.mes,
       ROUND(SUM(v.receita_liquida) FILTER (WHERE c.ano = 2026), 0) AS receita_2026,
       ROUND(SUM(v.receita_liquida) FILTER (WHERE c.ano = 2025), 0) AS receita_2025,
       (SELECT ROUND(SUM(meta_receita_liquida), 0) FROM f_metas m
         WHERE m.ano_mes = '2026-' || LPAD(c.mes::TEXT, 2, '0'))     AS meta_2026
FROM d_calendario c
LEFT JOIN f_vendas v ON v.data = c.data
WHERE c.ano IN (2025, 2026)
GROUP BY c.mes
ORDER BY c.mes;

-- ---------------------------------------------------------------------
-- 3. Participação por categoria (2026)
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_categoria AS
SELECT categoria,
       ROUND(SUM(receita_liquida), 0) AS receita,
       ROUND(SUM(receita_liquida) * 100.0 / SUM(SUM(receita_liquida)) OVER (), 1) AS participacao_pct
FROM vw_vendas
WHERE ano = 2026
GROUP BY categoria
ORDER BY receita DESC;

-- ---------------------------------------------------------------------
-- 4. Ranking de SKUs com crescimento contra o ano anterior
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_ranking_sku AS
WITH sku AS (
    SELECT produto, zero_acucar,
           SUM(receita_liquida) FILTER (WHERE ano = 2026)            AS receita_2026,
           SUM(receita_liquida) FILTER (WHERE ano = 2025 AND mes <= 11) AS receita_2025,
           SUM(litros)          FILTER (WHERE ano = 2026)            AS litros_2026
    FROM vw_vendas
    GROUP BY produto, zero_acucar
)
SELECT RANK() OVER (ORDER BY receita_2026 DESC)          AS posicao,
       produto, zero_acucar,
       ROUND(receita_2026, 0)                            AS receita_2026,
       ROUND(litros_2026, 0)                             AS litros_2026,
       ROUND((receita_2026 / NULLIF(receita_2025, 0) - 1) * 100, 1) AS crescimento_pct
FROM sku
ORDER BY posicao;

-- ---------------------------------------------------------------------
-- 5. Região: receita, crescimento, margem e atingimento da meta
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_regiao AS
WITH r AS (
    SELECT regiao,
           SUM(receita_liquida) FILTER (WHERE ano = 2026)               AS receita_2026,
           SUM(custo_total)     FILTER (WHERE ano = 2026)               AS custo_2026,
           SUM(receita_liquida) FILTER (WHERE ano = 2025 AND mes <= 11) AS receita_2025
    FROM vw_vendas GROUP BY regiao
), m AS (
    SELECT regiao, SUM(meta_receita_liquida) AS meta
    FROM f_metas WHERE ano_mes BETWEEN '2026-01' AND '2026-11' GROUP BY regiao
)
SELECT r.regiao,
       ROUND(r.receita_2026, 0)                                    AS receita_2026,
       ROUND((r.receita_2026 / r.receita_2025 - 1) * 100, 1)       AS crescimento_pct,
       ROUND((r.receita_2026 - r.custo_2026) / r.receita_2026 * 100, 1) AS margem_pct,
       ROUND(r.receita_2026 / m.meta * 100, 1)                     AS atingimento_meta_pct
FROM r JOIN m USING (regiao)
ORDER BY receita_2026 DESC;

-- ---------------------------------------------------------------------
-- 6. Ranking de estados (Top 12)
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_ranking_uf AS
SELECT uf, regiao, ROUND(SUM(receita_liquida), 0) AS receita_2026,
       DENSE_RANK() OVER (ORDER BY SUM(receita_liquida) DESC) AS posicao
FROM vw_vendas WHERE ano = 2026
GROUP BY uf, regiao
ORDER BY posicao
LIMIT 12;

-- ---------------------------------------------------------------------
-- 7. Canais: receita, crescimento, margem e desconto
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_canal AS
SELECT canal, tipo_canal,
       ROUND(SUM(receita_liquida) FILTER (WHERE ano = 2026), 0) AS receita_2026,
       ROUND((SUM(receita_liquida) FILTER (WHERE ano = 2026)
            / SUM(receita_liquida) FILTER (WHERE ano = 2025 AND mes <= 11) - 1) * 100, 1) AS crescimento_pct,
       ROUND((SUM(receita_liquida - custo_total) FILTER (WHERE ano = 2026)
            / SUM(receita_liquida) FILTER (WHERE ano = 2026)) * 100, 1)                    AS margem_pct,
       ROUND((1 - SUM(receita_liquida) FILTER (WHERE ano = 2026)
                / SUM(receita_bruta)  FILTER (WHERE ano = 2026)) * 100, 1)                 AS desconto_pct
FROM vw_vendas
GROUP BY canal, tipo_canal
ORDER BY receita_2026 DESC;

-- ---------------------------------------------------------------------
-- 8. Embalagens: receita, participação e preço por litro
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_embalagem AS
SELECT embalagem,
       ROUND(SUM(receita_liquida), 0)                                              AS receita_2026,
       ROUND(SUM(receita_liquida) * 100.0 / SUM(SUM(receita_liquida)) OVER (), 1)  AS participacao_pct,
       ROUND(SUM(receita_liquida) / SUM(litros), 2)                                AS preco_por_litro
FROM vw_vendas WHERE ano = 2026
GROUP BY embalagem
ORDER BY receita_2026 DESC;

-- ---------------------------------------------------------------------
-- 9. Mix zero açúcar por trimestre (refrigerantes, sem água)
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_mix_zero_trimestre AS
SELECT ano || ' ' || trimestre AS periodo,
       ROUND(SUM(receita_liquida) FILTER (WHERE zero_acucar = 'Sim') * 100.0 / SUM(receita_liquida), 1) AS mix_zero_pct
FROM vw_vendas
WHERE categoria <> 'Água'
GROUP BY ano, trimestre
ORDER BY ano, trimestre;

-- ---------------------------------------------------------------------
-- 10. Índice de sazonalidade (litros do mês / média mensal da região x 100)
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_sazonalidade AS
WITH mensal AS (
    SELECT regiao, mes, SUM(litros) AS litros
    FROM vw_vendas WHERE ano IN (2024, 2025)
    GROUP BY regiao, mes
)
SELECT regiao, mes,
       ROUND(litros / AVG(litros) OVER (PARTITION BY regiao) * 100, 0) AS indice_sazonal
FROM mensal
ORDER BY regiao, mes;
