library(ggplot2)
for (f in list.files("R", full.names = TRUE)) source(f)
dir.create("exemplos/img", showWarnings = FALSE)

# 1. Series temporais: economics
eco <- economics
eco$ano <- as.numeric(format(eco$date, "%Y"))
eco <- eco[eco$ano >= 2000, ]
eco_long <- rbind(
  data.frame(date = eco$date, valor = eco$unemploy / eco$pop * 100, serie = "Desemprego / população"),
  data.frame(date = eco$date, valor = eco$psavert, serie = "Taxa de poupança")
)
p1 <- ggplot(eco_long, aes(date, valor, color = serie)) +
  geom_line(linewidth = 1) +
  scale_color_econolab_d() +
  labs(title = "TAXAS ECONÔMICAS — EUA, 2000–2015", subtitle = "Percentual",
       x = NULL, y = "%", caption = "Fonte: ggplot2::economics. Elaboração: Econolab/UFABC") +
  theme_econolab()
ggsave("exemplos/img/1_linhas.png", p1, width = 8, height = 5, dpi = 150)

# 2. Barras divergentes no estilo dos posts (fundo marinho)
mt <- data.frame(carro = rownames(mtcars), z = (mtcars$mpg - mean(mtcars$mpg)) / sd(mtcars$mpg))
mt <- mt[order(mt$z), ][c(1:6, 27:32), ]
mt$carro <- factor(mt$carro, levels = mt$carro)
mt$sinal <- ifelse(mt$z > 0, "Acima da média", "Abaixo da média")
p2 <- ggplot(mt, aes(z, carro, fill = sinal)) +
  geom_col(width = 0.75) +
  scale_fill_manual(values = unname(econolab_colors[c("laranja_claro", "azul_claro")])) +
  labs(title = "CONSUMO RELATIVO DE COMBUSTÍVEL", subtitle = "Desvio padrão em relação à média",
       x = NULL, y = NULL, caption = "Fonte: mtcars. Elaboração: Econolab/UFABC") +
  theme_econolab(dark = TRUE)
ggsave("exemplos/img/2_barras_dark.png", p2, width = 8, height = 5, dpi = 150)

# 3. Barras empilhadas: diamonds
p3 <- ggplot(diamonds, aes(cut, fill = color)) +
  geom_bar(position = "fill") +
  scale_fill_econolab_d() +
  scale_y_continuous(labels = scales::percent) +
  labs(title = "COMPOSIÇÃO POR COR E CORTE", subtitle = "Participação no total",
       x = NULL, y = NULL, caption = "Fonte: ggplot2::diamonds. Elaboração: Econolab/UFABC") +
  theme_econolab()
ggsave("exemplos/img/3_empilhado.png", p3, width = 8, height = 5, dpi = 150)

# 4. Mapa de calor contínuo: faithfuld
p4 <- ggplot(faithfuld, aes(waiting, eruptions, fill = density)) +
  geom_raster() +
  scale_fill_econolab_c("azul") +
  labs(title = "DENSIDADE DAS ERUPÇÕES — OLD FAITHFUL", x = "Espera (min)", y = "Duração (min)",
       fill = "Densidade", caption = "Fonte: ggplot2::faithfuld. Elaboração: Econolab/UFABC") +
  theme_econolab() + theme(legend.title = element_text())
ggsave("exemplos/img/4_calor.png", p4, width = 8, height = 5, dpi = 150)

# 5. Dispersão no tema escuro: iris
p5 <- ggplot(iris, aes(Sepal.Length, Petal.Length, color = Species)) +
  geom_point(size = 2.5, alpha = 0.9) +
  scale_color_econolab_d("dark") +
  labs(title = "SÉPALA X PÉTALA", subtitle = "Comprimento (cm) por espécie",
       x = "Sépala", y = "Pétala", caption = "Fonte: iris. Elaboração: Econolab/UFABC") +
  theme_econolab(dark = TRUE)
ggsave("exemplos/img/5_dispersao_dark.png", p5, width = 8, height = 5, dpi = 150)
