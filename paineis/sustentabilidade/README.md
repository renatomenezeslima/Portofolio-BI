<div align="center">

# 🌱 Painel de Sustentabilidade | Órgão Público

**Gestão de consumo e custos do Plano de Logística Sustentável (PLS): papel, água, energia, telefonia, resíduos e mais**

<img src="https://img.shields.io/badge/Qlik%20Sense-009848?style=for-the-badge&logo=qlik&logoColor=white"/>
<img src="https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=databricks&logoColor=white"/>
<img src="https://img.shields.io/badge/ETL-FF6F00?style=for-the-badge&logo=apacheairflow&logoColor=white"/>
<img src="https://img.shields.io/badge/ESG-2E7D32?style=for-the-badge&logo=leaflet&logoColor=white"/>

</div>

> ℹ️ Painel desenvolvido para um órgão público. Nome e logotipo da instituição foram removidos das imagens.

---

## 🎯 Problema de negócio

Órgãos do Poder Judiciário precisam acompanhar as metas do **Plano de Logística Sustentável (PLS)**, conforme a **Resolução CNJ nº 400/2021** (Política de Sustentabilidade) e a **Resolução CNJ nº 594/2024** (descarbonização e inventário de emissões de gases de efeito estufa).

Os dados de consumo e gasto estavam espalhados em contratos e controles diferentes. Isso dificultava responder:

- Quanto estamos **consumindo e gastando** com cada recurso?
- O consumo **subiu ou caiu** em relação ao período anterior?
- Estamos **dentro da meta**?
- Onde estão os **desperdícios** e os **picos de consumo**?

## 💡 Solução

Um painel em **Qlik Sense** que consolida **9 temas de consumo e custo** em uma visão gerencial, com uma página dedicada a cada tema, análise mensal e anual, acompanhamento de meta e a documentação dos indicadores dentro do próprio app.

---

## 📊 Dashboard: Gestão de Consumo e Custos

![Dashboard do Painel de Sustentabilidade](img/01-dashboard-papel.png)

| Elemento | O que faz |
|---|---|
| **9 cartões de KPI** | Quantidade consumida, valor gasto e variação em relação ao período anterior de cada tema |
| **Selo de variação** | Mostra se o consumo aumentou ▲ ou diminuiu ▼ em relação ao período anterior |
| **Botões Quantidade / Valor** | Alternam todos os gráficos entre consumo físico (resmas, litros, kWh…) e custo em R$ |
| **Atingimento da meta** | Velocímetro com o consumo atual contra a meta do período |
| **Consumo mensal** | Barras mês a mês para identificar picos e sazonalidade |
| **Consumo anual** | Série histórica de vários anos para ver a tendência de longo prazo |
| **Filtros de contexto** | **Ano** e **Mês/Ano**, para análises temporais e comparação entre períodos |
| **Texto do tema** | Explica o objetivo de cada tema (ex.: reduzir papel com o processo eletrônico) |

### 📋 Tabela de detalhes

![Tabela de detalhes por indicador](img/02-detalhes.png)

Abre cada tema nos **indicadores oficiais** que o compõem, como, no caso do papel, **CPC** (consumo de papel contratado), **CPP** (consumo de papel próprio) e **GPP** (gasto com papel próprio).

---

## 🧭 Navegação pelo menu

O app tem um **menu lateral com ícones**, e cada botão leva para a pasta de um tema, com o mesmo padrão visual de KPIs, meta, gráficos e detalhes:

| Ícone | Pasta | O que acompanha |
|:---:|---|---|
| 📄 | **Papel** | Quantidade consumida e custo associado |
| 🥤 | **Copos Descartáveis** | Volume utilizado e impacto financeiro |
| 💧 | **Água Envasada** | Controle de consumo e despesas |
| 🚰 | **Água e Esgoto** | Monitoramento do consumo hídrico e custos operacionais |
| ⚡ | **Energia** | Acompanhamento do consumo energético e valor pago |
| 📞 | **Telefonia** | Controle de linhas ativas e despesas correspondentes |
| ♻️ | **Resíduos** | Monitoramento da geração e destinação |
| 🖨️ | **Impressão** | Volume total de impressões realizadas |
| 👥 | **Apoio ao ADM** | Recursos destinados às atividades administrativas |
| ℹ️ | **Sobre** | Objetivo do painel, base legal e explicação dos indicadores |

---

## 📈 O que o painel permite analisar

<table>
<tr>
<td valign="top" width="33%">

**🔺 Variação e desempenho**
- Aumentos e reduções de consumo
- Eficiência operacional
- Tendência de crescimento ou redução de custos

</td>
<td valign="top" width="33%">

**📅 Análise temporal**
- Visão mensal
- Visão acumulada
- Comparação entre períodos
- Picos de consumo e sazonalidade

</td>
<td valign="top" width="33%">

**🎯 Objetivo do painel**
- Controle orçamentário
- Apoio a decisões gerenciais
- Incentivo a práticas sustentáveis
- Redução de desperdícios
- Mais eficiência operacional

</td>
</tr>
</table>

---

## 🌍 Índice de Desempenho de Sustentabilidade (IDS)

O **IDS** é um indicador anual proposto pelo CNJ para medir o grau de sustentabilidade dos órgãos do Poder Judiciário. A página inicial do painel mostra os indicadores mensais que compõem o IDS:

| Indicador | Regra |
|---|---|
| **Energia elétrica (kWh) per capita** | Consumo de energia menos a energia injetada, em relação ao total de trabalhadores(as) do órgão |
| **Energia elétrica (kWh) por área** | Consumo de energia menos a energia injetada, em relação à área total das instalações |
| **Água (m³) per capita** | Consumo de água e esgoto em metros cúbicos, em relação ao total de trabalhadores(as) |
| **Água (m³) por área** | Consumo de água e esgoto em metros cúbicos, em relação à área total das instalações |
| **Copos descartáveis per capita** | Número de centos de copos (água e café) em relação ao total de trabalhadores(as) |
| **Gasto com papel per capita** | Gasto total com papel (papel próprio + serviços gráficos) em relação ao total de trabalhadores(as) |
| **Destinação para reciclagem** | Soma, em quilogramas, dos resíduos secos recicláveis, em relação ao total de trabalhadores(as) |
| **Água envasada per capita** | Volume de garrafas descartáveis de água mineral em relação ao número de trabalhadores(as) |
| **Telefonia per capita** | Soma dos gastos com telefonia móvel e fixa em relação ao número de trabalhadores(as) |
| **Equipamentos de impressão per capita** | Quantidade de equipamentos de impressão em relação ao número de trabalhadores(as) |

---

## ⚙️ Destaques técnicos

- **9 temas em um só app**, com layout padronizado: quem aprende uma pasta sabe usar todas.
- **Alternância Quantidade × Valor** com um botão, que troca as medidas de todos os objetos (variável + expressões dinâmicas).
- **Velocímetro de meta** com faixas de cor para o atingimento.
- **Variação automática** contra o período anterior em cada KPI.
- **Séries mensal e anual** para análise de sazonalidade e tendência.
- **Indicadores per capita e por área**, conforme a metodologia do IDS.
- **Documentação dentro do app**: página "Sobre" com base legal, descrição das pastas e regras dos indicadores.

---

<div align="center">

[⬅️ Voltar ao portfólio](../../README.md)

</div>
