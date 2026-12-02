% Generated from documentation in R/inspect_matrix.R
\name{inspect_matrix}
\alias{inspect_matrix}
\title{Inspect the top-left portion of a matrix}
\usage{
inspect_matrix(matrix, n = 5)
}
\arguments{
\item{matrix}{A matrix to inspect.}
\item{n}{Number of rows and columns to select.}
}
\value{
The selected matrix subset, simplified according to standard R subsetting rules.
}
\description{
Select the first \code{n} rows and columns of a matrix.
}
