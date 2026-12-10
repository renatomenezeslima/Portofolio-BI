<div align="center">

# 🎯 Painel Estratégico | Desempenho Judicial

**Indicadores estratégicos de produtividade, congestionamento e Metas Nacionais do CNJ, com farol de cumprimento**

<img src="https://img.shields.io/badge/Qlik%20Sense-009848?style=for-the-badge&logo=qlik&logoColor=white"/>
<img src="https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=databricks&logoColor=white"/>
<img src="https://img.shields.io/badge/ETL-FF6F00?style=for-the-badge&logo=apacheairflow&logoColor=white"/>
<img src="https://img.shields.io/badge/Metas%20CNJ-0B5D3F?style=for-the-badge&logo=target&logoColor=white"/>

</div>

> ℹ️ Painel desenvolvido para um órgão do Poder Judiciário. As telas foram recriadas em **nova paleta verde**, sem nome nem logotipo da instituição e com os **nomes das unidades anonimizados**.

---

## 🎯 Problema de negócio

A alta gestão precisava acompanhar, em uma única tela, os **indicadores estratégicos** que medem o desempenho da justiça e o cumprimento das **Metas Nacionais do CNJ**:

- O acervo está **congestionado**? Estamos baixando mais processos do que entram?
- Quanto tempo os processos **ficam parados**?
- Quantos processos **muito antigos** ainda estão pendentes?
- Estamos **cumprindo as metas**, e quais unidades puxam o resultado para cima ou para baixo?

## 💡 Solução

Um painel em **Qlik Sense** com um **velocímetro de cumprimento geral que se ajusta aos filtros**, **10 KPIs estratégicos**, a evolução histórica da taxa de congestionamento, o ranking de unidades, as Metas Nacionais e uma tabela de status com farol **verde / amarelo / vermelho**, tudo filtrável por ano, mês, indicador, unidade e competência.

---

## 📊 Visão Geral

![Visão geral do Painel Estratégico](img/01-visao-geral.png)

| Elemento | O que faz |
|---|---|
| **Velocímetro dinâmico** | % dos indicadores com critério de meta que estão na faixa verde. Meta: **70%**. Faixas: 🟢 ≥ 70% Bom · 🟡 60% a 69,99% Alerta · 🔴 < 60% Crítico. **Responde aos filtros:** ao escolher ano, mês, unidade ou competência, os indicadores são recalculados e o ponteiro se move junto |
| **10 cartões de KPI** | TCL Execuções Fiscais, TCL Geral, IAD, Tempo dos pendentes, Pendentes há mais de 15 anos, Conciliação, Meta 1, Prescrição, Tempo médio de improbidade e Tempo médio dos processos criminais |
| **Filtros** | Ano, Mês, Indicador, Unidade e Competência, com botão **Limpar Filtros** |
| **Menu lateral** | **Sobre** · **Visão Geral** · **Regras** · **Release**: cada botão leva para uma pasta do app |

---

## 📈 Evolução da Taxa de Congestionamento

![Evolução do TCL Geral](img/02-evolucao-tcl.png)

A série anual do **TCL Geral** aparece junto com duas linhas de referência: a **meta (40%)** e o **limite crítico (50%)**. Assim dá pra ver de imediato se a taxa está na zona de alerta.

---

## 🏆 Ranking de unidades e Metas Nacionais

![Ranking de unidades e Metas Nacionais](img/03-ranking-e-metas.png)

- **Ranking de unidades:** botões trocam o indicador do ranking (Conciliação, IAD, Pendentes > 15 anos, TCL Execuções Fiscais e TCL Geral).
- **Metas Nacionais:** percentual de cumprimento das **Metas 1, 2 e 5** do CNJ.

---

## 🚦 Status dos indicadores

![Status dos indicadores](img/04-status-indicadores.png)

Tabela com o **valor atual** de cada indicador colorido pelo **critério de meta** (formatação condicional), para leitura rápida do que está bom, em alerta ou crítico.

---

## 📐 Regras de cálculo

### Regras gerais

| Item | Regra |
|---|---|
| **Fonte** | Base processual do sistema judicial eletrônico (PJe) e bases das Metas Nacionais do CNJ, tratadas no Qlik Sense. |
| **Período** | O filtro **Ano** define a fotografia dos pendentes (última carga do ano) e as movimentações do ano. Nas taxas de congestionamento, os baixados são os dos **12 meses anteriores** à data da foto. |
| **Pendentes líquidos** | Processos pendentes, **excluídos** os suspensos, sobrestados e em arquivo provisório, conforme o Glossário de Indicadores do CNJ. |
| **Valor "-"** | Não há dados para o filtro selecionado. |
| **Cumprimento geral (velocímetro)** | Percentual dos **8 indicadores com critério de meta** que estão na faixa verde. Meta: **70%**. |
| **Metodologia** | Os valores são calculados sobre a base do PJe e podem diferir dos publicados pelo CNJ (DataJud) em alguns pontos percentuais. |

### Indicadores

| Indicador | Fórmula | 🟢 Verde | 🟡 Amarelo | 🔴 Vermelho |
|---|---|---|---|---|
| **TCL Execuções Fiscais** | Pendentes líquidos na foto ÷ (pendentes líquidos + baixados nos 12 meses até a foto), só da classe Execução Fiscal (1116) | < 40% | 40% a 50% | > 50% |
| **TCL Geral** (exceto execuções fiscais) | Pendentes líquidos na foto ÷ (pendentes líquidos + baixados nos 12 meses até a foto), todas as classes exceto Execução Fiscal (1116) | < 40% | 40% a 50% | > 50% |
| **Índice de Atendimento à Demanda (IAD)** | Soma dos baixados por variável do CNJ (TBaix) ÷ soma dos casos novos por variável do CNJ (casos novos + execuções judiciais iniciadas), no período | ≥ 100% | 90% a 100% | < 90% |
| **Pendentes há mais de 15 anos** | Pendentes líquidos autuados há mais de 15 anos ÷ total de pendentes líquidos | < 10% | 10% a 20% | > 20% |
| **Índice de Conciliação** | Sentenças homologatórias de acordo ÷ sentenças não criminais, no último ano completo disponível | ≥ 30% | 15% a 30% | < 15% |
| **Meta 1 do CNJ** | Processos julgados ÷ casos novos distribuídos | ≥ 100% | 90% a 100% | < 90% |
| **Tempo Médio dos Processos de Improbidade Administrativa** | Tempo médio, em dias, entre o recebimento e o primeiro julgamento | < 730 dias | 730 a 1.460 dias | > 1.460 dias |
| **Índice de Prescrição** | Processos com movimento de prescrição nas classes do Anexo I ÷ total de processos dessas classes, no 1º e no 2º graus | – | – | – |
| **Tempo Médio dos Processos Criminais** | Tempo médio, em dias, dos processos pendentes líquidos das competências criminais | – | – | – |
| **Metas Nacionais (gráfico)** | Meta 1: julgados ÷ casos novos. Metas 2 e 5: média do percentual de cumprimento informado pelo CNJ | – | – | – |

> 📝 **Nota sobre o TCL Execuções Fiscais:** em 03/2024 houve uma baixa em massa de execuções fiscais (cerca de 58,5 mil processos), o que reduziu a taxa naquele ano. Os valores seguintes refletem o ritmo regular de baixas.
>
> 📝 **Nota sobre a Conciliação:** dados disponíveis até 03/2025.

---

## ⚙️ Destaques técnicos

- **Velocímetro de cumprimento geral dinâmico:** resume em um número quantos indicadores estão na meta e é recalculado a cada filtro. Por exemplo, ao selecionar uma unidade, o ponteiro passa a mostrar o cumprimento só daquela unidade.
- **Fotografias (snapshots)** do acervo e **janela móvel de 12 meses** para os baixados nas taxas de congestionamento.
- **Regras do Glossário do CNJ** aplicadas no script (pendentes líquidos, classes, variáveis TBaix e Cn).
- **Faróis por indicador** com critérios diferentes: para taxa e tempo, menor é melhor; para IAD, Meta 1 e Conciliação, maior é melhor.
- **Linhas de referência** (meta e limite crítico) no gráfico de evolução.
- **Ranking dinâmico** com troca de indicador por botões.
- **Documentação dentro do app**: páginas Sobre, Regras e Release.

---

<div align="center">

[⬅️ Voltar ao portfólio](../../README.md)

</div>
