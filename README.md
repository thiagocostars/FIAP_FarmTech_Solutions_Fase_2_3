# PROJETO: ANÁLISE EXPLORATÓRIA DE DADOS DO AGRONEGÓCIO

## Visão Geral

Este projeto realiza a Análise Exploratória de Dados (AED) de focos ativos de queimadas no Brasil para avaliar a volatilidade e o risco climático, conforme os requisitos do trabalho. A análise foi conduzida no R.

---

## 1. Fonte de Dados e Estrutura

**Fonte:** INPE (Instituto Nacional de Pesquisas Espaciais)
**Período Analisado:** Janeiro de 2023 a Outubro de 2025 (34 meses).
**Arquivo de Dados:** `monitoramento_dos_focos_ativos.csv`

O arquivo CSV contém as quatro tipologias de variáveis:

1.  **Quantitativa Discreta (`Focos_Discreta`):** Contagem mensal de focos.
2.  **Quantitativa Contínua (`Aumento_Percentual`):** Variação percentual dos focos (métrica principal da AED).
3.  **Qualitativa Nominal (`Estacao_Nominal`):** Categoria sem ordem (Chuva/Seca).
4.  **Qualitativa Ordinal (`Classificacao_Ordinal`):** Categoria com ordem hierárquica (Baixo/Médio/Alto risco).

---

## 2. Análise Exploratória (AED) e Resultados Chave

A AED foi realizada na variável **Aumento\_Percentual** e é detalhada no script R (`thiagosales_rm567889_fase2_cap9.R`).

### Resultados Estatísticos

A análise confirmou a **extrema volatilidade** do dado de queimadas:

* **Medidas de Dispersão:** O **Coeficiente de Variação (CV) de 117.81%** confirma que a variação mensal é altamente imprevisível.
* **Tendência Central:** A **Mediana (21.16%)** e a **Média (25.27%)** são elevadas, mas o grande Desvio Padrão (73.23) prova que há muita dispersão em torno dessa média.
* **Separatrizes:** O alcance total de variação é de **-80.05% (queda máxima)** a **205.37% (pico máximo)**.

---

## 3. Entregáveis Gráficos

O script R gerou três arquivos de imagem PNG na pasta de trabalho, que visualizam os resultados:

* **`histograma_aumento_percentual.png`**: Distribuição de frequência da variável contínua.
* **`boxplot_aumento_percentual.png`**: Visualização dos Quartis e identificação de **outliers** (os picos de variação).
* **`grafico_barras_estacao.png`**: Frequência absoluta de meses de Chuva (19) vs. Seca (15).

---

## 4. Como Executar o Código

1.  Garanta que o script R e o arquivo CSV estejam na mesma pasta.
2.  O comando **`setwd("M:/GitHub/FIAP/FIAP_FarmTech_Solutions_Fase_2_3")`** no início do script força o RStudio a encontrar o CSV.
3.  Execute o script no RStudio para gerar os gráficos e as estatísticas.