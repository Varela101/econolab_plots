# econolabplots

Pacote R com a identidade visual do **Econolab (UFABC)** para `ggplot2`.

## Cheatsheet

[![cheatsheet](cheatsheet/econolabplots_cheatsheet.png)](cheatsheet/econolabplots_cheatsheet.pdf)

## Instalação

```r
install.packages("remotes")   # só na primeira vez
remotes::install_github("Varela101/econolab_plots")
```

## Uso

```r
library(ggplot2); library(econolabplots)

ggplot(mtcars, aes(wt, mpg, color = factor(cyl))) +
  geom_point(size = 3) +
  scale_color_econolab_d() +
  labs(title = "Consumo x peso", caption = "Fonte: mtcars. Elaboração: Econolab/UFABC") +
  theme_econolab()
```

## Paleta

Cores extraídas das publicações do [@econolab.ufabc](https://www.instagram.com/econolab.ufabc/):

| Nome | Hex | Uso |
|---|---|---|
| marinho | `#09125A` | fundo dos posts / logo |
| azul_escuro | `#084179` | cabeçalhos, série principal |
| azul | `#0C5A9D` | |
| azul_claro | `#69ADD4` | "LAB" do logo |
| bege | `#EADCC1` | "ECONO" do logo |
| areia | `#C9B48A` | |
| verde_salvia | `#8FAF9B` | subtítulos |
| verde | `#197A49` | valores positivos |
| rosa | `#FBA5A4` | |
| laranja | `#C4622D` | 7ª cor da paleta `main` |
| laranja_claro | `#E8894F` | paleta `dark` |
| lilas | `#B39DDB` | paleta `dark` |
| verde_claro | `#5FBF8A` | positivos no tema escuro |
| vermelho | `#C0392B` | valores negativos |

Paletas em `econolab_palettes`: `main`, `dark` (para fundo marinho), `azul`, `verde`, `vermelho_verde`, `bege_azul`.

Para o visual dos posts do Instagram use `theme_econolab(dark = TRUE)` com `scale_*_econolab_d("dark")`.
A tipografia dos posts é condensada; para replicá-la instale a fonte
[Barlow Condensed](https://fonts.google.com/specimen/Barlow+Condensed) e use
`theme_econolab(base_family = "Barlow Condensed")`.

## Créditos e inspiração

A estrutura deste pacote (tema, paletas e escalas) foi inspirada no
[`insperplot`](https://github.com/inspercidades/insperplot), de Vinicius Oike
(Insper), distribuído sob licença MIT. Nenhuma cor ou marca do Insper é
utilizada aqui.
