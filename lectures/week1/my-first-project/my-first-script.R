# My first script in R
tip <- 0.15 * 19.71
tip

# Tooth growth in guinea pigs, by vitamin C dose
growth <- read.csv("toothgrowth.csv")
head(growth)
mean(growth$len)

boxplot(len ~ dose, data = growth, col = "#CC0033",
        xlab = "Dose (mg/day)", ylab = "Tooth length")
