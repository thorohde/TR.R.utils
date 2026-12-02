% Generated from documentation in R/downloader.R
\name{downloader}
\alias{downloader}
\title{Download a file if it does not exist}
\usage{
downloader(.url, .file, .method = "curl", verbose = T)
}
\arguments{
\item{.url}{URL to download.}
\item{.file}{Destination file path.}
\item{.method}{Download method passed to \code{\link[utils:download.file]{utils::download.file()}}.}
\item{verbose}{If \code{TRUE}, show output from the download.}
}
\value{
The result of \code{\link[utils:download.file]{utils::download.file()}} when downloading, or \code{NULL} when the destination already exists.
}
\description{
Download a URL to a local file, or skip the download if the destination already exists. A status message is printed in either case.
}
