# The work: no Shiny here, so each function can be tested on its own.
# Shiny runs the files in the R/ folder for you when the app starts.

pick_data <- function(data, countries, years) {
  data[data$country %in% countries &
         data$year >= years[1] & data$year <= years[2], ]
}

plot_trend <- function(data, measure) {
  data <- data[!is.na(data[[measure]]), ]
  ggplot(data, aes(year, .data[[measure]], color = country)) +
    geom_line(linewidth = 1) +
    labs(x = "Year", y = NULL, color = NULL) +
    theme_minimal(base_size = 15)
}

latest_table <- function(data, measure) {
  data <- data[!is.na(data[[measure]]), ]
  data <- data[order(data$country, -data$year), ]
  data <- data[!duplicated(data$country), c("country", "year", measure)]
  names(data) <- c("Country", "Latest year", "Value")
  data
}
