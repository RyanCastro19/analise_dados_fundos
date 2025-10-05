# Pacotes necessários
library(ggplot2)
library(treemapify)
library(dplyr)
library(scales)

# --- 1. Financiamento Aprovado por Tema ---

gcf_dados <- data.frame(
  Tema = c("Mitigação", "Adaptação", "Transversal"),
  Valor = c(5.9, 3.2, 4.8)
)

grafico_gcf_tema <- ggplot(gcf_dados, aes(area = Valor, fill = Tema, label = Tema)) +
  geom_treemap() +
  geom_treemap_text(colour = "white", place = "centre", grow = TRUE, reflow = TRUE) +
  scale_fill_manual(values = c("Mitigação" = "#00BFC4", "Adaptação" = "#F8766D", "Transversal" = "#7CAE00")) +
  ggtitle("Financiamento Aprovado pelo GCF por Tema") +
  theme(legend.position = "none")

print(grafico_gcf_tema)


# --- 2. Áreas Focais do GEF ---

gef_areas <- data.frame(
  Area = c("Biodiversidade", "Mudança Climática", "Degradação da Terra", "Águas Internacionais", "Produtos Químicos e Resíduos"),
  Valor = c(2.5, 3.1, 1.8, 1.2, 0.9)
)

grafico_gef_areas <- ggplot(gef_areas, aes(x = reorder(Area, Valor), y = Valor, fill = Area)) +
  geom_col(show.legend = FALSE) +
  coord_flip() +
  geom_text(aes(label = paste0(Valor, " bi USD")), hjust = -0.1, size = 3.5) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.1))) +
  labs(
    title = "Financiamento do GEF por Área Focal",
    x = NULL,
    y = "Valor (em bilhões USD)"
  ) +
  theme_minimal()

print(grafico_gef_areas)


# --- 3. Lacuna de Financiamento Climático ---

lacuna_financiamento <- data.frame(
  Fonte = c("Necessidade Global", "Financiamento Atual"),
  Valor = c(5, 0.8)
)

grafico_lacuna <- ggplot(lacuna_financiamento, aes(x = Fonte, y = Valor, fill = Fonte)) +
  geom_col(show.legend = FALSE) +
  geom_text(aes(label = paste0(Valor, " tri USD")), vjust = -0.5, size = 5) +
  scale_fill_manual(values = c("#F8766D", "#00BFC4")) +
  labs(
    title = "Lacuna de Financiamento Climático Global",
    x = NULL,
    y = "Trilhões de USD"
  ) +
  theme_minimal(base_size = 13)

print(grafico_lacuna)


# --- 4. Projetos Aprovados por País ---

gcf_paises <- data.frame(
  Pais = c("Brasil", "México", "Chile", "Peru", "Colômbia"),
  Projetos = c(15, 10, 8, 7, 6)
)

grafico_paises <- ggplot(gcf_paises, aes(x = reorder(Pais, Projetos), y = Projetos, fill = Pais)) +
  geom_col(show.legend = FALSE) +
  coord_flip() +
  geom_text(aes(label = Projetos), hjust = -0.2, size = 4.5) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.1))) +
  labs(
    title = "Projetos Aprovados pelo GCF por País",
    x = NULL,
    y = "Número de Projetos"
  ) +
  theme_minimal()

print(grafico_paises)


# --- 5. Composição do Financiamento Climático ---

financiamento_total <- data.frame(
  Fonte = c("GCF", "GEF", "Bancos Multilaterais", "Setor Privado", "Outros"),
  Valor = c(10, 8, 20, 15, 5)
)

grafico_composicao <- ggplot(financiamento_total, aes(x = "", y = Valor, fill = Fonte)) +
  geom_bar(stat = "identity", width = 1) +
  coord_polar("y") +
  geom_text(aes(label = paste0(Fonte, " - ", Valor, " bi USD")),
            position = position_stack(vjust = 0.5), color = "white", size = 4.5) +
  labs(
    title = "Composição do Financiamento Climático Global",
    x = NULL,
    y = NULL
  ) +
  theme_void()

print(grafico_composicao)

