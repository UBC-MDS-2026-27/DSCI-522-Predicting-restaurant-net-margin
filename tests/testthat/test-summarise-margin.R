
# Load the function being tested
source(
  testthat::test_path("..", "..", "R", "summarise_margin.R")
)

testthat::test_that("summarise_margin calculates correct statistics", {

  orders <- data.frame(
    estimated_restaurant_net_margin_usd = c(10, 20, -5, 15)
  )

  result <- summarise_margin(orders)

  testthat::expect_equal(result$Orders, 4)
  testthat::expect_equal(result$Minimum_USD, -5)
  testthat::expect_equal(result$Median_USD, 12.5)
  testthat::expect_equal(result$Mean_USD, 10)
  testthat::expect_equal(result$SD_USD, stats::sd(c(10, 20, -5, 15)))
  testthat::expect_equal(result$Maximum_USD, 20)
  testthat::expect_equal(result$Negative_orders, 1)
  testthat::expect_equal(result$Negative_percent, 25)
})

testthat::test_that("summarise_margin handles all positive margins", {

  orders <- data.frame(
    estimated_restaurant_net_margin_usd = c(5, 10, 15, 20)
  )

  result <- summarise_margin(orders)

  testthat::expect_equal(result$Negative_orders, 0)
  testthat::expect_equal(result$Negative_percent, 0)
  testthat::expect_equal(result$Mean_USD, 12.5)
})

testthat::test_that("summarise_margin handles a single observation", {

  orders <- data.frame(
    estimated_restaurant_net_margin_usd = 25
  )

  result <- summarise_margin(orders)

  testthat::expect_equal(result$Orders, 1)
  testthat::expect_equal(result$Mean_USD, 25)
  testthat::expect_true(is.na(result$SD_USD))
})

testthat::test_that("summarise_margin rejects non-data-frame input", {

  testthat::expect_error(
    summarise_margin(c(10, 20, 30)),
    "Input must be a data frame"
  )
})

testthat::test_that("summarise_margin rejects missing columns", {

  orders <- data.frame(order_value_usd = c(10, 20, 30))

  testthat::expect_error(
    summarise_margin(orders),
    "Missing required column"
  )
})

testthat::test_that("summarise_margin rejects non-numeric margins", {

  orders <- data.frame(
    estimated_restaurant_net_margin_usd = c("10", "20", "30")
  )

  testthat::expect_error(
    summarise_margin(orders),
    "must be numeric"
  )
})

testthat::test_that("summarise_margin rejects missing values", {

  orders <- data.frame(
    estimated_restaurant_net_margin_usd = c(10, NA, 20)
  )

  testthat::expect_error(
    summarise_margin(orders),
    "missing or non-finite"
  )
})

testthat::test_that("summarise_margin rejects infinite values", {

  orders <- data.frame(
    estimated_restaurant_net_margin_usd = c(10, Inf, 20)
  )

  testthat::expect_error(
    summarise_margin(orders),
    "missing or non-finite"
  )
})
