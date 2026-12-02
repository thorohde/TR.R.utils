#' Print a Markdown file
#'
#' Read a file and print its lines to standard output.
#'
#' @param file Path to the file to print.
#' @return Invisibly returns `NULL`.
#' @export print_md

print_md <- function(file) {cat(readr::read_lines(file), sep = "\n")}
