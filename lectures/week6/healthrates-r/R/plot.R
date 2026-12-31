#' Bar plot of the rate in each region
#'
#' @param data a data frame with region, total, and population
#' @return a ggplot
#' @examples
#' d <- data.frame(region = c("A", "A", "B"),
#'                 total = c(1, 7, 7),
#'                 population = c(1e5, 3e5, 1e5))
#' plot_rates(d)
#' @export
plot_rates <- function(data) {
  regions <- as.character(unique(data$region))
  rates <- sapply(regions, function(r) region_rate(data, r))
  ggplot2::ggplot() +
    ggplot2::geom_col(ggplot2::aes(regions, rates)) +
    ggplot2::labs(x = "Region", y = "Rate per 100,000")
}
