#' Tema ggplot2 do Econolab
#' @param base_size Tamanho base da fonte.
#' @param base_family Familia da fonte.
#' @export
theme_econolab <- function(base_size = 12, base_family = "sans") {
  ggplot2::theme_minimal(base_size = base_size, base_family = base_family) +
    ggplot2::theme(
      plot.background  = ggplot2::element_rect(fill = econolab_colors[["branco"]], color = NA),
      panel.grid.minor = ggplot2::element_blank(),
      panel.grid.major = ggplot2::element_line(color = econolab_colors[["cinza_claro"]], linewidth = 0.35),
      plot.title       = ggplot2::element_text(face = "bold", size = ggplot2::rel(1.4), color = econolab_colors[["azul"]]),
      plot.subtitle    = ggplot2::element_text(size = ggplot2::rel(0.9), color = econolab_colors[["cinza"]]),
      plot.caption     = ggplot2::element_text(size = ggplot2::rel(0.6), color = econolab_colors[["cinza"]], hjust = 0),
      plot.title.position   = "plot",
      plot.caption.position = "plot",
      axis.text        = ggplot2::element_text(color = econolab_colors[["preto"]]),
      legend.position  = "top",
      legend.title     = ggplot2::element_text(face = "bold"),
      strip.text       = ggplot2::element_text(face = "bold"),
      plot.margin      = ggplot2::margin(10, 15, 10, 15)
    )
}
