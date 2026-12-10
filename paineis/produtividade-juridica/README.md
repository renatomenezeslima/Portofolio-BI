<div align="center">

# ⚖️ Painel de Produtividade Jurídica | Órgão Público

**Produção de projetos de sentença por assessor, unidade, comarca e circunscrição, com rankings e evolução mensal**

<img src="https://img.shields.io/badge/Qlik%20Sense-009848?style=for-the-badge&logo=qlik&logoColor=white"/>
<img src="https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=databricks&logoColor=white"/>
<img src="https://img.shields.io/badge/ETL-FF6F00?style=for-the-badge&logo=apacheairflow&logoColor=white"/>
<img src="https://img.shields.io/badge/Set%20Analysis-123B6B?style=for-the-badge&logo=qlik&logoColor=white"/>

</div>

> ℹ️ Painel desenvolvido para um órgão do Poder Judiciário. As telas foram recriadas sem nome nem logotipo da instituição, com **nomes de pessoas e de unidades trocados** e **valores alterados**.

---

## 🎯 Problema de negócio

Os assessores que elaboram **projetos de sentença** nos juizados especiais atuam em várias unidades e comarcas. A gestão precisava saber:

- **Quanto foi produzido** no mês e no ano, e como isso evolui mês a mês?
- **Quantos assessores estão ativos** e qual é a **produtividade média** de cada um?
- **Quais unidades e assessores** produzem mais (ranking)?
- **Como a produção se distribui** entre comarcas e circunscrições?

## 💡 Solução

Um painel em **Qlik Sense** com 5 KPIs, a distribuição por comarca, a evolução mensal com comparação ao ano anterior, rankings com medalhas, um gráfico comparativo com troca de dimensão e um **dicionário de regras de cálculo** dentro do próprio app.

---

## 📊 Visão Geral

![Visão geral](img/01-visao-geral.png)

| Elemento | O que faz |
|---|---|
| **Filtros** | Ano, Mês, Comarca, Circunscrição, Unidade, Competência e Assessor |
| **Total de Projetos de Sentença** | Projetos homologados dentro da seleção |
| **Assessores Ativos** | Assessores com pelo menos 1 projeto homologado na seleção |
| **Média por Assessor** | Total de projetos ÷ assessores ativos |
| **Produção do Mês** | Projetos do mês corrente, **independente do filtro de Ano/Mês** |
| **Produção Acumulada** | Projetos do início do ano até hoje, **independente do filtro de Ano/Mês** |
| **Produção por Comarca** | Volume de cada comarca, com a circunscrição e a % do total |
| **Evolução Mensal** | Produção mês a mês do ano escolhido nos **botões de ano** (2021 a 2026) e a **variação contra o mesmo mês do ano anterior** |
| **Menu lateral** | **Sobre** · **Visão Geral** · **Regras** · **Release**: cada botão leva para uma pasta do app |

> 🗺️ No app original, a produção por comarca aparece em um **mapa**, com cada comarca plotada pela latitude e longitude do município-sede (código IBGE). Na imagem, o mapa foi trocado por blocos para não identificar o estado.

---

## 🏆 Rankings

![Rankings](img/02-rankings.png)

- **Ranking das Unidades Judiciárias:** total, quantidade de assessores, média por assessor e posição. Os 3 primeiros ganham medalha 🥇🥈🥉.
- **Ranking dos Assessores:** projetos no mês, total, média e posição. Quem atua em mais de uma unidade aparece como "Múltiplas Unidades".

---

## 📈 Comparativo e circunscrições

![Comparativo e circunscrições](img/03-comparativo-e-circunscricao.png)

- **Gráfico Comparativo:** botões trocam a dimensão do gráfico entre **Comarca**, **Unidade** e **Assessor**.
- **Participação por Circunscrição:** % da produção em cada uma das 5 circunscrições.

---

## 📐 Dicionário de regras de cálculo

Regra aplicada, expressão usada e origem do dado de cada indicador. No app, esse dicionário fica em uma pasta própria e é mantido no script de carga.

### Indicadores principais (KPIs)

| # | Indicador | Regra aplicada | Expressão (Qlik) |
|---|---|---|---|
| 1 | **Total de Projetos de Sentença** | Soma dos projetos de sentença homologados dentro da seleção atual (ano, mês, comarca, circunscrição, unidade, competência e assessor) | `Sum([Qtd Projetos de Sentença])` |
| 2 | **Assessores Ativos** | Contagem de assessores distintos (pelo CPF) com pelo menos um projeto homologado na seleção | `Count(Distinct %CPF_ASSESSOR)` |
| 3 | **Média por Assessor** | Total de projetos ÷ assessores ativos. Representa a produtividade média individual | `Sum([Qtd Projetos de Sentença]) / Count(Distinct %CPF_ASSESSOR)` |
| 4 | **Produção do Mês** | Projetos homologados no mês corrente do calendário, independente do filtro de Ano/Mês | `Sum({<[Flag Mês Atual]={1}>} [Qtd Projetos de Sentença])` |
| 5 | **Produção Acumulada** | Projetos homologados do início do ano corrente até hoje, independente do filtro de Ano/Mês | `Sum({<[Flag Acumulado no Ano]={1}>} [Qtd Projetos de Sentença])` |

### Gráficos

| # | Objeto | Indicador | Regra aplicada | Expressão (Qlik) |
|---|---|---|---|---|
| 6 | Gráfico de linha | **Evolução Mensal da Produção** | Projetos por mês, no ano escolhido nos botões (variável `vAnoGrafico`). A dimensão é o mês, ordenado pelo número do mês | `Sum({<Ano={$(vAnoGrafico)}>} [Qtd Projetos de Sentença])` |
| 7 | Gráfico de linha | **Variação vs Ano Anterior** | % de crescimento ou queda em relação ao mesmo mês do ano anterior. No primeiro ano do histórico (2021) fica vazio | `(Sum({<Ano={$(vAnoGrafico)}>} [Qtd]) - Sum({<Ano={$(=vAnoGrafico-1)}>} [Qtd])) / Sum({<Ano={$(=vAnoGrafico-1)}>} [Qtd])` |
| 8 | Mapa | **Produção por Comarca** | Projetos agrupados pela comarca da unidade julgadora, plotados pela latitude e longitude do município-sede (código IBGE, com busca pelo nome da comarca quando o código não existe) | `Sum([Qtd Projetos de Sentença])` · Latitude · Longitude |
| 9 | Barras | **Gráfico Comparativo** | Mesma medida, com a dimensão trocada por botões (Comarca, Unidade ou Assessor) | `Sum([Qtd Projetos de Sentença])` com dimensão `$(vDimComparativo)` |
| 10 | Rosca | **Participação por Circunscrição** | % da produção de cada circunscrição sobre o total da seleção | `Sum([Qtd]) / Sum(TOTAL [Qtd])` |

### Tabelas de ranking

| # | Tabela | Coluna | Regra aplicada | Expressão (Qlik) |
|---|---|---|---|---|
| 11 | Ranking das Unidades | **Total** | Projetos de sentença por unidade judiciária | `Sum([Qtd Projetos de Sentença])` |
| 12 | Ranking das Unidades | **Assessores** | Assessores distintos (CPF) vinculados à unidade | `Count(Distinct %CPF_ASSESSOR)` |
| 13 | Ranking das Unidades | **Média/Assessor** | Total da unidade ÷ assessores vinculados a ela | `Sum([Qtd]) / Count(Distinct %CPF_ASSESSOR)` |
| 14 | Ranking das Unidades | **Posição** | Posição no ranking geral, ordenada pelo total. Os 3 primeiros recebem medalha (ouro, prata e bronze) | `If(Rank(Sum([Qtd]))=1,'1º 🥇', If(Rank(...)=2,'2º 🥈', If(Rank(...)=3,'3º 🥉', Rank(...) & 'º')))` |
| 15 | Ranking dos Assessores | **Projetos no Mês** | Projetos do assessor homologados no mês corrente | `Sum({<[Flag Mês Atual]={1}>} [Qtd Projetos de Sentença])` |
| 16 | Ranking dos Assessores | **Total / Média / Posição** | Total do assessor na seleção, média mensal e posição com medalha, na mesma lógica do ranking de unidades | `Sum([Qtd])` · `Sum([Qtd]) / Count(Distinct Mês)` · `Rank(...)` |

### Origem dos dados

| Dado | Origem |
|---|---|
| Projetos de sentença homologados | Sistema processual eletrônico (PJe), view `vwm_projeto_sentenca` → `FATO_PRODUTIVIDADE.QVD` |
| Assessores (CPF) | Campo de CPF da mesma view → `FATO_PRODUTIVIDADE.QVD` |
| Flags de mês atual e acumulado no ano | `CALENDARIO.QVD`, calculadas na carga |
| Unidade, comarca e circunscrição | Tabela de órgãos julgadores e de jurisdição por município |
| Coordenadas do mapa | Malha pública de municípios do IBGE (latitude e longitude do município-sede) |

---

## ⚙️ Destaques técnicos

- **Arquitetura em QVDs:** extração do banco do sistema processual, transformação em camadas e uma tabela fato de produtividade.
- **Set analysis com flags de calendário** (mês atual e acumulado no ano): os KPIs de produção do mês e acumulada **ignoram de propósito** o filtro de Ano/Mês.
- **Botões de ano com variável** (`vAnoGrafico`), que trocam o ano do gráfico de evolução sem mexer nos filtros do painel.
- **Variação contra o ano anterior** calculada com variável dinâmica `$(=vAnoGrafico-1)`.
- **Gráfico com dimensão alternável** (Comarca, Unidade ou Assessor) por botões.
- **Rankings com `Rank()` e medalhas** para os 3 primeiros.
- **Geolocalização** das comarcas pelo código IBGE, com busca pelo nome como alternativa.
- **Dicionário de regras dentro do app**, mantido no script de carga, para transparência e auditoria.

---

<div align="center">

[⬅️ Voltar ao portfólio](../../README.md)

</div>
