#' Calculate the proportion of missing values
#'
#' Count missing values and divide by the length of the object.
#'
#' @param object An R object.
#' @return The proportion of missing values, rounded to five decimal places.
#' @export na_perc

## ---- na_perc function ----

na_perc <- function(object) {round(sum(is.na(object)) / length(object), 5)}
