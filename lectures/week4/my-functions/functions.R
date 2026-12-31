# Functions for the murders data. Load them with source("functions.R")

#' Rate per 100,000 people
#'
#' @param count number of events
#' @param population number of people, above 0
#' @param per the rate is per this many people
#' @return the rate, one value for each count
rate_per <- function(count, population, per = 100000) {
  if (any(population <= 0)) {
    stop("population must be above 0")
  }
  count / population * per
}

#' Overall murder rate in one region
#'
#' @param data a data frame with region, total, and population
#' @param name the region, for example "South"
#' @return one number: murders per 100,000 people
region_rate <- function(data, name) {
  d <- data[data$region == name, ]
  if (nrow(d) == 0) {
    stop("No region named ", name)
  }
  rate_per(sum(d$total), sum(d$population))
}
