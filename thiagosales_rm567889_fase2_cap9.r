# thiagosales_rm567889_fase2_cap9 

# ----------------------------------------------------------------------
setwd("M:/GitHub/FIAP/FIAP_FarmTech_Solutions_Fase_2_3") 

# ----------------------------------------------------------------------
# 1. Carregamento de Pacotes e Dados
# ----------------------------------------------------------------------
library(readr)

df <- read_csv("monitoramento_dos_focos_ativos.csv", na = c("NaN")) 

# ----------------------------------------------------------------------
# Funcao auxiliar para calcular a Moda
# ----------------------------------------------------------------------
get_mode <- function(v) {
   v <- v[!is.na(v)] 
   uniqv <- unique(v)
   uniqv[which.max(tabulate(match(v, uniqv)))]
}

# ======================================================================
# 3. Análise Exploratória da Variável QUANTITATIVA (Aumento_Percentual)
# ======================================================================

var_quantitativa <- df$aumento_percentual_quantitativa_continua

cat("\n====================================================\n")
cat("          ANÁLISE EXPLORATÓRIA - AUMENTO PERCENTUAL        \n")
cat("====================================================\n")

# A. Medidas de Tendência Central
cat("\n--- A. Medidas de Tendência Central ---\n")
print(paste("Média:", round(mean(var_quantitativa, na.rm = TRUE), 2)))
print(paste("Mediana:", round(median(var_quantitativa, na.rm = TRUE), 2)))
print(paste("Moda:", round(get_mode(var_quantitativa), 2)))

# B. Medidas de Dispersão
cat("\n--- B. Medidas de Dispersão ---\n")
print(paste("Desvio Padrão (SD):", round(sd(var_quantitativa, na.rm = TRUE), 2)))
print(paste("Variância:", round(var(var_quantitativa, na.rm = TRUE), 2)))
cv <- (sd(var_quantitativa, na.rm = TRUE) / mean(abs(var_quantitativa), na.rm = TRUE)) * 100
print(paste("Coeficiente de Variação (CV):", round(cv, 2), "%"))

# C. Medidas Separatrizes
cat("\n--- C. Medidas Separatrizes (Resumo Estatístico) ---\n")
print(summary(var_quantitativa))
cat("\nQuartis (0%, 25%, 50%, 75%, 100%):\n")
print(quantile(var_quantitativa, probs = c(0, 0.25, 0.5, 0.75, 1), na.rm = TRUE))

# D. Análise Gráfica Quantitativa
png("histograma_aumento_percentual.png") 
hist(var_quantitativa, 
     main = "Histograma do Aumento Percentual de Focos Ativos",
     xlab = "Aumento Percentual (%)",
     ylab = "Frequência",
     col = "darkgreen",
     border = "white")
dev.off() 

png("boxplot_aumento_percentual.png") 
boxplot(var_quantitativa, 
        main = "Boxplot do Aumento Percentual de Focos Ativos",
        ylab = "Aumento Percentual (%)",
        col = "lightgreen")
dev.off() 


# ======================================================================
# 4. Análise Gráfica da Variável QUALITATIVA (Estação)
# ======================================================================

var_qualitativa <- df$estacao_qualitativa_nominal

cat("\n====================================================\n")
cat("          ANÁLISE GRÁFICA - ESTAÇÃO (NOMINAL)         \n")
cat("====================================================\n")

tabela_frequencia <- table(var_qualitativa)
cat("\nTabela de Frequência Absoluta:\n")
print(tabela_frequencia)

# Gráfico de Barras
png("grafico_barras_estacao.png") 
cores <- c("brown", "skyblue") 
barplot(tabela_frequencia,
        main = "Distribuição de Frequência por Estação",
        xlab = "Estação",
        ylab = "Frequência (Contagem)",
        col = cores,
        border = "black")
dev.off()