source(file.path("..", "..", "R", "score_model.R"))

testthat::test_that("perfect predictions have zero error and unit R-squared", {
  result <- score_model(c(-2, 0, 4), c(-2, 0, 4))
  testthat::expect_equal(
    result, data.frame(RMSE_USD = 0, MAE_USD = 0, R_squared = 1)
  )
})

testthat::test_that("imperfect predictions match hand-calculated metrics", {
  result <- score_model(c(1, 2, 3), c(2, 2, 2))
  testthat::expect_equal(result$RMSE_USD, sqrt(2 / 3))
  testthat::expect_equal(result$MAE_USD, 2 / 3)
  testthat::expect_equal(result$R_squared, 0)
})

testthat::test_that("constant observations have undefined R-squared", {
  result <- score_model(c(5, 5), c(4, 6))
  testthat::expect_equal(result$RMSE_USD, 1)
  testthat::expect_equal(result$MAE_USD, 1)
  testthat::expect_identical(result$R_squared, NA_real_)
  testthat::expect_identical(score_model(5, 5)$R_squared, NA_real_)
})

testthat::test_that("unequal lengths are rejected instead of recycled", {
  testthat::expect_error(score_model(c(1, 2), 1), "same length")
})

testthat::test_that("invalid vectors are rejected in either argument", {
  invalid <- list(numeric(0), c(1, NA), c(1, NaN), c(1, Inf),
                  c("1", "2"), c(TRUE, FALSE), matrix(1:2, ncol = 1))
  for (value in invalid) {
    testthat::expect_error(score_model(value, c(1, 2)), "actual")
    testthat::expect_error(score_model(c(1, 2), value), "predictions")
  }
})
