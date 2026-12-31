x <- read.csv("patients.csv")
cat("Mean age:", round(mean(x$age), 1), "\n")
