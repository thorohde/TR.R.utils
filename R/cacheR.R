#' Cache an R object
#'
#' Evaluate an expression and save its result as an RDS file. If the file
#' already exists, optionally return its contents instead of evaluating the
#' expression.
#'
#' @param . Expression to evaluate if the cache file does not exist.
#' @param fname File name without the `.rds` extension.
#' @param dir Directory in which to store the cache file. Created if needed.
#' @param import If `TRUE`, read an existing cache file. If `FALSE`, skip it.
#' @param verbose If `TRUE`, report whether the object is read, skipped, or cached.
#' @return The cached or newly computed object, or `NULL` if an existing file
#'   is skipped.
#' @export cacheR

## ---- cacheR function ----

cacheR <- function(.,
            fname,
            dir = file.path(getwd(), "cache"),
            import = T,
            verbose = F) {

  dir.create(dir, recursive = T, showWarnings = F)

  f <- file.path(dir, paste0(fname, ".rds"))

  messages <- list(a = paste0("Importing '", fname, "'."),
                   b = paste0("'", fname, "' exists. Skipping."),
                   c = paste0("Computing and caching '", fname, "'..."))

  if (file.exists(f)) {
    if (import) {
      if (verbose) {message(messages$a)}
      return(readRDS(f))}
    if (!import) {
      if (verbose) {message(messages$b)}
      return(NULL)
    }
  }

  if (!file.exists(f)) {
    if (verbose) {message(messages$c)}
    x <- eval(substitute(.), envir = parent.frame())
    saveRDS(x, file = file.path(dir, paste0(fname, ".rds")))
    return(x)
  }
}

