#' Get the current time
#'
#' Format the current system time using the locale-specific time format.
#'
#' @return A character string containing the current time.
#' @export timepoint

## ---- timepoint function ----

timepoint <- function() {return(format(Sys.time(), "%X"))}
