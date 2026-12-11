
#' Split a Dataset into Training and Testing Sets
#'
#' Randomly divides a data frame into training and testing sets
#' using a specified proportion and random seed.
#'
#' @param data A data frame containing at least two rows.
#' @param train_prop Numeric proportion assigned to training,
#'   between 0 and 1. Default is 0.8.
#' @param seed Non-negative integer random seed. Default is 522.
#'
#' @return A list with two data frames:
#'   \code{train} and \code{test}.
#'
#' @examples
#' orders <- data.frame(id = 1:10)
#' split_orders_train_test(orders, 0.8, 522)

split_orders_train_test <- function(data, train_prop = 0.8,
                                    seed = 522L) {
  
  if (!is.data.frame(data) || nrow(data) < 2) {
    stop("data must be a data frame with at least 2 rows.")
  }
  
  if (!is.numeric(train_prop) ||
      length(train_prop) != 1 ||
      is.na(train_prop) ||
      train_prop <= 0 || train_prop >= 1) {
    stop("train_prop must be between 0 and 1.")
  }
  
  if (!is.numeric(seed) || length(seed) != 1 ||
      is.na(seed) || !is.finite(seed) ||
      seed < 0 || seed != floor(seed) ||
      seed > .Machine$integer.max) {
    stop("seed must be a non-negative integer.")
  }
  
  n_train <- floor(nrow(data) * train_prop)
  
  if (n_train < 1 || n_train >= nrow(data)) {
    stop("Both training and testing sets must be nonempty.")
  }
  
  set.seed(as.integer(seed))
  
  train_rows <- sample(
    seq_len(nrow(data)),
    size = n_train
  )
  
  list(
    train = data[train_rows, , drop = FALSE],
    test = data[-train_rows, , drop = FALSE]
  )
}
