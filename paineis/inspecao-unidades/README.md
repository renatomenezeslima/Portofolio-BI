<div align="center">

# ⚖️ Inspeção de Unidades Judiciárias | Órgão Público

**Painel de indicadores para inspeção: acervo, produtividade e qualidade dos dados, do 1º grau à administração**

<img src="https://img.shields.io/badge/Qlik%20Sense-009848?style=for-the-badge&logo=qlik&logoColor=white"/>
<img src="https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=databricks&logoColor=white"/>
<img src="https://img.shields.io/badge/ETL-FF6F00?style=for-the-badge&logo=apacheairflow&logoColor=white"/>
<img src="https://img.shields.io/badge/Governan%C3%A7a%20de%20Dados-6A1B9A?style=for-the-badge&logo=databricks&logoColor=white"/>

</div>

> ℹ️ **Painel desenvolvido para um órgão público.** As telas abaixo reproduzem o layout original com **números fictícios**. Nomes de pessoas, números de processos, nome e logotipo da instituição foram substituídos.

---

## 🎯 Problema de negócio

Para a **inspeção das unidades judiciárias**, a instituição precisava reunir em um só lugar dezenas de indicadores (acervo, processos recebidos, baixados, suspensos, repetitivos, IRDR, arquivamento provisório…) que estavam espalhados em **painéis antigos e em fontes diferentes**.

Além do número, era preciso deixar claro:

- **de onde vem cada valor** e **qual regra** foi usada;
- **como ele mudou** em relação à fotografia anterior;
- **quais indicadores já estão homologados** e quais ainda são protótipo.

## 💡 Solução

Um aplicativo em **Qlik Sense** que mostra os indicadores da inspeção em duas camadas:

1. **Inspeção 2025 (referência):** os valores dos painéis antigos, com variação colorida e o item de origem.
2. **Cálculo 2026 (em homologação):** os novos cálculos feitos direto na fonte, com comparação entre fotografias.

Cada número pode ser **explicado e auditado**: o usuário clica no cartão e o painel mostra a definição, a composição do valor e **a lista de registros que formam o total**.

### 🖱️ KPIs clicáveis: um clique, todo o painel no mesmo indicador

Cada cartão de KPI funciona como um **botão de seleção**. Quando o usuário clica em um KPI:

1. o cartão fica **destacado** com a borda azul;
2. o cabeçalho e o texto **"O que é este valor?"** passam a mostrar esse indicador;
3. o painel **direciona para os objetos de detalhe**: evolução histórica, composição por órgão julgador, composição por parcela e lista de registros;
4. **todos esses objetos passam a mostrar o mesmo indicador, com os mesmos valores.** Se o cartão mostra 94.837, o total da evolução, a soma das barras e o total da tabela de registros também mostram 94.837.

Assim o usuário nunca compara números de indicadores diferentes por engano, e cada valor pode ser conferido de ponta a ponta. O botão **"Limpar seleção do KPI"** volta para a visão geral.

```
 Clique no KPI ──► Cartão destacado
                   ├─► Cabeçalho e "O que é este valor?"
                   ├─► Evolução histórica       (mesmo total)
                   ├─► Composição por órgão     (soma = cartão)
                   ├─► Composição por parcela   (soma = cartão)
                   └─► Registros que compõem    (total = cartão)
```

---

## 📊 Visão Geral

![Visão geral do painel](img/01-visao-geral.png)

| Elemento | O que faz |
|---|---|
| **Cabeçalho** | Indicador selecionado, data de referência, periodicidade e última atualização |
| **Filtros** | Grau de jurisdição, unidade judiciária, ano e data da fotografia, gabinete |
| **"O que é este valor?"** | Explica em texto o indicador clicado, com a fórmula (ex.: Item 10.2 = 10.3 + 10.4) |
| **Legenda de cores** | 🟢 favorável · 🔴 desfavorável · 🟡 atenção. A regra muda por indicador: para estoque, subir é ruim |
| **Cartões clicáveis** | Clicar em qualquer KPI seleciona o indicador e sincroniza todos os objetos de detalhe com o mesmo valor |
| **Faixa "Inspeção 2025"** | 6 cartões de referência com variação contra a fotografia anterior e o item de origem |
| **Faixa "Cálculo 2026"** | 8 cartões calculados direto na fonte, comparando a fotografia atual com a anterior |

---

## 📈 Evolução e composição por órgão julgador

![Evolução histórica e composição por órgão julgador](img/02-evolucao-e-orgao-julgador.png)

- **Evolução histórica:** compara duas fotografias com a mesma regra e abre o total nas parcelas (em tramitação × suspensos), com variação absoluta e percentual.
- **Composição por órgão julgador:** ranking por gabinete, com **conferência automática** entre a soma das barras e o valor do cartão, explicando a diferença ("2 registros sem órgão julgador na fonte").

---

## 🔍 Detalhe do indicador

![Detalhe do indicador selecionado](img/03-detalhe-do-indicador.png)

Ao clicar em um cartão, o painel mostra:

- **O que é**, **como ler**, **a regra da cor** e **como o total é formado**;
- a **composição por parcela do cálculo**, com a checagem "soma das categorias = valor do cartão".

---

## 🧾 Registros que compõem o indicador

![Registros que compõem o indicador](img/04-registros.png)

**Drill-down até o registro:** cada linha é um processo contado no cartão, com órgão julgador, classe, tarefa atual e parcela. A coluna "vezes que entra no cartão" mostra registros contados em duas parcelas, o que dá **transparência total** para a auditoria.

---

## 🗄️ Fontes e qualidade dos dados

![Fontes, disponibilidade e qualidade dos dados](img/05-fontes-e-qualidade.png)

Página de **governança de dados** que mostra a situação de cada indicador e de cada fonte:

| Situação do indicador | Significado |
|---|---|
| **Calculado em protótipo** | Tem resultado com dado real, mas a regra ainda não foi homologada |
| **Calculado, sem dado na janela** | O cálculo rodou e não encontrou registros no período (sem dado ≠ zero) |
| **Fonte lida, cálculo pendente** | A fonte foi lida, mas o cálculo ainda não foi feito |
| **Sem fotografia** | Ainda não há resultado para nenhuma data |
| **Sem fonte identificada** | Ainda não se sabe de onde virá o dado |

| Situação da fonte | Significado |
|---|---|
| **Fonte prevista** | Origem identificada no levantamento técnico |
| **Extraída em sessão, sem persistência oficial** | Lida com dado real, mas ainda não gravada na cadeia oficial |
| **Bloqueada: autorização ou resposta externa** | Depende de autorização ou de resposta de outra área |
| **Bloqueada: decisão institucional** | Depende de decisão da administração |

---

## 🧭 Navegação pelo menu

O app tem um **menu lateral fixo**, e cada botão leva para uma página específica:

| Botão | Página |
|---|---|
| 🏠 **Visão Geral** | Resumo de todos os indicadores da inspeção |
| 📊 **1º Grau** | Indicadores das unidades de primeira instância |
| 📊 **2º Grau** | Indicadores dos gabinetes e órgãos julgadores |
| 📊 **Turmas Recursais** | Indicadores das turmas recursais |
| 🏛️ **Presidência e Vice** | Acervo e movimentação da presidência e vice-presidência |
| 🗂️ **Secretaria** | Acervo e movimentação da secretaria |
| 📅 **Plantões 2º Grau** | Atendimentos e decisões em plantão |
| 📈 **Produtividade** | Recebidos × baixados e evolução no tempo |
| 🔁 **Comparação** | Comparação entre o modelo antigo (2025) e o novo cálculo (2026) |
| 🗄️ **Fontes e Qualidade** | Catálogo de indicadores, situação das fontes e controles de qualidade |

---

## ⚙️ Destaques técnicos

- **KPIs clicáveis e objetos sincronizados:** um clique no cartão leva para os objetos de detalhe, e todos passam a mostrar o mesmo indicador com os mesmos valores (variável de seleção + expressões dinâmicas).
- **Dois modelos lado a lado:** referência dos painéis antigos × novo cálculo em homologação, sem misturar regras.
- **Fotografias (snapshots)** com comparação automática entre a data atual e a anterior.
- **Cores com regra por indicador:** a mesma subida pode ser favorável (baixados) ou desfavorável (acervo).
- **Conferências automáticas** de soma (barras × cartão, parcelas × total), com explicação das diferenças.
- **Drill-down até o registro**, para auditoria.
- **Catálogo de indicadores e fontes** com status de cada um: governança e transparência sobre o que é oficial e o que é protótipo.
- **Controles de qualidade por execução**: datas impossíveis são preservadas e marcadas, não apagadas.
- **Textos explicativos dinâmicos** que mudam conforme o indicador clicado.

---

<div align="center">

[⬅️ Voltar ao portfólio](../../README.md)

</div>
