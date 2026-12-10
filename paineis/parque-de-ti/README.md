<div align="center">

# 🖥️ Parque de TI | Órgão Público

**Painel gerencial de inventário de ativos de TI, com cruzamento de dados de RH**

<img src="https://img.shields.io/badge/Qlik%20Sense-009848?style=for-the-badge&logo=qlik&logoColor=white"/>
<img src="https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=databricks&logoColor=white"/>
<img src="https://img.shields.io/badge/ETL-FF6F00?style=for-the-badge&logo=apacheairflow&logoColor=white"/>
<img src="https://img.shields.io/badge/Geoanálise-2E7D32?style=for-the-badge&logo=openstreetmap&logoColor=white"/>

</div>

> ℹ️ Painel desenvolvido para um órgão público. Nomes, logotipos e dados sensíveis foram removidos das imagens.

---

## 🎯 Problema de negócio

O órgão tinha **milhares de equipamentos de TI** (computadores, notebooks, impressoras e switches) espalhados por **dezenas de municípios**, mas não tinha uma visão consolidada para responder perguntas como:

- Quantos equipamentos temos e **onde eles estão**?
- Quantos estão **obsoletos** (mais de 5 anos) e precisam entrar no plano de renovação?
- Quais máquinas estão **paradas ou ociosas**?
- O número de máquinas está **coerente com o número de servidores** em cada unidade?
- Como está a **utilização de disco** e a distribuição de **sistemas operacionais**?

## 💡 Solução

Um aplicativo em **Qlik Sense** que integra a base de **inventário de TI** com a base de **Recursos Humanos**, com cargas automáticas e histórico mensal (fotografias), permitindo acompanhar o parque de TI do geral até o detalhe de cada equipamento.

---

## 📊 Dashboard principal

![Dashboard principal](img/01-dashboard.png)

**O que a tela mostra:**

| Elemento | Pergunta que responde |
|---|---|
| **KPIs no topo** | Total de ativos, ativos com mais de 5 anos, idade média do parque, % de uso de disco e máquinas inativas há mais de 50 dias |
| **Ativos por faixa de idade** | Qual parte do parque já está obsoleta ou perto disso? |
| **Mapa de localização** | Onde estão os equipamentos, município por município |
| **17 filtros** | Recortes por grau, município, setor, tipo de máquina, sistema operacional, ano de fabricação, IP, inatividade e mais |

---

## 📍 Distribuição e detalhamento

![Ativos por município, sistema operacional e fabricante](img/02-dimensoes-e-tabela.png)

- **Ativos por dimensão:** ranking dos municípios com mais equipamentos.
- **Ativos por sistema operacional:** acompanhamento da migração para o Windows 11 e identificação de versões antigas.
- **Tabela dinâmica:** o usuário escolhe a hierarquia (município → fabricante → faixa de idade → sistema operacional) e compara o total de ativos com os inativos há mais de 50 dias.

---

## 🧭 Navegação pelo menu

O app tem um **menu lateral fixo**, e cada botão leva para uma página específica:

| Botão | Página |
|---|---|
| ℹ️ **Sobre** | Objetivo do painel e público-alvo |
| 📊 **Dashboard** | Visão geral com KPIs, faixa de idade, mapa e distribuição |
| 📍 **Comarcas** | Detalhamento por unidade e município |
| 💻 **Softwares** | Softwares instalados, quantidade e fornecedores |
| 🖥️ **Base Ativos** | Lista detalhada de cada equipamento |
| 👥 **RH** | Servidores, cargos e modalidade de trabalho (presencial e teletrabalho) |
| 📈 **Ativos x RH** | Comparativo entre máquinas e servidores, para encontrar máquinas ociosas |
| 📖 **Dicionário** | Dicionário de dados com campos e definições |
| 🔄 **Release** | Histórico de versões e melhorias do painel |
| ✅ **Regras** | Regras de cálculo de cada indicador |

---

## 📐 Regras dos indicadores

Definições conforme o Dicionário de Dados do painel.

### Ativos de TI

| Indicador | Regra |
|---|---|
| **QTD Ativos** | Quantidade total de ativos no inventário. |
| **% Ativos c/ mais de 5 anos** | Razão entre os ativos com data de fabricação superior a 5 anos e o total de ativos. |
| **Méd. Idade dos ativos (anos)** | Média do tempo de vida dos ativos (em anos), a partir da data de fabricação. |
| **Inativos há +30 dias** | Ativos cujo cliente do ITOM não realizou nova captura de informações nos últimos 30+ dias. |
| **Tamanho do Disco (MB)** | Tamanho total do disco em MB. |
| **Utilização do Disco (MB)** | Espaço utilizado do disco em MB. |
| **Espaço Livre em Disco** | Espaço disponível total no disco dos ativos. |
| **% Utilização de Disco** | Razão entre o espaço utilizado do disco e o total. |
| **% Utilização Disco Primário** | Razão entre o espaço utilizado do disco primário (sistema) e o total de espaço do disco. |
| **Méd. utiliz. disco primário** | Média do espaço ocupado no disco primário (do sistema). |

### Servidores e uso das máquinas

| Indicador | Regra |
|---|---|
| **QTD Servidores** | Quantidade total de matrículas ativas. |
| **QTD. Servidores (ITOM)** | Quantidade total de últimos usuários que tiveram login registrado nos ativos. |
| **Máquinas Ociosas (ITOM)** | Quantidade total de ativos registrados no ITOM menos a quantidade total de últimos usuários com login registrado. |
| **Máquinas Ociosas (RH)** | Quantidade total de ativos registrados no ITOM menos a quantidade total de matrículas ativas no RH. |
| **QTD. Teletrabalho (TOTAL)** | Quantidade de servidores em teletrabalho total. |
| **QTD. Teletrabalho (PARCIAL)** | Quantidade de servidores em teletrabalho parcial. |
| **Porcentagem em Teletrabalho** | Quantidade total de servidores em teletrabalho sobre o total de servidores. |

---

## ⚙️ Destaques técnicos

- **ETL em etapas** no script de carga: variáveis, inventário de TI, RH, municípios, tabela de vínculo (link table), fotografias e finalização.
- **Histórico por fotografia (snapshot):** cada carga guarda a "foto" do dia, e os indicadores usam *set analysis* com `Max(data_foto)` para mostrar sempre a situação mais recente sem perder o histórico.
- **Validação de integridade:** etapa no script que verifica a consistência dos dados, como usuários vinculados a mais de um equipamento.
- **Integração de duas fontes:** inventário de TI × base de RH, para calcular as **máquinas ociosas**.
- **Medidas mestres e dimensões hierárquicas (drill-down)**, como município → função e município → tipo de servidor.
- **Geoanálise** com mapa por município.
- **Monitoramento das tarefas de recarga** do Qlik Server no próprio script.
- **Documentação dentro do app:** páginas de Sobre, Regras, Dicionário de Dados e Release.

---

<div align="center">

[⬅️ Voltar ao portfólio](../../README.md)

</div>
