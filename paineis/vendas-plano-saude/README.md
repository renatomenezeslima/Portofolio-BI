<div align="center">

# 🩺 Vendas de Planos de Saúde | A2 Corretora Prime

**A2 Corretora Prime · metas, rankings, funil de vendas, perfil das vidas, canais e regiões**

<img src="https://img.shields.io/badge/Power%20BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black"/>
<img src="https://img.shields.io/badge/DAX-F2C811?style=for-the-badge&logo=powerbi&logoColor=black"/>
<img src="https://img.shields.io/badge/PostgreSQL-4169E1?style=for-the-badge&logo=postgresql&logoColor=white"/>
<img src="https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=databricks&logoColor=white"/>
<img src="https://img.shields.io/badge/Star%20Schema-6A1B9A?style=for-the-badge&logo=databricks&logoColor=white"/>

</div>


---

## 🎨 Identidade visual

Paleta **lilás e dourado sobre fundo branco**: roxo `#4B2E83` (menu e destaques), lilás `#6E4BB5` e `#A98BDB` (séries e barras), dourado `#C9A227` (meta, contratos fechados e 1º lugar) e fundo `#F7F5FB`. Verde, amarelo e vermelho ficam só no farol das metas.

---

## 🎯 Contexto

A **A2 Corretora Prime** é uma corretora de planos de saúde com atuação na Paraíba, em expansão para o Rio Grande do Norte e Pernambuco. Ela comercializa planos de quatro linhas (Essencial, Clássico, Premium e Executivo) por **quatro canais** (rede de parceiros, equipe própria, digital e administradoras de benefícios) e em **quatro modalidades** (individual/familiar, PME, empresarial e coletivo por adesão).

### Perguntas que o dashboard responde

1. **Estamos batendo a meta** de mensalidade vendida e de vidas?
2. **Quem são os melhores vendedores e equipes**, e quem está abaixo da meta?
3. **Onde o funil perde mais clientes**, de lead até contrato?
4. **Que produtos vendemos** e qual é o **perfil etário** das vidas?
5. **Qual canal traz mais receita**, qual converte melhor e quanto custa em comissão?
6. **Quais cidades e regionais crescem mais?**
7. **A venda é de qualidade?** Quantos contratos cancelam nos primeiros 90 dias?

---

## 📊 Páginas do dashboard

### 1. Visão Comercial

![Visão Comercial](img/01-visao-comercial.png)

| Visual | O que mostra |
|---|---|
| **6 KPIs** | Mensalidade vendida, % da meta (com barra de progresso), vidas vendidas × meta, contratos, ticket médio por vida e cancelamento em 90 dias, todos comparados com 2025 |
| **Mensalidade por mês** | Colunas de 2026 × linha da meta × linha de 2025 |
| **Funil comercial** | Leads → cotações → propostas → contratos, com a conversão de cada etapa |
| **Vendas por modalidade** | Rosca com a % da mensalidade, mais as vidas e os contratos de cada modalidade |
| **Atingimento acumulado** | Evolução mês a mês do % da meta acumulada, com a linha de 100% |
| **Top 5 vendedores** | Mensalidade, vidas e % da meta individual com farol |

### 2. Metas e Ranking

![Metas e Ranking](img/02-metas-e-ranking.png)

| Visual | O que mostra |
|---|---|
| **Ranking de vendedores** | Os 22 primeiros, com equipe, mensalidade, vidas, meta e farol do % da meta |
| **Pódio do ano** | Os 3 maiores vendedores em destaque |
| **Equipes: realizado × meta** | Barra colorida pelo farol e traço da meta |
| **Atingimento por equipe** | % da meta em mensalidade e em vidas, lado a lado |

### 3. Produtos e Vidas

![Produtos e Vidas](img/03-produtos-e-vidas.png)

| Visual | O que mostra |
|---|---|
| **Pirâmide etária** | Vidas vendidas por faixa da ANS, mulheres × homens |
| **Mensalidade por linha** | Essencial, Clássico, Premium e Executivo, por acomodação (enfermaria × apartamento) |
| **Ticket por faixa etária** | Curva da mensalidade média por vida em cada faixa da ANS |
| **Ticket por linha** | Vidas, mensalidade e ticket de cada linha de produto, com card de insight |
| **Cancelamento precoce** | % de contratos cancelados em até 90 dias por modalidade |

### 4. Canais e Regiões

![Canais e Regiões](img/04-canais-e-regioes.png)

| Visual | O que mostra |
|---|---|
| **Desempenho por canal** | Mensalidade, vidas, contratos, vidas por contrato, crescimento, conversão e comissão |
| **Ranking de cidades** | Top 10 cidades com crescimento contra 2025 |
| **Conversão por canal** | Contratos ÷ leads, com o volume de leads de cada canal |
| **Mapa de calor** | Vidas vendidas por regional e mês |
| **Crescimento por regional** | 2026 × 2025 |

**Filtros em todas as páginas:** Ano, Período, Regional, Canal e Modalidade.
**Navegação:** menu lateral com Executivo, Metas e Ranking, Produtos e Vidas, Canais e Regiões e Sobre.

---

## 💡 Principais insights

| # | Insight |
|---|---|
| 1 | A **meta de mensalidade foi batida (101,1%)**, mas a **meta de vidas não (92,0%)**: a receita veio de um **ticket médio maior (+12,9%)**, e não de mais vidas. |
| 2 | O canal **Digital** mais que dobrou (**+115%**) e é o que mais gera leads, mas converte só **3,4%**. Há espaço para melhorar a jornada on-line. |
| 3 | **Administradoras de benefícios** têm a **melhor conversão (17,3%)**, com o menor volume de leads. |
| 4 | **Equipe Digital (167%)** e **Equipe Potiguar (104%)** bateram a meta. **Borborema (83%)** ficou no vermelho. |
| 5 | O **cancelamento em 90 dias** caiu de **5,0% para 3,6%**, mas o **Individual/Familiar (5,6%)** ainda é o ponto de atenção. |
| 6 | **Capital (+48%)** e **Expansão RN/PE (+40%)** são as regionais que mais cresceram. |

---

## 🧱 Modelo de dados (Star Schema)

```
                        ┌──────────────┐
                        │ dCalendario  │
                        └──────┬───────┘
 ┌─────────────┐      ┌────────┴────────┐      ┌──────────────┐
 │ dVendedor   ├──────┤   fContratos    ├──────┤ dProduto     │
 └──────┬──────┘      │  (1 linha por   │      └──────────────┘
        │             │   contrato)     ├──────┤ dModalidade  │
 ┌──────┴──────┐      │                 ├──────┤ dCanal       │
 │  fMetas     │      └────────┬────────┘      ├──────────────┤
 └─────────────┘               │               │ dCidade      │
                      ┌────────┴────────┐      └──────────────┘
                      │    fVidas       ├──────┤ dFaixaEtaria │
                      │ (1 linha/vida)  │      └──────────────┘
                      └─────────────────┘
 ┌─────────────┐
 │  fFunil     │── dCanal · dCalendario (ano_mes)
 └─────────────┘
```

### 📁 Tabelas ([`dados/`](dados/))

| Tabela | Tipo | Linhas | Grão |
|---|---|---:|---|
| `fContratos.csv` | Fato | 12.068 | Um contrato vendido |
| `fVidas.csv` | Fato | 118.031 | Uma vida (beneficiário) de um contrato |
| `fMetas.csv` | Fato | 720 | Meta de vidas e de mensalidade por vendedor e mês |
| `fFunil.csv` | Fato | 92 | Leads, cotações, propostas e contratos por canal e mês |
| `dVendedor.csv` | Dimensão | 30 | Vendedor, equipe e senioridade |
| `dProduto.csv` | Dimensão | 12 | Linha, acomodação, coparticipação e abrangência |
| `dModalidade.csv` | Dimensão | 4 | Individual/Familiar, PME, Empresarial e Adesão |
| `dCanal.csv` | Dimensão | 4 | Canais de venda |
| `dCidade.csv` | Dimensão | 11 | Cidade, UF e regional |
| `dFaixaEtaria.csv` | Dimensão | 10 | Faixas etárias da ANS |
| `dCalendario.csv` | Dimensão | 730 | Datas de 2025 e 2026 |

### 📖 Dicionário de dados: fContratos

| Coluna | Descrição |
|---|---|
| `id_contrato` | Identificador do contrato |
| `data_venda` | Data da assinatura |
| `id_vendedor`, `id_canal`, `id_cidade`, `id_modalidade`, `id_produto` | Chaves das dimensões |
| `qtd_vidas` | Quantidade de beneficiários do contrato |
| `mensalidade_bruta` | Soma das mensalidades das vidas, antes do desconto |
| `desconto_pct` | Desconto comercial concedido (%) |
| `mensalidade_liquida` | Mensalidade após o desconto (**base dos indicadores de receita**) |
| `comissao` | Comissão paga ao canal |
| `cancelado_90d` | "Sim" se o contrato foi cancelado em até 90 dias |

---

## 🧮 Medidas DAX

```DAX
-- ===== Base =====
Mensalidade Vendida = SUM ( fContratos[mensalidade_liquida] )
Receita Anualizada  = [Mensalidade Vendida] * 12
Contratos           = COUNTROWS ( fContratos )
Vidas Vendidas      = SUM ( fContratos[qtd_vidas] )
Ticket por Vida     = DIVIDE ( [Mensalidade Vendida], [Vidas Vendidas] )
Vidas por Contrato  = DIVIDE ( [Vidas Vendidas], [Contratos] )
Desconto Médio %    = 1 - DIVIDE ( [Mensalidade Vendida], SUM ( fContratos[mensalidade_bruta] ) )

-- ===== Metas =====
Meta Mensalidade   = SUM ( fMetas[meta_mensalidade] )
Meta Vidas         = SUM ( fMetas[meta_vidas] )
% Meta Mensalidade = DIVIDE ( [Mensalidade Vendida], [Meta Mensalidade] )
% Meta Vidas       = DIVIDE ( [Vidas Vendidas], [Meta Vidas] )
Gap Meta           = [Mensalidade Vendida] - [Meta Mensalidade]

% Meta Acumulada =
    DIVIDE (
        TOTALYTD ( [Mensalidade Vendida], dCalendario[data] ),
        TOTALYTD ( [Meta Mensalidade],    dCalendario[data] )
    )

Farol Meta =
    SWITCH ( TRUE (),
        [% Meta Mensalidade] >= 1,   "🟢",
        [% Meta Mensalidade] >= 0.9, "🟡",
                                     "🔴" )

Cor Farol =    -- usada na formatação condicional (cor de fundo e barras)
    SWITCH ( TRUE (),
        [% Meta Mensalidade] >= 1,   "#7BE0C3",
        [% Meta Mensalidade] >= 0.9, "#FFC145",
                                     "#FF6B6B" )

-- ===== Comparação com o ano anterior =====
Mensalidade LY = CALCULATE ( [Mensalidade Vendida], SAMEPERIODLASTYEAR ( dCalendario[data] ) )
Mensalidade YoY % = DIVIDE ( [Mensalidade Vendida] - [Mensalidade LY], [Mensalidade LY] )
Vidas LY = CALCULATE ( [Vidas Vendidas], SAMEPERIODLASTYEAR ( dCalendario[data] ) )
Ticket YoY % =
    DIVIDE ( [Ticket por Vida] - CALCULATE ( [Ticket por Vida], SAMEPERIODLASTYEAR ( dCalendario[data] ) ),
             CALCULATE ( [Ticket por Vida], SAMEPERIODLASTYEAR ( dCalendario[data] ) ) )

-- ===== Rankings =====
Rank Vendedor =
    RANKX ( ALLSELECTED ( dVendedor[vendedor] ), [Mensalidade Vendida], , DESC, DENSE )

Rank Equipe =
    RANKX ( ALLSELECTED ( dVendedor[equipe] ), [% Meta Mensalidade], , DESC, DENSE )

Medalha =
    SWITCH ( [Rank Vendedor], 1, "🥇", 2, "🥈", 3, "🥉", BLANK () )

Top N Vendedores =    -- filtro visual com parâmetro "Top N"
    IF ( [Rank Vendedor] <= SELECTEDVALUE ( 'Top N'[Valor], 10 ), 1, 0 )

-- ===== Funil =====
Leads      = SUM ( fFunil[leads] )
Cotações   = SUM ( fFunil[cotacoes] )
Propostas  = SUM ( fFunil[propostas] )
Contratos Funil = SUM ( fFunil[contratos] )
Conversão Total %    = DIVIDE ( [Contratos Funil], [Leads] )
Lead → Cotação %     = DIVIDE ( [Cotações], [Leads] )
Cotação → Proposta % = DIVIDE ( [Propostas], [Cotações] )
Proposta → Contrato % = DIVIDE ( [Contratos Funil], [Propostas] )

-- ===== Qualidade da venda =====
Cancelados 90d = CALCULATE ( [Contratos], fContratos[cancelado_90d] = "Sim" )
% Cancelamento 90d = DIVIDE ( [Cancelados 90d], [Contratos] )

-- ===== Canais =====
Comissão = SUM ( fContratos[comissao] )
Comissão × 1ª Mensalidade = DIVIDE ( [Comissão], [Mensalidade Vendida] )

-- ===== Vidas (tabela fVidas) =====
Vidas (beneficiários) = COUNTROWS ( fVidas )
Vidas Mulheres = CALCULATE ( [Vidas (beneficiários)], fVidas[sexo] = "F" ) * -1   -- negativo para a pirâmide
Vidas Homens   = CALCULATE ( [Vidas (beneficiários)], fVidas[sexo] = "M" )
Ticket por Faixa = AVERAGE ( fVidas[mensalidade] )

-- ===== Participação =====
% da Mensalidade =
    DIVIDE ( [Mensalidade Vendida], CALCULATE ( [Mensalidade Vendida], ALLSELECTED ( dModalidade ) ) )

-- ===== Textos dinâmicos dos cartões =====
Texto YoY =
    VAR _v = [Mensalidade YoY %]
    RETURN IF ( _v >= 0, "▲ +", "▼ " ) & FORMAT ( ABS ( _v ), "0,0%" ) & " vs ano anterior"
```

---

## 📐 Regras de negócio

| Regra | Definição |
|---|---|
| **Mensalidade vendida** | Soma da primeira mensalidade líquida (após desconto) dos contratos vendidos no período |
| **Vida** | Cada beneficiário incluído no contrato (titular ou dependente) |
| **Faixas etárias** | As 10 faixas da ANS (00-18 até 59+), usadas na precificação |
| **Meta** | Definida por vendedor e mês, em mensalidade e em vidas. A meta da equipe é a soma das metas dos vendedores |
| **Farol** | 🟢 ≥ 100% · 🟡 90% a 99,9% · 🔴 < 90% |
| **Cancelamento precoce** | Contrato cancelado em até 90 dias depois da venda |
| **Conversão** | Contratos fechados ÷ leads recebidos no mesmo mês e canal |
| **Comissão** | Rede de parceiros e administradoras recebem 1,8× a primeira mensalidade. Equipe própria e digital, 0,6× |

---

## 🗄️ Camada SQL (PostgreSQL)

Os dados ficam em um banco **PostgreSQL** (schema `a2prime`). Os números das telas saem das **views SQL** abaixo, que o Power BI lê direto do banco.

| Arquivo | O que faz |
|---|---|
| [`sql/01_criar_tabelas.sql`](sql/01_criar_tabelas.sql) | Cria o schema, as tabelas com chaves primárias e estrangeiras e os índices |
| [`sql/02_carregar_dados.sql`](sql/02_carregar_dados.sql) | Carrega os CSVs da pasta `dados/` e confere a quantidade de linhas |
| [`sql/03_views_indicadores.sql`](sql/03_views_indicadores.sql) | Cria as views com os indicadores de cada visual |

### Views criadas

| View | Indicador |
|---|---|
| `vw_contratos` | Base: contratos unidos a todas as dimensões |
| `vw_kpis` | Mensalidade, receita anualizada, vidas, contratos, ticket, % das metas, conversão e cancelamento |
| `vw_mensal` | Mensalidade mensal × meta × 2025 e % acumulado da meta |
| `vw_ranking_vendedores` | Ranking com meta, % da meta, farol e medalha |
| `vw_equipes` | Realizado × meta por equipe (mensalidade e vidas) |
| `vw_funil` | Etapas do funil e conversões por canal, com total (`ROLLUP`) |
| `vw_canais` | Mensalidade, crescimento e comissão por canal |
| `vw_modalidade` | Participação e cancelamento em 90 dias por modalidade |
| `vw_produtos` | Linha × acomodação com subtotal (`GROUPING SETS`) |
| `vw_piramide` | Vidas por faixa da ANS e sexo, e ticket por faixa |
| `vw_cidades` | Ranking de cidades com crescimento |
| `vw_vidas_regional_mes` | Mapa de calor de vidas por regional e mês |

**Recursos de SQL usados:** CTEs (`WITH`), funções de janela (`RANK`, `DENSE_RANK`, `LAG`, `SUM() OVER`), `FILTER` em agregações, `CASE WHEN`, `GROUPING SETS` / `ROLLUP`, `LATERAL` e views em camadas (uma view base com os `JOIN`s e as views de indicador por cima dela).

---

## 🔁 Como reproduzir

1. Crie um banco no PostgreSQL (pelo DBeaver ou pelo pgAdmin).
2. Rode os scripts na ordem, a partir da pasta do projeto:
   ```bash
   psql -d seu_banco -f sql/01_criar_tabelas.sql
   psql -d seu_banco -f sql/02_carregar_dados.sql
   psql -d seu_banco -f sql/03_views_indicadores.sql
   ```
   No **DBeaver**, abra cada arquivo e execute com **Alt + X**. Para a carga, use **botão direito na tabela → Importar dados → CSV**.
3. Confira os resultados: `SELECT * FROM a2prime.vw_kpis;`
4. No **Power BI**: *Obter dados → Banco de dados PostgreSQL*, selecione as tabelas do schema `a2prime`, monte os relacionamentos do modelo, marque a tabela de calendário como **tabela de datas** e cole as medidas DAX.

---

<div align="center">

[⬅️ Voltar ao portfólio](../../README.md)

</div>
