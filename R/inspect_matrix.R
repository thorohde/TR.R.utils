#' Inspect the top-left portion of a matrix
#'
#' Select the first `n` rows and columns of a matrix.
#'
#' @param matrix A matrix to inspect.
#' @param n Number of rows and columns to select.
#' @return The selected matrix subset, simplified according to standard R subsetting rules.
#' @export inspect_matrix

inspect_matrix <- function(matrix, n = 5) {matrix[1:n,1:n]}
