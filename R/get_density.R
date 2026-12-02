#' Get estimated densities for points
#'
#' Estimate a two-dimensional kernel density and look up the density grid
#' value for each input point.
#'
#' @param x,y Numeric vectors of point coordinates.
#' @param ... Additional arguments passed to [MASS::kde2d()].
#' @return A numeric vector of density grid values corresponding to the points.
#' @export get_density

get_density <- \(x, y, ...) {
  dens <- MASS::kde2d(x, y, ...)
  ix <- findInterval(x, dens$x)
  iy <- findInterval(y, dens$y)
  ii <- cbind(ix, iy)
  return(dens$z[ii])
}
