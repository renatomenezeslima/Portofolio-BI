<div align="center">

# 👥 Painel de Controle de RH | Grupo Horizonte

**Gestão de Pessoas em 4 páginas: quadro, turnover, absenteísmo, horas extras, folha, equidade e treinamento**

<img src="https://img.shields.io/badge/Power%20BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black"/>
<img src="https://img.shields.io/badge/DAX-F2C811?style=for-the-badge&logo=powerbi&logoColor=black"/>
<img src="https://img.shields.io/badge/PostgreSQL-4169E1?style=for-the-badge&logo=postgresql&logoColor=white"/>
<img src="https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=databricks&logoColor=white"/>
<img src="https://img.shields.io/badge/Star%20Schema-6A1B9A?style=for-the-badge&logo=databricks&logoColor=white"/>

</div>


---

## 📌 Sumário

1. [Contexto](#-contexto)
2. [Páginas do dashboard](#-páginas-do-dashboard)
3. [Principais insights](#-principais-insights)
4. [Glossário de indicadores](#-glossário-de-indicadores)
5. [Metas e farol](#-metas-e-farol)
6. [Modelo de dados](#-modelo-de-dados)
7. [Medidas DAX](#-medidas-dax)
8. [Camada SQL](#️-camada-sql-postgresql)
9. [Como reproduzir](#-como-reproduzir)

---

## 🏢 Contexto

O **Grupo Horizonte** tem cerca de **1.300 colaboradores** em quatro unidades (João Pessoa, Campina Grande, Recife e Natal) e oito áreas. A gestão de pessoas acompanhava os indicadores em planilhas separadas: cadastro, ponto, folha e treinamento.

O painel junta tudo em um só lugar para responder:

| Pergunta | Página |
|---|---|
| Quantas pessoas temos, onde estão e qual é o perfil delas? | Visão Geral do Quadro |
| Estamos perdendo muita gente? Por quê e em que momento? | Movimentação e Turnover |
| Quanto tempo de trabalho perdemos com ausências? Quanto gastamos com horas extras? | Absenteísmo e Horas Extras |
| Quanto custa a folha? Pagamos de forma justa? Investimos no desenvolvimento das pessoas? | Remuneração e Desenvolvimento |

**Paleta:** azul-marinho `#1F2A44`, azul `#3B6EA5`, azul-claro `#A9BCD6` e cinzas. Verde, amarelo e vermelho aparecem **só no farol das metas**, para chamar a atenção onde é preciso.

---

## 📊 Páginas do dashboard

Todas as páginas têm o mesmo cabeçalho de filtros (**Ano, Mês, Unidade, Área e Nível**) e o menu lateral de navegação, que inclui um **Glossário de indicadores**.

### 1. Visão Geral do Quadro

![Visão Geral do Quadro](img/01-visao-geral-do-quadro.png)

| Visual | O que mostra | Como ler |
|---|---|---|
| **6 KPIs** | Headcount, admissões, desligamentos, idade média, tempo de casa e % de mulheres | Cada cartão traz a comparação com 2025 |
| **Evolução do headcount** | Linha do quadro ativo e barras de admissões e desligamentos, mês a mês | Quando as admissões ficam acima dos desligamentos, o quadro cresce |
| **Headcount por área** | Quantidade e % de cada área | Mostra onde está o maior volume de pessoas |
| **Headcount por nível** | Operacional até diretoria | Barras escuras = cargos de liderança |
| **Faixa etária** | Ativos por idade | Ajuda a planejar sucessão e benefícios |
| **Gênero** | Mulheres × homens no quadro e na liderança | Liderança feminina comparada com a meta |
| **Tempo de casa e unidades** | Distribuição por tempo de empresa e por unidade | Muitas pessoas com menos de 1 ano indicam alta renovação |

### 2. Movimentação e Turnover

![Movimentação e Turnover](img/02-movimentacao-e-turnover.png)

| Visual | O que mostra | Como ler |
|---|---|---|
| **6 KPIs** | Turnover anualizado e mensal, % voluntário, turnover precoce, admissões e dias para contratar | Selo de farol com a situação frente à meta |
| **Turnover mensal × meta** | Linha mensal com a meta de 1,8% | Pontos vermelhos = meses acima da meta |
| **Turnover por área** | Turnover anualizado e número de desligamentos | Barras vermelhas = áreas acima da meta de 20% |
| **Desligamentos por tempo de casa** | Em que momento as pessoas saem | Barras escuras = saídas no primeiro ano, ligadas a recrutamento e integração |
| **Voluntário × involuntário** | Desligamentos por mês | Voluntário = a pessoa pediu para sair |
| **Motivos de desligamento** | Ranking dos motivos | Ajuda a direcionar as ações de retenção |
| **Recrutamento por fonte** | Admissões e dias para contratar por fonte | Em vermelho, as fontes acima de 30 dias |

### 3. Absenteísmo e Horas Extras

![Absenteísmo e Horas Extras](img/03-absenteismo-e-horas-extras.png)

| Visual | O que mostra | Como ler |
|---|---|---|
| **6 KPIs** | Absenteísmo, horas extras (quantidade, custo e per capita), área mais crítica e principal motivo | – |
| **Absenteísmo mensal × meta** | Linha mensal com a meta de 3% | Março a maio concentram mais ausências |
| **Absenteísmo por área** | Ranking com a linha da meta | Vermelho = acima de 3% |
| **Horas extras por mês** | Horas (barras) e custo (linha) | Os picos de fim de ano coincidem com a sazonalidade da operação |
| **Motivos de ausência** | % das horas ausentes por motivo | Atestado médico é o principal motivo |
| **Horas extras por área** | Custo em R$ mil | Operações e Logística concentram o custo |

### 4. Remuneração e Desenvolvimento

![Remuneração e Desenvolvimento](img/04-remuneracao-e-desenvolvimento.png)

| Visual | O que mostra | Como ler |
|---|---|---|
| **6 KPIs** | Custo da folha (mês e ano), custo por colaborador, salário médio, treinamento e mulheres na liderança | – |
| **Custo mensal da folha** | Salário, encargos, benefícios e horas extras empilhados | O degrau em janeiro de 2026 é o reajuste anual |
| **Salário por nível** | Faixa (mínimo a máximo) e média | A amplitude mostra a dispersão salarial em cada nível |
| **Mulheres por nível** | % de mulheres e meta de 40% na liderança | Vermelho = níveis de liderança abaixo da meta |
| **Equidade salarial** | Salário médio de mulheres × homens por nível | Diferenças acima de 5% pedem análise por cargo |
| **Treinamento per capita** | Horas por colaborador e área, com a meta de 20 h | Azul-claro = abaixo da meta |
| **Escolaridade** | Distribuição dos ativos | – |

---

## 💡 Principais insights

| # | Tema | Insight |
|---|---|---|
| 1 | Quadro | O headcount cresceu de **1.251 para 1.323** (+72) em 12 meses. |
| 2 | Turnover | O turnover anualizado caiu de **29,0% para 23,6%**, mas segue **acima da meta de 20%**. |
| 3 | Turnover | **Atendimento (31%)**, **Comercial**, **Logística** e **Operações** estão acima da meta, e Operações sozinha responde por **43% dos desligamentos**. |
| 4 | Turnover | **38% das saídas acontecem no primeiro ano**, um sinal para revisar o recrutamento e a integração. O turnover precoce (até 90 dias) caiu de **16% para 10%**. |
| 5 | Absenteísmo | Caiu de **3,65% para 3,18%**, perto da meta de 3%. Atendimento, Operações e Logística ainda estão acima. |
| 6 | Diversidade | As mulheres são **29% do quadro** e **26% da liderança**, longe da meta de 40%. Gerência (19%) e Diretoria (11%) são os pontos mais críticos. |
| 7 | Equidade | Nos níveis **Técnico** e **Analista**, as mulheres ganham cerca de **9% menos** em média, o que pede uma revisão salarial. |
| 8 | Desenvolvimento | O treinamento per capita subiu de **15 h para 19,9 h**, quase na meta de 20 h. |

---

## 📖 Glossário de indicadores

| Indicador | Fórmula | Observação |
|---|---|---|
| **Headcount** | Colaboradores com admissão até a data e sem desligamento até a data | Foto no último dia do mês |
| **Headcount médio** | (Headcount do início do mês + headcount do fim do mês) ÷ 2 | Base do turnover |
| **Admissões** | Colaboradores com data de admissão no período | – |
| **Desligamentos** | Colaboradores com data de desligamento no período | – |
| **Turnover mensal** | Desligamentos do mês ÷ headcount médio do mês | Considera só as saídas (padrão de mercado) |
| **Turnover anualizado** | Soma do turnover mensal no período × 12 ÷ nº de meses | Permite comparar anos incompletos |
| **% Voluntário** | Desligamentos a pedido ÷ total de desligamentos | – |
| **Turnover precoce** | Desligamentos com até 90 dias de casa ÷ total de desligamentos | Mede a eficácia do recrutamento e da integração |
| **Dias para contratar** | Média de dias entre a abertura da vaga e a admissão | – |
| **Absenteísmo** | Horas ausentes ÷ horas previstas de trabalho | Horas previstas = dias úteis × 8 h |
| **Horas extras per capita** | Horas extras ÷ headcount ÷ meses | – |
| **Custo de horas extras** | Horas extras × (salário ÷ 220) × 1,5 | Adicional de 50% |
| **Custo da folha** | Salário + encargos (36,8%) + benefícios + horas extras | – |
| **Custo por colaborador** | Custo da folha do mês ÷ headcount | – |
| **Mulheres na liderança** | Mulheres em coordenação, gerência e diretoria ÷ total da liderança | – |
| **Equidade salarial** | Salário médio das mulheres ÷ salário médio dos homens − 1, por nível | Negativo = mulheres ganham menos |
| **Treinamento per capita** | Horas de treinamento ÷ colaboradores que passaram pelo ano | – |
| **Idade média / Tempo de casa** | Média de (data de referência − data de nascimento ou admissão) ÷ 365,25 | Em anos |

---

## 🚦 Metas e farol

| Indicador | Meta | 🟢 Dentro da meta | 🟡 Próximo da meta | 🔴 Fora da meta |
|---|---|---|---|---|
| Turnover mensal | 1,8% | ≤ 1,8% | até 15% acima da meta | acima disso |
| Turnover anualizado | 20% | ≤ 20% | até 23% | > 23% |
| Turnover precoce | 25% | ≤ 25% | até 28,75% | > 28,75% |
| Absenteísmo | 3,0% | ≤ 3,0% | até 3,45% | > 3,45% |
| Dias para contratar | 30 | ≤ 30 | até 34,5 | > 34,5 |
| Treinamento per capita | 20 h | ≥ 20 h | a partir de 18 h | < 18 h |
| Mulheres na liderança | 40% | ≥ 40% | a partir de 36% | < 36% |

> Regra do farol: para indicadores em que **menor é melhor**, o amarelo vai até **15% acima** da meta. Para indicadores em que **maior é melhor**, o amarelo vai até **10% abaixo**. As metas ficam na tabela `dMetas`, então podem mudar sem mexer nas medidas.

---

## 🧱 Modelo de dados

```
                         ┌──────────────┐
                         │ dCalendario  │
                         └──────┬───────┘
  ┌──────────┐          ┌───────┴────────┐          ┌───────────┐
  │  dArea   ├──────────┤  dFuncionario  ├──────────┤  dNivel   │
  └──────────┘          │ (1 linha por   │          └───────────┘
  ┌──────────┐          │  colaborador)  │          ┌───────────┐
  │ dUnidade ├──────────┤                │          │  dMetas   │ (desconectada)
  └──────────┘          └───────┬────────┘          └───────────┘
            ┌───────────────┬───┴───────────┬──────────────────┐
     ┌──────┴──────┐ ┌──────┴──────┐ ┌──────┴──────┐ ┌─────────┴─────┐
     │fAbsenteismo │ │fHorasExtras │ │   fFolha    │ │ fTreinamento  │
     │(pessoa/mês) │ │(pessoa/mês) │ │(pessoa/mês) │ │ (pessoa/ano)  │
     └─────────────┘ └─────────────┘ └─────────────┘ └───────────────┘
```

> **Ponto de atenção:** `dFuncionario` tem **duas datas** (admissão e desligamento). Para o headcount, o calendário **não** se relaciona com elas: a medida usa a data selecionada como corte. Admissões e desligamentos usam `USERELATIONSHIP` com **relacionamentos inativos**.

### 📁 Tabelas ([`dados/`](dados/))

| Tabela | Tipo | Linhas | Conteúdo |
|---|---|---:|---|
| `dFuncionario.csv` | Dimensão principal | 1.961 | Cadastro com sexo, nascimento, admissão, desligamento, tipo e motivo, área, nível, unidade, salário, escolaridade, fonte de recrutamento e dias para contratar |
| `fAbsenteismo.csv` | Fato | 28.889 | Horas previstas, horas ausentes e motivo, por pessoa e mês |
| `fHorasExtras.csv` | Fato | 28.889 | Horas extras e valor, por pessoa e mês |
| `fFolha.csv` | Fato | 28.889 | Salário, encargos, benefícios e horas extras, por pessoa e mês |
| `fTreinamento.csv` | Fato | 3.176 | Horas de treinamento por pessoa e ano |
| `dArea.csv` | Dimensão | 8 | Área e diretoria |
| `dNivel.csv` | Dimensão | 6 | Nível hierárquico, ordem e se é liderança |
| `dUnidade.csv` | Dimensão | 4 | Unidade e UF |
| `dMetas.csv` | Parâmetro | 7 | Meta de cada indicador e a regra (maior ou menor é melhor) |
| `dCalendario.csv` | Dimensão | 730 | Datas de 2025 e 2026 |

---

## 🧮 Medidas DAX

```DAX
-- ===================== QUADRO =====================
Headcount =
    VAR _data = MAX ( dCalendario[data] )
    RETURN
        CALCULATE (
            COUNTROWS ( dFuncionario ),
            dFuncionario[data_admissao] <= _data,
            OR ( ISBLANK ( dFuncionario[data_desligamento] ), dFuncionario[data_desligamento] > _data ),
            REMOVEFILTERS ( dCalendario )
        )

Headcount Início do Mês =
    CALCULATE ( [Headcount], DATEADD ( ENDOFMONTH ( dCalendario[data] ), -1, MONTH ) )

Headcount Médio = DIVIDE ( [Headcount] + [Headcount Início do Mês], 2 )

Admissões =
    CALCULATE ( COUNTROWS ( dFuncionario ),
        USERELATIONSHIP ( dCalendario[data], dFuncionario[data_admissao] ) )

Desligamentos =
    CALCULATE ( COUNTROWS ( dFuncionario ),
        USERELATIONSHIP ( dCalendario[data], dFuncionario[data_desligamento] ) )

Idade Média =
    AVERAGEX ( FILTER ( dFuncionario, [Headcount] > 0 ),
        DATEDIFF ( dFuncionario[data_nascimento], MAX ( dCalendario[data] ), DAY ) / 365.25 )

Tempo Médio de Casa =
    AVERAGEX ( FILTER ( dFuncionario, [Headcount] > 0 ),
        DATEDIFF ( dFuncionario[data_admissao], MAX ( dCalendario[data] ), DAY ) / 365.25 )

% Mulheres = DIVIDE ( CALCULATE ( [Headcount], dFuncionario[sexo] = "F" ), [Headcount] )

% Mulheres na Liderança =
    DIVIDE ( CALCULATE ( [Headcount], dFuncionario[sexo] = "F", dNivel[lideranca] = "Sim" ),
             CALCULATE ( [Headcount], dNivel[lideranca] = "Sim" ) )

-- ===================== TURNOVER =====================
Turnover Mensal = DIVIDE ( [Desligamentos], [Headcount Médio] )

Turnover Anualizado =
    VAR _meses = DISTINCTCOUNT ( dCalendario[ano_mes] )
    RETURN SUMX ( VALUES ( dCalendario[ano_mes] ), [Turnover Mensal] ) * 12 / _meses

% Desligamento Voluntário =
    DIVIDE ( CALCULATE ( [Desligamentos], dFuncionario[tipo_desligamento] = "Voluntário" ), [Desligamentos] )

Turnover Precoce =
    DIVIDE (
        CALCULATE ( [Desligamentos],
            FILTER ( dFuncionario, dFuncionario[data_desligamento] - dFuncionario[data_admissao] <= 90 ) ),
        [Desligamentos] )

Dias para Contratar =
    CALCULATE ( AVERAGE ( dFuncionario[dias_para_contratar] ),
        USERELATIONSHIP ( dCalendario[data], dFuncionario[data_admissao] ) )

-- ===================== ABSENTEÍSMO E HORAS EXTRAS =====================
Horas Ausentes  = SUM ( fAbsenteismo[horas_ausentes] )
Horas Previstas = SUM ( fAbsenteismo[horas_previstas] )
Absenteísmo %   = DIVIDE ( [Horas Ausentes], [Horas Previstas] )

Horas Extras        = SUM ( fHorasExtras[horas_extras] )
Custo Horas Extras  = SUM ( fHorasExtras[valor_horas_extras] )
HE per Capita Mês   = DIVIDE ( [Horas Extras], [Headcount] ) / DISTINCTCOUNT ( dCalendario[ano_mes] )

-- ===================== FOLHA E EQUIDADE =====================
Custo da Folha =
    SUM ( fFolha[salario] ) + SUM ( fFolha[encargos] ) + SUM ( fFolha[beneficios] ) + SUM ( fFolha[horas_extras] )
Custo por Colaborador = DIVIDE ( [Custo da Folha], [Headcount] )
Salário Médio = AVERAGE ( fFolha[salario] )

Gap Salarial de Gênero =
    DIVIDE ( CALCULATE ( [Salário Médio], dFuncionario[sexo] = "F" ),
             CALCULATE ( [Salário Médio], dFuncionario[sexo] = "M" ) ) - 1

-- ===================== DESENVOLVIMENTO =====================
Treinamento per Capita = AVERAGE ( fTreinamento[horas_treinamento] )

-- ===================== METAS E FAROL =====================
Meta Turnover    = LOOKUPVALUE ( dMetas[meta], dMetas[indicador], "Turnover anualizado" )
Meta Absenteísmo = LOOKUPVALUE ( dMetas[meta], dMetas[indicador], "Absenteísmo" )

Farol Turnover =
    SWITCH ( TRUE (),
        [Turnover Anualizado] <= [Meta Turnover],        "Dentro da meta",
        [Turnover Anualizado] <= [Meta Turnover] * 1.15, "Próximo da meta",
                                                         "Fora da meta" )

Cor Farol Turnover =    -- formatação condicional por valor do campo
    SWITCH ( [Farol Turnover],
        "Dentro da meta",  "#2E7D5B",
        "Próximo da meta", "#B7791F",
                           "#B42318" )

-- ===================== COMPARAÇÃO COM O ANO ANTERIOR =====================
Desligamentos LY = CALCULATE ( [Desligamentos], SAMEPERIODLASTYEAR ( dCalendario[data] ) )
Absenteísmo LY   = CALCULATE ( [Absenteísmo %], SAMEPERIODLASTYEAR ( dCalendario[data] ) )
```

---

## 🗄️ Camada SQL (PostgreSQL)

Os dados ficam em um banco **PostgreSQL** (schema `rh`). Os números das telas saem das **views SQL** abaixo, que o Power BI lê direto do banco.

| Arquivo | O que faz |
|---|---|
| [`sql/01_criar_tabelas.sql`](sql/01_criar_tabelas.sql) | Cria o schema, as tabelas com chaves primárias e estrangeiras e os índices |
| [`sql/02_carregar_dados.sql`](sql/02_carregar_dados.sql) | Carrega os CSVs da pasta `dados/` e confere a quantidade de linhas |
| [`sql/03_views_indicadores.sql`](sql/03_views_indicadores.sql) | Cria as views com os indicadores de cada visual |

### Views criadas

| View | Indicador |
|---|---|
| `vw_funcionarios` | Base: cadastro com área, nível e unidade |
| `vw_movimentacao_mensal` | Headcount de início e fim, admissões, desligamentos e turnover por mês (`LATERAL`) |
| `vw_kpis` | Turnover, % voluntário, turnover precoce, absenteísmo, dias para contratar e treinamento por ano |
| `vw_quadro_ativo` | Ativos em 30/11/2026 com idade, anos de casa e faixa de tempo de casa |
| `vw_perfil_quadro` | Headcount, idade média, tempo de casa, % mulheres e % mulheres na liderança |
| `vw_headcount_area / vw_headcount_nivel / vw_tempo_casa` | Composição do quadro |
| `vw_turnover_area` | Turnover anualizado por área comparado com a meta |
| `vw_motivos_desligamento` | Motivos e participação |
| `vw_desligamento_tempo_casa` | Em que momento as pessoas saem |
| `vw_recrutamento_fonte` | Admissões e dias para contratar por fonte |
| `vw_absenteismo_mensal / _area / _motivo` | Absenteísmo por mês, área e motivo |
| `vw_horas_extras` | Horas e custo por mês e área |
| `vw_custo_folha_mensal` | Custo da folha e custo por colaborador |
| `vw_equidade_salarial` | Salário médio, mínimo e máximo por nível e diferença entre mulheres e homens |
| `vw_treinamento_area` | Horas per capita por área comparadas com a meta |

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
3. Confira os resultados: `SELECT * FROM rh.vw_kpis;`
4. No **Power BI**: *Obter dados → Banco de dados PostgreSQL*, selecione as tabelas do schema `rh`, monte os relacionamentos do modelo, marque a tabela de calendário como **tabela de datas** e cole as medidas DAX.

---

<div align="center">

[⬅️ Voltar ao portfólio](../../README.md)

</div>
