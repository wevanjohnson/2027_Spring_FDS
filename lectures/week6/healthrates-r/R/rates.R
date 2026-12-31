#' Rate per 100,000 people
#'
#' @param count number of events, such as cases or deaths
#' @param population number of people, above 0
#' @param per the rate is per this many people
#' @return the rate, one value for each count
#' @examples
#' rate_per(5, 250000)
#' @export
rate_per <- function(count, population, per = 100000) {
  if (any(population <= 0)) {
    stop("population must be above 0")
  }
  count / population * per
}

#' Overall rate in one region
#'
#' @param data a data frame with region, total, and population
#' @param name the region, for example "South"
#' @return one number: events per 100,000 people
#' @examples
#' d <- data.frame(region = c("A", "A", "B"),
#'                 total = c(1, 7, 7),
#'                 population = c(1e5, 3e5, 1e5))
#' region_rate(d, "A")
#' @export
region_rate <- function(data, name) {
  d <- keep_region(data, name)
  rate_per(sum(d$total), sum(d$population))
}

# A helper: no @export, so users do not see it
keep_region <- function(data, name) {
  d <- data[data$region == name, ]
  if (nrow(d) == 0) {
    stop("No region named ", name)
  }
  d
}
