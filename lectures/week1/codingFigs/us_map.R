# Draws codingFigs/us_map.png for coding_basics.qmd. Needs the packages maps, ggplot2, cdslabs.
library(ggplot2); library(cdslabs)
st <- map_data("state")
m <- transform(murders, region = tolower(state), rate = total / population * 1e5)
p <- ggplot(m, aes(map_id = region)) + geom_map(aes(fill = pmin(rate, 9)), color = "black", map = st) +
  expand_limits(x = st$long, y = st$lat) +
  scale_fill_gradient(low = "white", high = "#CC0033", name = "Murders per\n100,000", labels = function(x) ifelse(x == 9, "9+", x), breaks = c(0, 3, 6, 9), limits = c(0, 9)) +
  coord_quickmap() + theme_void(base_size = 13)
ggsave("codingFigs/us_map.png", p, width = 7.5, height = 4, dpi = 300, bg = "white")
