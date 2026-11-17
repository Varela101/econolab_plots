#' Tema ggplot2 do Econolab
#' @param base_size Tamanho base da fonte.
#' @param base_family Fonte do texto (posts usam "Barlow Condensed").
#' @param dark Se TRUE, usa o fundo marinho dos posts do Instagram.
#' @export
theme_econolab <- function(base_size = 12, base_family = "sans", dark = FALSE) {
  fundo  <- if (dark) econolab_colors[["marinho"]] else econolab_colors[["branco"]]
  titulo <- if (dark) econolab_colors[["branco"]] else econolab_colors[["azul_escuro"]]
  texto  <- if (dark) econolab_colors[["branco"]] else econolab_colors[["preto"]]
  apoio  <- if (dark) econolab_colors[["verde_salvia"]] else econolab_colors[["cinza_azul"]]
  grade  <- if (dark) "#2A3275" else "#E6E9EE"

  ggplot2::theme_minimal(base_size = base_size, base_family = base_family) +
    ggplot2::theme(
      plot.background  = ggplot2::element_rect(fill = fundo, color = NA),
      panel.grid.minor = ggplot2::element_blank(),
      panel.grid.major = ggplot2::element_line(color = grade, linewidth = 0.35),
      plot.title       = ggplot2::element_text(face = "bold", size = ggplot2::rel(1.5), color = titulo),
      plot.subtitle    = ggplot2::element_text(face = "bold", size = ggplot2::rel(1), color = apoio),
      plot.caption     = ggplot2::element_text(face = "italic", size = ggplot2::rel(0.7), color = apoio, hjust = 0),
      plot.title.position   = "plot",
      plot.caption.position = "plot",
      text             = ggplot2::element_text(color = texto),
      axis.text        = ggplot2::element_text(color = texto),
      axis.title       = ggplot2::element_text(color = apoio),
      legend.position  = "top",
      legend.title     = ggplot2::element_blank(),
      strip.text       = ggplot2::element_text(face = "bold", color = titulo),
      plot.margin      = ggplot2::margin(15, 20, 10, 20)
    )
}
