#' Create reference lines for a plot
#'
#' Create vertical and horizontal lines at zero, with an optional diagonal
#' line of slope one, for adding to a ggplot.
#'
#' @param col Line colour.
#' @param type Line type passed to the ggplot2 geoms.
#' @param diag If `TRUE`, include the diagonal line.
#' @return A list of ggplot2 line layers.
#' @export draw_lines

draw_lines <- \(col = "black", type = "dashed", diag = T) {
  x <- list(
    ggplot2::geom_vline(xintercept = 0, linetype = type, color = col),
    ggplot2::geom_hline(yintercept = 0, linetype = type, color = col)
  )
  if (diag) {x[[3]] <- ggplot2::geom_abline(slope = 1, linetype = type, color = col)}
  x}
