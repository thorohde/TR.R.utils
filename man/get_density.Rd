% Generated from documentation in R/get_density.R
\name{get_density}
\alias{get_density}
\title{Get estimated densities for points}
\usage{
get_density(x, y, ...)
}
\arguments{
\item{x, y}{Numeric vectors of point coordinates.}
\item{...}{Additional arguments passed to \code{\link[MASS:kde2d]{MASS::kde2d()}}.}
}
\value{
A numeric vector of density grid values corresponding to the points.
}
\description{
Estimate a two-dimensional kernel density and look up the density grid
value for each input point.
}
