x <- read.csv("data/patients.csv")
cat("Mean age:", round(mean(x$age), 1), "\n")
