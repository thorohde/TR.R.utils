#' Create an array from dimension names
#'
#' Create an array whose dimensions are the lengths of the supplied dimension
#' names, filled with the supplied values.
#'
#' @param dnames List of dimension names, optionally named to label dimensions.
#' @param values Values used to fill the array, recycled as needed. Defaults to `NA`.
#' @return An array with dimensions and dimnames derived from `dnames`.
#' @export empty_array

## ---- empty_array function ----

empty_array <- function(dnames, values = NA) {
  return(array(data = values,
               dim = sapply(dnames, length),
               dimnames = dnames))
}
