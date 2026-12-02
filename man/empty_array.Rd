% Generated from documentation in R/empty_array.R
\name{empty_array}
\alias{empty_array}
\title{Create an array from dimension names}
\usage{
empty_array(dnames, values = NA)
}
\arguments{
\item{dnames}{List of dimension names, optionally named to label dimensions.}
\item{values}{Values used to fill the array, recycled as needed. Defaults to \code{NA}.}
}
\value{
An array with dimensions and dimnames derived from \code{dnames}.
}
\description{
Create an array whose dimensions are the lengths of the supplied dimension
names, filled with the supplied values.
}
