
#' Summarise restaurant net margins
#'
#' Calculates descriptive statistics for estimated restaurant net margins,
#' including minimum, median, mean, standard deviation, maximum, and the
#' number and percentage of orders with negative margins.
#'
#' @param data A data frame containing the estimated restaurant net margin
#'   column.
#'
#' @return A one-row tibble containing eight summary statistics.
#'
#' @examples
#' orders <- data.frame(
#'   estimated_restaurant_net_margin_usd = c(10, 20, -5, 15)
#' )
#' summarise_margin(orders)
#'
#' @export
summarise_margin <- function(data) {

  margin_col <- "estimated_restaurant_net_margin_usd"

  # Validate input
  if (!is.data.frame(data)) {
    stop("Input must be a data frame.", call. = FALSE)
  }

  if (!margin_col %in% names(data)) {
    stop(
      "Missing required column: ", margin_col,
      call. = FALSE
    )
  }

  margin <- data[[margin_col]]

  if (!is.numeric(margin)) {
    stop("Net margin column must be numeric.", call. = FALSE)
  }

  if (length(margin) == 0) {
    stop("Net margin column cannot be empty.", call. = FALSE)
  }

  if (anyNA(margin) || any(!is.finite(margin))) {
    stop(
      "Net margin column must not contain missing or non-finite values.",
      call. = FALSE
    )
  }

  # Calculate summary statistics
  tibble::tibble(
    Orders = length(margin),
    Minimum_USD = min(margin),
    Median_USD = median(margin),
    Mean_USD = mean(margin),
    SD_USD = stats::sd(margin),
    Maximum_USD = max(margin),
    Negative_orders = sum(margin < 0),
    Negative_percent = 100 * mean(margin < 0)
  )
}
