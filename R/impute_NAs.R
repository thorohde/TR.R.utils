#' Impute missing matrix values
#'
#' Replace missing values with the mean or median of their row, column, or
#' combined row and column. In combined mode, values are filled sequentially,
#' so earlier replacements can affect later ones.
#'
#' @param x A numeric matrix containing missing values.
#' @param axis One of `"rows"`, `"cols"`, or `"both"`.
#' @param fun Summary function to use: `"mean"` or `"median"`.
#' @return The matrix with missing values replaced where a summary is available.
#' @export

impute_NAs <- function(x, axis = "both", fun = "mean") {
  stopifnot(fun %in% c("mean", "median"))
  fun <- switch(fun, "mean" = mean, "median" = median)

  if (axis == "rows") {
    for (i in 1:nrow(x)) {
      if (any(is.na(x[i,]))) {
        x[i,][is.na(x[i,])] <- fun(x[i,], na.rm = T)
      }
    }
  }

  if (axis == "cols") {
    for (j in 1:ncol(x)) {
      if (any(is.na(x[,j]))) {
        x[,j][is.na(x[,j])] <- fun(x[,j], na.rm = T)
      }
    }
  }

  if (axis == "both") {
    for (i in 1:nrow(x)) {
      for (j in 1:ncol(x)) {
        if (is.na(x[i,j])) {
          x[i,j] <- fun(c(x[i,], x[,j]), na.rm = T)}
      }
    }
  }

  return(x)}


