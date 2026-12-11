#' Calculate regression performance for observed and predicted margins
#'
#' @param actual A nonempty numeric vector of finite observed margins in USD.
#' @param predictions A numeric vector of finite predictions in USD, with the
#'   same length and observation order as actual.
#' @return A one-row data.frame with RMSE_USD, MAE_USD, and R_squared.
#'   R_squared is NA_real_ when actual is constant (including a single value),
#'   because there is no observed variation against which to measure fit.
#' @details Missing, infinite, nonnumeric, empty, or dimensioned inputs and
#'   unequal lengths cause an error. Values are not silently dropped or recycled.
#' @examples
#' score_model(c(1, 2, 3), c(2, 2, 2))
score_model <- function(actual, predictions) {
  for (name in c("actual", "predictions")) {
    values <- get(name)
    if (!is.numeric(values) || !is.null(dim(values)) ||
        length(values) == 0 || any(!is.finite(values))) {
      stop(name, " must be a nonempty numeric vector of finite values.",
           call. = FALSE)
    }
  }
  if (length(actual) != length(predictions)) {
    stop("actual and predictions must have the same length.", call. = FALSE)
  }

  errors <- actual - predictions
  total_variation <- sum((actual - mean(actual))^2)
  data.frame(
    RMSE_USD = sqrt(mean(errors^2)),
    MAE_USD = mean(abs(errors)),
    R_squared = if (total_variation == 0) NA_real_ else
      1 - sum(errors^2) / total_variation
  )
}
