% Generated from documentation in R/draw_lines.R
\name{draw_lines}
\alias{draw_lines}
\title{Create reference lines for a plot}
\usage{
draw_lines(col = "black", type = "dashed", diag = T)
}
\arguments{
\item{col}{Line colour.}
\item{type}{Line type passed to the ggplot2 geoms.}
\item{diag}{If \code{TRUE}, include the diagonal line.}
}
\value{
A list of ggplot2 line layers.
}
\description{
Create vertical and horizontal lines at zero, with an optional diagonal
line of slope one, for adding to a ggplot.
}
