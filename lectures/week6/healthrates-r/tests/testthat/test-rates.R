test_that("rate_per gives known answers", {
  expect_equal(rate_per(5, 100000), 5)
  expect_equal(rate_per(1, 200, per = 100), 0.5)
  expect_equal(rate_per(0, 1000), 0)
})

test_that("rate_per stops when population is 0", {
  expect_error(rate_per(5, 0), "above 0")
})

test_that("region_rate adds up the region first", {
  d <- data.frame(region = c("A", "A", "B"),
                  total = c(1, 7, 7),
                  population = c(1e5, 3e5, 1e5))
  expect_equal(region_rate(d, "A"), 2)
  expect_error(region_rate(d, "C"), "No region")
})
