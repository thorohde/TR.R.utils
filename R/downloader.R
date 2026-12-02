#' Download a file if it does not exist
#'
#' Download a URL to a local file, or skip the download if the destination
#' already exists. A status message is printed in either case.
#'
#' @param .url URL to download.
#' @param .file Destination file path.
#' @param .method Download method passed to [utils::download.file()].
#' @param verbose If `TRUE`, show output from the download.
#' @return The result of [utils::download.file()] when downloading, or `NULL`
#'   when the destination already exists.
#' @export downloader

## ---- downloader function ----

downloader <- function(.url, .file, .method = "curl", verbose = T) {

  message(
    ifelse(file.exists(.file),
           paste0("File ", .file, " exists. Skipping."),
           paste0("File ", .file, " does not exist. Downloading...")))
  if (!file.exists(.file)) {
    utils::download.file(.url, .file, method = .method, quiet = !verbose)
  }
}
