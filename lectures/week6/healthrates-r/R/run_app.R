#' Open the healthrates app
#'
#' Needs the shiny and cdslabs packages.
#'
#' @return nothing; the app opens in your browser
#' @examples
#' if (interactive()) run_app()
#' @export
run_app <- function() {
  if (!requireNamespace("shiny", quietly = TRUE)) {
    stop("Install shiny first: install.packages(\"shiny\")")
  }
  shiny::runApp(system.file("app", package = "healthrates"))
}
