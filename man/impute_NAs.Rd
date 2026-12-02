% Generated from documentation in R/impute_NAs.R
\name{impute_NAs}
\alias{impute_NAs}
\title{Impute missing matrix values}
\usage{
impute_NAs(x, axis = "both", fun = "mean")
}
\arguments{
\item{x}{A numeric matrix containing missing values.}
\item{axis}{One of \code{"rows"}, \code{"cols"}, or \code{"both"}.}
\item{fun}{Summary function to use: \code{"mean"} or \code{"median"}.}
}
\value{
The matrix with missing values replaced where a summary is available.
}
\description{
Replace missing values with the mean or median of their row, column, or
combined row and column. In combined mode, values are filled sequentially,
so earlier replacements can affect later ones.
}
