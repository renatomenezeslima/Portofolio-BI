<div align="center">

# 📊 Gestão à Vista | Seguradora (Saúde, Vida e Ramos Elementares)

**Painel executivo de indicadores financeiros em Power BI: sinistralidade, prêmio, sinistro, orçado × realizado e forecast**

<img src="https://img.shields.io/badge/Power%20BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black"/>
<img src="https://img.shields.io/badge/DAX-F2C811?style=for-the-badge&logo=powerbi&logoColor=black"/>
<img src="https://img.shields.io/badge/Power%20Query-217346?style=for-the-badge&logo=microsoftexcel&logoColor=white"/>
<img src="https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=databricks&logoColor=white"/>
<img src="https://img.shields.io/badge/Star%20Schema-6A1B9A?style=for-the-badge&logo=databricks&logoColor=white"/>

</div>

> ℹ️ **Painel desenvolvido para uma seguradora.** As telas abaixo reproduzem o layout original com **números fictícios**. Marca, logotipo e valores reais da empresa foram removidos.

---

## 🎯 Problema de negócio

A diretoria precisava de uma **"gestão à vista"**: um único lugar para acompanhar os indicadores **táticos operacionais, regulatórios e estratégicos** das três linhas de negócio (**Saúde, Vida e Ramos Elementares**), comparando:

- **Realizado × Orçado × Forecast**;
- o **mês atual** com o **acumulado do ano**;
- o ano corrente com os **anos anteriores**;
- a **polaridade** de cada indicador (se subir é bom ou ruim).

## 💡 Solução

Um relatório em **Power BI** com **navegação de aplicativo**: capa com os grupos de indicadores, menus por linha de negócio, uma tabela-resumo com farol de atingimento e **uma página de detalhe para cada indicador**, com gráfico, cartões de meta e painel de seleção à direita.

---

## 🧭 Navegação

```
Capa (Gestão à Vista)
 ├── Táticos operacionais
 │    ├── Saúde ── Financeiros ──► 1. Indicadores financeiros (tabela-resumo)
 │    │                              ├── 1.1 Sinistralidade
 │    │                              ├── 1.2 Sinistro Retido × Prêmio Ganho
 │    │                              │     └── 1.2.2 Composição do Sinistro Retido
 │    │                              ├── 1.4 Sinistro Avisado Líquido
 │    │                              └── 1.5 a 1.8 …
 │    ├── Saúde ── Assistenciais
 │    ├── Ramos Elementares ── Financeiros
 │    └── Vida ── Financeiros
 ├── Regulatórios
 ├── Estratégicos
 └── Biblioteca de informações da diretoria
```

- **Botões de navegação** em todas as páginas (Início, Saúde/Assistencial, RE/Financeiro, Vida/Financeiro, Voltar).
- **Breadcrumb clicável** mostrando o caminho (ex.: *Indicadores tático operacionais > Saúde > Financeiro > Visão contábil > 1.1 Sinistralidade*).
- **Ícone "i"** em cada indicador, com um tooltip explicando a definição.

---

## 🖼️ Telas

### Capa e menu

| Capa | Indicadores táticos operacionais |
|---|---|
| ![Capa](img/01-capa.png) | ![Menu táticos operacionais](img/02-menu-taticos.png) |

### 1. Indicadores financeiros (tabela-resumo)

![Indicadores financeiros](img/03-indicadores-financeiros.png)

Cada linha é um indicador clicável que leva para a sua página de detalhe. As colunas mostram **polaridade** (▲ quanto maior, melhor; ▼ quanto menor, melhor), **Realizado, Orçado, Forecast** e **Atingimento** com farol 🟢🟡🔴. Os indicadores ficam separados em **Visão contábil** e **Visão gerencial**, e a visão gerencial tem filtros de **Pagamento** e **Tipo de Contrato**. Um botão alterna entre **Acumulado** e **Mensal**.

### 1.1 Sinistralidade

![Sinistralidade](img/04-sinistralidade.png)

Linha do realizado contra o orçado, com cartões de **Realizado, Orçado/Meta, Diferença da meta (pp)** e **variação contra dezembro do ano anterior**. No painel à direita, o usuário escolhe **quais séries ver** (anos de 2021 a 2026, orçados de cada ano, projeção original e realizado/projetado).

### 1.2 Sinistro Retido × Prêmio Ganho

![Prêmio ganho e sinistro retido](img/05-premio-x-sinistro.png)

Prêmio e sinistro no mesmo gráfico, realizado (linha cheia) contra orçado (tracejado). Tem seletor de **visão per capita**, atalho para a **composição do sinistro** e escolha livre de métricas.

### 1.2.2 Composição do Sinistro Retido

![Composição do sinistro retido](img/06-composicao-sinistro.png)

Mostra como o sinistro retido se forma: **Aviso Líquido Realizado**, **Coparticipação emitida**, **PEONA** (provisão de eventos ocorridos e não avisados) e **Recuperação pós-pagamento**, em uma janela móvel de **13 meses**.

### 1.4 Sinistro Avisado Líquido

![Sinistro avisado líquido](img/07-sinistro-avisado.png)

Comparação **ano contra ano** (2023 a 2026), com abas para abrir por **tipo de rede, tipo de prestador, ranking de prestadores** e **tipo de sinistro**, além de filtros por categoria (clínica, hospital, laboratório, home care, reembolso…), UF, grupo de prestador, ação judicial e pré/pós-pagamento.

---

## 🧱 Modelo de dados (Star Schema)

```
                         ┌──────────────┐
                         │  dCalendario │
                         └──────┬───────┘
┌──────────────┐   ┌────────────┼────────────┐   ┌───────────────┐
│  dProduto    │───┤   fSinistro            ├───│  dPrestador   │
│ (Saúde/Vida/ │   │   fPremio              │   │ (tipo, grupo, │
│  RE)         │   │   fOrcamento           │   │  UF, rede)    │
└──────────────┘   │   fProvisao (PEONA)    │   └───────────────┘
┌──────────────┐   │   fCoparticipacao      │   ┌───────────────┐
│ dTipoContrato│───┤   fRecuperacao         ├───│ dTipoSinistro │
└──────────────┘   │   fBeneficiarios       │   └───────────────┘
                   └────────────────────────┘
      Tabelas desconectadas: tbVisualizacao · tbMetricas · tbIndicadores
```

### Tabelas fato

| Tabela | Grão | Principais campos |
|---|---|---|
| **fSinistro** | evento/mês | valor avisado, valor pago, data de aviso, data de pagamento, prestador, tipo de sinistro, flag ação judicial, pré/pós-pagamento |
| **fPremio** | contrato/mês | prêmio emitido, prêmio ganho, produto, tipo de contrato |
| **fOrcamento** | indicador/produto/mês | valor orçado, versão (orçado, projeção original, forecast) |
| **fProvisao** | mês | PEONA constituída e revertida |
| **fCoparticipacao** | mês | coparticipação emitida |
| **fRecuperacao** | mês | recuperação pós-pagamento |
| **fBeneficiarios** | mês | vidas ativas, para os indicadores per capita |

### Dimensões

| Dimensão | Uso |
|---|---|
| **dCalendario** | Ano, mês, Ano/Mês, flag dos últimos 13 meses, inteligência de tempo (acumulado no ano, ano anterior) |
| **dProduto** | Linha de negócio (Saúde, Vida, Ramos Elementares) |
| **dPrestador** | Tipo (clínica, hospital, laboratório, home care…), grupo, UF, rede direta ou indireta |
| **dTipoSinistro** | Classificação do sinistro |
| **dTipoContrato** | Tipo de contrato e forma de pagamento |

### Tabelas desconectadas (controle dos botões)

| Tabela | Função |
|---|---|
| **tbVisualizacao** | Botão **Acumulado / Mensal** |
| **tbMetricas** | Botões de séries (2021…2026, Orçado 20XX, Projeção, Realizado/Projetado) via **parâmetro de campo** |
| **tbIndicadores** | Lista da tabela-resumo, com ordem, grupo (visão contábil ou gerencial), polaridade e página de destino |

---

## 🧮 Principais medidas (DAX)

```DAX
-- Base
Prêmio Ganho        = SUM ( fPremio[PremioGanho] )
Sinistro Avisado    = SUM ( fSinistro[ValorAvisado] )
Sinistro Pago       = SUM ( fSinistro[ValorPago] )
Copart Emitida      = SUM ( fCoparticipacao[Valor] )
Recup Pos Pagamento = SUM ( fRecuperacao[Valor] )
Var PEONA           = SUM ( fProvisao[Constituicao] ) - SUM ( fProvisao[Reversao] )

-- Composição do sinistro retido
Sinistro Retido =
    [Sinistro Avisado] - [Copart Emitida] - [Recup Pos Pagamento] + [Var PEONA]

-- Sinistralidade
Sinistralidade = DIVIDE ( [Sinistro Retido], [Prêmio Ganho] )

-- Acumulado no ano
Sinistro Retido YTD = TOTALYTD ( [Sinistro Retido], dCalendario[Data] )
Prêmio Ganho YTD    = TOTALYTD ( [Prêmio Ganho], dCalendario[Data] )
Sinistralidade YTD  = DIVIDE ( [Sinistro Retido YTD], [Prêmio Ganho YTD] )

-- Botão Acumulado / Mensal
Sinistralidade Exibida =
    SWITCH (
        SELECTEDVALUE ( tbVisualizacao[Opcao], "Acumulado" ),
        "Acumulado", [Sinistralidade YTD],
        "Mensal",    [Sinistralidade]
    )

-- Orçado e atingimento
Sinistralidade Orçada =
    DIVIDE (
        CALCULATE ( SUM ( fOrcamento[Valor] ), fOrcamento[Indicador] = "Sinistro Retido" ),
        CALCULATE ( SUM ( fOrcamento[Valor] ), fOrcamento[Indicador] = "Prêmio Ganho" )
    )

Diferença Meta (pp) = ( [Sinistralidade Exibida] - [Sinistralidade Orçada] ) * 100

-- Comparação com dezembro do ano anterior
Sinistralidade Dez AA =
    CALCULATE (
        [Sinistralidade YTD],
        DATESYTD ( ENDOFYEAR ( SAMEPERIODLASTYEAR ( dCalendario[Data] ) ) )
    )
Var Dez AA (pp) = ( [Sinistralidade YTD] - [Sinistralidade Dez AA] ) * 100

-- Per capita
Sinistro Pago per Capita =
    DIVIDE ( [Sinistro Pago], AVERAGE ( fBeneficiarios[VidasAtivas] ) )

-- % de coparticipação sobre sinistro pago
% Copart s/ Sinistro Pago = DIVIDE ( [Copart Emitida], [Sinistro Pago] )

-- Farol de atingimento, respeitando a polaridade
Farol Atingimento =
    VAR _pol  = SELECTEDVALUE ( tbIndicadores[Polaridade] )   -- 1 = maior é melhor | -1 = menor é melhor
    VAR _diff = ( [Realizado Indicador] - [Orçado Indicador] ) * _pol
    RETURN
        SWITCH ( TRUE (),
            ISBLANK ( [Orçado Indicador] ), BLANK (),
            _diff >= 0,                     "🟢",
            _diff >= -0.02,                 "🟡",
                                            "🔴" )

-- Janela móvel de 13 meses (usada como filtro visual)
Flag 13 Meses =
    VAR _fim = MAX ( dCalendario[Data] )
    RETURN IF ( MAX ( dCalendario[Data] ) > EDATE ( _fim, -13 ), 1, 0 )
```

---

## ⚙️ Destaques técnicos

- **Navegação estilo aplicativo** com botões, indicadores (bookmarks), breadcrumb e botão "Voltar".
- **Tabela-resumo dinâmica** com polaridade por indicador e **farol de atingimento** por formatação condicional.
- **Acumulado × Mensal** em um clique (tabela desconectada + `SWITCH`).
- **Seleção livre de séries** com **parâmetros de campo**: o usuário monta o gráfico com os anos e orçados que quiser.
- **Inteligência de tempo**: acumulado no ano, mesmo período do ano anterior, dezembro do ano anterior e janela de 13 meses.
- **Composição do sinistro** (aviso, coparticipação, PEONA, recuperação) para explicar a variação do sinistro retido.
- **Abertura por prestador** (tipo, grupo, UF, rede, ranking) para achar a origem dos custos.
- **Tooltips "i"** com a definição de cada indicador.
- **Identidade visual padronizada**: cores por linha de negócio e o mesmo layout em todas as páginas de detalhe.

---

<div align="center">

[⬅️ Voltar ao portfólio](../../README.md)

</div>
