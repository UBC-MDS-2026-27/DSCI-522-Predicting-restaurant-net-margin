
library(testthat)

source(testthat::test_path(
  "..", "..", "R", "split_orders_train_test.R"
))

# Normal case 1: Correct 80/20 split
test_that("80/20 split gives correct sizes", {
  data <- data.frame(id = 1:10)
  
  result <- split_orders_train_test(data)
  
  expect_equal(nrow(result$train), 8)
  expect_equal(nrow(result$test), 2)
  expect_setequal(
    c(result$train$id, result$test$id),
    data$id
  )
})

# Normal case 2: Same seed reproduces same split
test_that("same seed produces identical results", {
  data <- data.frame(id = 1:20)
  
  result1 <- split_orders_train_test(data, seed = 522)
  result2 <- split_orders_train_test(data, seed = 522)
  
  expect_identical(result1$train, result2$train)
  expect_identical(result1$test, result2$test)
})

# Edge case: Minimum dataset size
test_that("two-row dataset splits correctly", {
  data <- data.frame(id = 1:2)
  
  result <- split_orders_train_test(data)
  
  expect_equal(nrow(result$train), 1)
  expect_equal(nrow(result$test), 1)
})

# Error case: Dataset too small
test_that("single-row dataset raises an error", {
  data <- data.frame(id = 1)
  
  expect_error(
    split_orders_train_test(data),
    "at least 2 rows"
  )
})

# Additional error test: Invalid proportion
test_that("invalid train proportion raises an error", {
  data <- data.frame(id = 1:10)
  
  expect_error(
    split_orders_train_test(data, train_prop = 1.5),
    "between 0 and 1"
  )
})
