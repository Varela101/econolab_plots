#' Escalas discretas do Econolab
#' @param palette Nome da paleta em `econolab_palettes`.
#' @param ... Repassado ao ggplot2.
#' @export
scale_color_econolab_d <- function(palette = "main", ...) {
  ggplot2::scale_color_manual(values = econolab_palettes[[palette]], ...)
}

#' @rdname scale_color_econolab_d
#' @export
scale_fill_econolab_d <- function(palette = "main", ...) {
  ggplot2::scale_fill_manual(values = econolab_palettes[[palette]], ...)
}

#' Escalas continuas do Econolab
#' @param palette Nome da paleta em `econolab_palettes`.
#' @param ... Repassado ao ggplot2.
#' @export
scale_color_econolab_c <- function(palette = "azul", ...) {
  ggplot2::scale_color_gradientn(colours = econolab_palettes[[palette]], ...)
}

#' @rdname scale_color_econolab_c
#' @export
scale_fill_econolab_c <- function(palette = "azul", ...) {
  ggplot2::scale_fill_gradientn(colours = econolab_palettes[[palette]], ...)
}
