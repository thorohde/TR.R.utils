% Generated from documentation in R/cacheR.R
\name{cacheR}
\alias{cacheR}
\title{Cache an R object}
\usage{
cacheR(., fname, dir = file.path(getwd(), "cache"), import = T, verbose = F)
}
\arguments{
\item{.}{Expression to evaluate if the cache file does not exist.}
\item{fname}{File name without the \code{.rds} extension.}
\item{dir}{Directory in which to store the cache file. Created if needed.}
\item{import}{If \code{TRUE}, read an existing cache file. If \code{FALSE}, skip it.}
\item{verbose}{If \code{TRUE}, report whether the object is read, skipped, or cached.}
}
\value{
The cached or newly computed object, or \code{NULL} if an existing file is skipped.
}
\description{
Evaluate an expression and save its result as an RDS file. If the file already
exists, optionally return its contents instead of evaluating the expression.
}
