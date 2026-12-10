<div align="center">

# 🥤 Dashboard Comercial | Rubra Bebidas

**Análise de vendas de uma indústria de bebidas: receita, volume, margem, metas, produtos, embalagens, canais e regiões**

<img src="https://img.shields.io/badge/Power%20BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black"/>
<img src="https://img.shields.io/badge/DAX-F2C811?style=for-the-badge&logo=powerbi&logoColor=black"/>
<img src="https://img.shields.io/badge/PostgreSQL-4169E1?style=for-the-badge&logo=postgresql&logoColor=white"/>
<img src="https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=databricks&logoColor=white"/>
<img src="https://img.shields.io/badge/Star%20Schema-6A1B9A?style=for-the-badge&logo=databricks&logoColor=white"/>

</div>

> A **Rubra Bebidas** e suas marcas são fictícias. A paleta de cores (vermelho, preto, branco e creme) foi **inspirada** no visual das grandes marcas de refrigerante, sem usar nenhuma marca ou logotipo real.

---

## 🎯 Contexto e perguntas de negócio

A Rubra Bebidas vende refrigerantes, água, chá, energético e isotônico em todo o Brasil, por seis canais. A diretoria comercial queria responder:

1. **Estamos batendo a meta?** Como está a receita de 2026 contra a meta e contra 2025?
2. **O que vende mais?** Quais categorias, SKUs e embalagens puxam a receita?
3. **O consumidor está migrando para o zero açúcar?**
4. **Quanto ganhamos por litro** em cada embalagem?
5. **Quais canais crescem e quais dão mais margem?**
6. **Onde e quando vendemos:** que estados lideram e qual é a sazonalidade?

---

## 🎨 Identidade visual

| Cor | Hex | Uso |
|---|---|---|
| 🟥 Vermelho | `#E41E2B` | Cor principal: menu, destaques, série do ano atual |
| 🟫 Vermelho escuro | `#B3121D` | Botão ativo do menu |
| ⬛ Preto | `#1C1C1C` | Títulos, meta, versões zero açúcar |
| 🟪 Rosa claro | `#F7C6C9` | Barras de menor destaque |
| 🟨 Creme | `#F6F1EA` | Fundo da página |
| ⬜ Cinza quente | `#8A8580` | Textos de apoio e série do ano anterior |

---

## 📊 Telas

### 1. Visão Executiva

![Visão executiva](img/01-visao-executiva.png)

- **6 KPIs:** receita líquida, atingimento da meta, volume em litros, margem bruta, pedidos (com ticket médio) e clientes ativos, todos comparados com 2025.
- **Receita mensal:** barras de 2026 × linha da meta × linha de 2025.
- **Receita por categoria** (rosca) e **Top 10 SKUs** com crescimento.
- **Receita e atingimento da meta por região** (barra + marcador em eixo secundário).

### 2. Produtos e Embalagens

![Produtos e embalagens](img/02-produtos-e-embalagens.png)

- **Ranking de SKUs** com receita, litros e crescimento, destacando as versões **zero açúcar**.
- **Receita por embalagem** e **preço médio por litro** (latas rendem o dobro por litro que o PET 2L).
- **Evolução do mix zero açúcar** por trimestre.
- **Card de insight** com a principal conclusão da página.

### 3. Canais e Regiões

![Canais e regiões](img/03-canais-e-regioes.png)

- **Tabela por canal** com receita, crescimento, margem e desconto.
- **Ranking das 12 maiores UFs.**
- **Mapa de calor da sazonalidade** (região × mês), com pico no verão e no fim de ano.
- **Gráfico de bolhas crescimento × margem**, que mostra Delivery crescendo mais e Atacarejo com a menor margem.

---

## 💡 Principais insights (com os dados fictícios)

| # | Insight |
|---|---|
| 1 | A receita cresceu **+17,2%** contra 2025 e a meta foi batida em **108,5%**. |
| 2 | A receita cresceu mais que o volume (**+10,5%**): parte do ganho veio de **preço e mix**, não só de volume. |
| 3 | O **mix zero açúcar** subiu **+3,4 pp**, e **Rubra Cola Zero PET 2L** cresceu **+44%**. |
| 4 | **Delivery e E-commerce** é o canal que mais cresce (**+34,6%**), com margem acima da média. |
| 5 | **Atacarejo** tem o maior desconto (**6,6%**) e a menor margem (**37,5%**): é um ponto de atenção para a política comercial. |
| 6 | **Dezembro** vende cerca de **45% acima** da média mensal em todas as regiões, o que pede planejamento de estoque e logística. |

---

## 🧱 Modelo de dados (Star Schema)

```
                 ┌─────────────┐
                 │ dCalendario │
                 └──────┬──────┘
┌───────────┐    ┌──────┴──────┐    ┌───────────┐    ┌──────────┐
│ dProduto  ├────┤   fVendas   ├────┤ dCliente  ├────┤ dRegiao  │
└───────────┘    └─────────────┘    │           ├────┤ dCanal   │
                                    └───────────┘    └──────────┘
                 ┌─────────────┐
                 │   fMetas    │── dRegiao (regiao) · dCalendario (ano_mes)
                 └─────────────┘
```

### 📁 Tabelas ([`dados/`](dados/))

| Tabela | Linhas | Descrição |
|---|---:|---|
| `fVendas.csv` | ~70 mil | Uma linha por item de pedido |
| `fMetas.csv` | 120 | Meta de receita líquida por mês e região |
| `dProduto.csv` | 33 | SKUs com marca, categoria, embalagem, zero açúcar, litros, preço e custo |
| `dCliente.csv` | 3.491 | Pontos de venda com porte, região e canal |
| `dRegiao.csv` | 27 | UFs e regiões |
| `dCanal.csv` | 6 | Canais e tipo de canal (direto, indireto, digital) |
| `dCalendario.csv` | 1.065 | Datas de 01/01/2024 a 30/11/2026 com ano, mês, trimestre, dia da semana e estação |

### 📖 Dicionário da tabela fato

| Coluna | Tipo | Descrição |
|---|---|---|
| `id_venda` | inteiro | Identificador do item vendido |
| `data` | data | Data da venda |
| `id_cliente` | inteiro | Chave do ponto de venda |
| `id_produto` | inteiro | Chave do SKU |
| `quantidade` | inteiro | Unidades vendidas |
| `preco_unitario` | decimal | Preço praticado no canal |
| `desconto_pct` | decimal | Desconto concedido (%) |
| `receita_bruta` | decimal | quantidade × preço |
| `receita_liquida` | decimal | receita bruta − desconto |
| `custo_total` | decimal | Custo dos produtos vendidos |
| `litros` | decimal | quantidade × litros por unidade |

---

## 🧮 Medidas DAX

```DAX
-- Base
Receita Líquida  = SUM ( fVendas[receita_liquida] )
Receita Bruta    = SUM ( fVendas[receita_bruta] )
Custo            = SUM ( fVendas[custo_total] )
Litros           = SUM ( fVendas[litros] )
Pedidos          = COUNTROWS ( fVendas )
Meta Receita     = SUM ( fMetas[meta_receita_liquida] )

-- Rentabilidade
Margem Bruta     = [Receita Líquida] - [Custo]
Margem Bruta %   = DIVIDE ( [Margem Bruta], [Receita Líquida] )
Desconto Médio % = 1 - DIVIDE ( [Receita Líquida], [Receita Bruta] )
Preço por Litro  = DIVIDE ( [Receita Líquida], [Litros] )
Ticket Médio     = DIVIDE ( [Receita Líquida], [Pedidos] )

-- Comparação com o ano anterior
Receita LY = CALCULATE ( [Receita Líquida], SAMEPERIODLASTYEAR ( dCalendario[data] ) )
Receita YoY % = DIVIDE ( [Receita Líquida] - [Receita LY], [Receita LY] )
Litros LY  = CALCULATE ( [Litros], SAMEPERIODLASTYEAR ( dCalendario[data] ) )
Litros YoY % = DIVIDE ( [Litros] - [Litros LY], [Litros LY] )

-- Acumulado no ano
Receita YTD = TOTALYTD ( [Receita Líquida], dCalendario[data] )

-- Meta
Atingimento Meta % = DIVIDE ( [Receita Líquida], [Meta Receita] )
Gap Meta           = [Receita Líquida] - [Meta Receita]

-- Clientes
Clientes Ativos = DISTINCTCOUNT ( fVendas[id_cliente] )
Positivação %   = DIVIDE ( [Clientes Ativos], COUNTROWS ( ALL ( dCliente ) ) )

-- Mix zero açúcar (refrigerantes, sem a categoria Água)
Mix Zero % =
    DIVIDE (
        CALCULATE ( [Receita Líquida], dProduto[zero_acucar] = "Sim", dProduto[categoria] <> "Água" ),
        CALCULATE ( [Receita Líquida], dProduto[categoria] <> "Água" )
    )

-- Participação no total (ex.: % por categoria ou canal)
Share Receita % =
    DIVIDE ( [Receita Líquida], CALCULATE ( [Receita Líquida], ALLSELECTED ( dProduto ) ) )

-- Índice de sazonalidade (mês ÷ média mensal do ano)
Índice Sazonal =
    VAR _mediaMes =
        AVERAGEX ( ALL ( dCalendario[mes] ), CALCULATE ( [Litros] ) )
    RETURN DIVIDE ( [Litros], _mediaMes ) * 100

-- Ranking de SKUs
Rank SKU = RANKX ( ALLSELECTED ( dProduto[produto] ), [Receita Líquida], , DESC )

-- Seta de variação para os cartões
Seta YoY =
    VAR _v = [Receita YoY %]
    RETURN IF ( _v >= 0, "▲ +", "▼ " ) & FORMAT ( ABS ( _v ), "0,0%" ) & " vs ano anterior"
```

---

## 🗄️ Camada SQL (PostgreSQL)

Os dados ficam em um banco **PostgreSQL** (schema `rubra`). Os números das telas saem das **views SQL** abaixo, que o Power BI lê direto do banco.

| Arquivo | O que faz |
|---|---|
| [`sql/01_criar_tabelas.sql`](sql/01_criar_tabelas.sql) | Cria o schema, as tabelas com chaves primárias e estrangeiras e os índices |
| [`sql/02_carregar_dados.sql`](sql/02_carregar_dados.sql) | Carrega os CSVs da pasta `dados/` e confere a quantidade de linhas |
| [`sql/03_views_indicadores.sql`](sql/03_views_indicadores.sql) | Cria as views com os indicadores de cada visual |

### Views criadas

| View | Indicador |
|---|---|
| `vw_vendas` | Base: vendas unidas a calendário, produto, cliente, região e canal |
| `vw_kpis` | Receita, volume, margem, pedidos, ticket, clientes, desconto, preço/litro, mix zero, crescimento e % da meta |
| `vw_receita_mensal` | Receita mensal 2026 × meta × 2025 |
| `vw_categoria` | Receita e participação por categoria |
| `vw_ranking_sku` | Ranking de SKUs com crescimento |
| `vw_regiao` | Receita, crescimento, margem e atingimento da meta por região |
| `vw_ranking_uf` | Top 12 estados |
| `vw_canal` | Receita, crescimento, margem e desconto por canal |
| `vw_embalagem` | Receita, participação e preço por litro por embalagem |
| `vw_mix_zero_trimestre` | % de zero açúcar por trimestre |
| `vw_sazonalidade` | Índice de sazonalidade por região e mês |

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
3. Confira os resultados: `SELECT * FROM rubra.vw_kpis;`
4. No **Power BI**: *Obter dados → Banco de dados PostgreSQL*, selecione as tabelas do schema `rubra`, monte os relacionamentos do modelo, marque a tabela de calendário como **tabela de datas** e cole as medidas DAX.

---

<div align="center">

[⬅️ Voltar ao portfólio](../../README.md)

</div>
