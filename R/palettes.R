# Cores extraidas das postagens do Instagram @econolab.ufabc (2026).

#' Cores individuais do Econolab
#' @export
econolab_colors <- c(
  marinho      = "#09125A", # fundo dos posts e do logo
  azul_escuro  = "#084179", # cabecalhos, serie principal
  azul         = "#0C5A9D",
  azul_claro   = "#69ADD4", # "LAB" do logo
  bege         = "#EADCC1", # "ECONO" do logo
  areia        = "#C9B48A",
  verde_salvia = "#8FAF9B",
  verde        = "#197A49",
  cinza_azul   = "#8C9AAB",
  rosa         = "#FBA5A4",
  # versoes escurecidas para fundo branco (contraste >= 3:1, WCAG)
  azul_medio    = "#3F86BF",
  areia_escura  = "#8C6D3F",
  cinza_escuro  = "#6B7A8F",
  rosa_escura   = "#B5525C",
  salvia_escura = "#5E7F6B",
  vermelho     = "#C0392B", # valores negativos
  cinza_claro  = "#D9D9D9",
  preto        = "#1A1A1A",
  branco       = "#FFFFFF"
)

#' Paletas do Econolab
#' @export
econolab_palettes <- list(
  # categorias para fundo branco: todas com contraste >= 3:1 (WCAG)
  main  = unname(econolab_colors[c("azul_escuro", "azul_medio", "areia_escura", "cinza_escuro", "rosa_escura", "verde", "salvia_escura")]),
  # versao para fundo marinho (posts)
  dark  = unname(econolab_colors[c("azul_claro", "bege", "verde_salvia", "azul", "rosa", "verde")]),
  # sequenciais
  azul  = c("#E3EFF8", "#A9CFE7", "#69ADD4", "#0C5A9D", "#084179", "#09125A"),
  verde = c("#E4EEE8", "#B9D0C1", "#8FAF9B", "#4F9370", "#197A49"),
  # divergentes (negativo -> positivo)
  vermelho_verde = c("#C0392B", "#FBA5A4", "#F2F2F2", "#8FAF9B", "#197A49"),
  bege_azul      = c("#C9B48A", "#EADCC1", "#F2F2F2", "#69ADD4", "#084179")
)
