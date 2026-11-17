# econolabplots

Pacote R com a identidade visual do **Econolab (UFABC)** para `ggplot2`.

```r
# remotes::install_github("varela101/econolab_plots")
library(ggplot2); library(econolabplots)

ggplot(mtcars, aes(wt, mpg, color = factor(cyl))) +
  geom_point(size = 3) +
  scale_color_econolab_d() +
  labs(title = "Consumo x peso", caption = "Fonte: mtcars. Elaboração: Econolab/UFABC") +
  theme_econolab()
```

> ⚠️ A paleta em `R/palettes.R` é **provisória** e deve ser substituída pelas cores oficiais do laboratório.

## Créditos e inspiração

A estrutura deste pacote (tema, paletas e escalas) foi inspirada no
[`insperplot`](https://github.com/inspercidades/insperplot), de Vinicius Oike
(Insper), distribuído sob licença MIT. Nenhuma cor ou marca do Insper é
utilizada aqui.
