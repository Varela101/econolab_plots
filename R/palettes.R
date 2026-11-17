# PALETA PROVISORIA: substitua os hex pelas cores reais do Econolab
# (extraidas das postagens do Instagram @econolab.ufabc).

#' Cores individuais do Econolab
#' @export
econolab_colors <- c(
  azul     = "#1B3A6B",
  verde    = "#2E9E6A",
  amarelo  = "#F2B705",
  laranja  = "#E3662B",
  ciano    = "#2BA9C4",
  cinza    = "#6B7280",
  cinza_claro = "#E5E7EB",
  preto    = "#1A1A1A",
  branco   = "#FFFFFF"
)

#' Paletas do Econolab
#' @export
econolab_palettes <- list(
  main     = unname(econolab_colors[c("azul", "verde", "amarelo", "laranja", "ciano", "cinza")]),
  azul     = c("#DCE6F2", "#9DB4D6", "#5C7FB3", "#1B3A6B", "#0E1F3A"),
  verde    = c("#DDF3E8", "#9ED8BB", "#5DBE8F", "#2E9E6A", "#17603F"),
  azul_amarelo = c("#1B3A6B", "#5C7FB3", "#F2F2F2", "#F7D36B", "#F2B705")
)
