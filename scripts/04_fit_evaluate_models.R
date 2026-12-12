# 04_fit_evaluate_models.R
# Fit and evaluate the mean baseline, multiple linear regression, and ridge
# regression used in the Milestone 2 Quarto report. Five-fold CV on training
# data chooses the ridge penalty. Test data is used only for final evaluation.
#
# Example (from repository root):
# Rscript scripts/04_fit_evaluate_models.R \
#   --train=data/processed/orders_train.csv \
#   --test=data/processed/orders_test.csv --output_dir=results --seed=522

"Usage:
  04_fit_evaluate_models.R --train=<file> --test=<file> --output_dir=<dir> [--seed=<n>]

Options:
  --train=<file>     Path to training CSV.
  --test=<file>      Path to held-out test CSV.
  --output_dir=<dir> Directory where tables/, figures/, models/ will be created.
  --seed=<n>         Seed for five-fold partition [default: 522].
" -> doc

args <- docopt::docopt(doc)
source("R/score_model.R")
suppressPackageStartupMessages({
  library(tidyverse)
  library(glmnet)
})

seed <- suppressWarnings(as.integer(args$seed))
if (is.na(seed)) stop("--seed must be an integer.")
for (path in c(args$train, args$test)) {
  if (!file.exists(path)) stop("Required CSV not found: ", path)
}
orders_train <- readr::read_csv(args$train, show_col_types = FALSE)
orders_test <- readr::read_csv(args$test, show_col_types = FALSE)
response <- "estimated_restaurant_net_margin_usd"
if (!response %in% names(orders_train) || !identical(names(orders_train), names(orders_test))) {
  stop("Train and test files must contain the same columns, including the response.")
}
if (nrow(orders_train) < 5 || nrow(orders_test) < 1 ||
    anyNA(orders_train) || anyNA(orders_test)) {
  stop("Expected at least five complete training rows and one complete test row.")
}
if (!is.numeric(orders_train[[response]]) || !is.numeric(orders_test[[response]])) {
  stop("Response must be numeric.")
}

table_dir <- file.path(args$output_dir, "tables")
figure_dir <- file.path(args$output_dir, "figures")
model_dir <- file.path(args$output_dir, "models")
for (directory in c(table_dir, figure_dir, model_dir)) {
  dir.create(directory, recursive = TRUE, showWarnings = FALSE)
}

# Same five folds and ridge lambda grid as the existing report.
set.seed(seed)
folds <- sample(rep(1:5, length.out = nrow(orders_train)))
lambdas <- 10^seq(2, -5, by = -1)
dummy_rmse <- numeric(5)
linear_rmse <- numeric(5)
ridge_rmse <- matrix(NA_real_, nrow = 5, ncol = length(lambdas))
formula <- stats::as.formula(paste(response, "~ ."))

for (i in 1:5) {
  fold_train <- orders_train[folds != i, , drop = FALSE]
  fold_validation <- orders_train[folds == i, , drop = FALSE]
  validation_margin <- fold_validation[[response]]

  # Mean baseline.
  dummy_prediction <- mean(fold_train[[response]])
  dummy_rmse[i] <- sqrt(mean((validation_margin - dummy_prediction)^2))

  # Multiple linear regression (same encoded categorical features).
  linear_model <- stats::lm(formula, data = fold_train)
  linear_predictions <- stats::predict(linear_model, newdata = fold_validation)
  linear_rmse[i] <- sqrt(mean((validation_margin - linear_predictions)^2))

  # Encode validation data with the training fold's contrast and factor levels.
  x_train <- stats::model.matrix(linear_model)[, -1, drop = FALSE]
  x_validation <- stats::model.matrix(
    stats::delete.response(stats::terms(linear_model)),
    data = fold_validation,
    contrasts.arg = linear_model$contrasts,
    xlev = linear_model$xlevels
  )[, -1, drop = FALSE]
  if (!identical(colnames(x_train), colnames(x_validation))) {
    stop("Ridge design matrices differ in fold ", i)
  }
  ridge_model <- glmnet::glmnet(
    x_train, fold_train[[response]],
    alpha = 0, lambda = lambdas, standardize = TRUE
  )
  ridge_predictions <- stats::predict(ridge_model, newx = x_validation, s = lambdas)
  ridge_rmse[i, ] <- sqrt(colMeans((ridge_predictions - validation_margin)^2))
}

# Cross-validation results, retained individually for the report.
cv_baseline <- data.frame(
  Model = "Mean baseline", Mean_RMSE_USD = mean(dummy_rmse),
  SD_RMSE_USD = stats::sd(dummy_rmse)
)
cv_linear <- data.frame(
  Model = c("Mean baseline", "Linear regression"),
  Mean_RMSE_USD = c(mean(dummy_rmse), mean(linear_rmse)),
  SD_RMSE_USD = c(stats::sd(dummy_rmse), stats::sd(linear_rmse))
)
ridge_grid <- data.frame(
  Lambda = lambdas,
  Mean_RMSE_USD = colMeans(ridge_rmse),
  SD_RMSE_USD = apply(ridge_rmse, 2, stats::sd)
)
best_ridge <- ridge_grid |>
  dplyr::slice_min(Mean_RMSE_USD, n = 1, with_ties = FALSE)
best_lambda <- best_ridge$Lambda
model_comparison <- data.frame(
  Model = c("Mean baseline", "Linear regression", "Ridge regression"),
  Mean_RMSE_USD = c(mean(dummy_rmse), mean(linear_rmse), best_ridge$Mean_RMSE_USD),
  SD_RMSE_USD = c(stats::sd(dummy_rmse), stats::sd(linear_rmse), best_ridge$SD_RMSE_USD)
) |>
  dplyr::arrange(Mean_RMSE_USD)

readr::write_csv(cv_baseline, file.path(table_dir, "cv_baseline.csv"))
readr::write_csv(cv_linear, file.path(table_dir, "cv_linear.csv"))
readr::write_csv(dplyr::arrange(ridge_grid, Mean_RMSE_USD),
                 file.path(table_dir, "ridge_grid.csv"))
readr::write_csv(model_comparison, file.path(table_dir, "model_comparison.csv"))
readr::write_csv(data.frame(Best_Lambda = best_lambda),
                 file.path(table_dir, "best_lambda.csv"))

# Final evaluation: fit all methods on the full TRAINING split only.
final_linear <- stats::lm(formula, data = orders_train)
test_margin <- orders_test[[response]]
linear_predictions <- as.numeric(stats::predict(final_linear, newdata = orders_test))
dummy_predictions <- rep(mean(orders_train[[response]]), nrow(orders_test))

x_train <- stats::model.matrix(final_linear)[, -1, drop = FALSE]
x_test <- stats::model.matrix(
  stats::delete.response(stats::terms(final_linear)),
  data = orders_test,
  contrasts.arg = final_linear$contrasts,
  xlev = final_linear$xlevels
)[, -1, drop = FALSE]
if (!identical(colnames(x_train), colnames(x_test))) {
  stop("Final training and test ridge design matrices have different columns.")
}
final_ridge <- glmnet::glmnet(
  x_train, orders_train[[response]], alpha = 0,
  lambda = best_lambda, standardize = TRUE
)
ridge_predictions <- as.numeric(stats::predict(final_ridge, newx = x_test,
                                                s = best_lambda))

test_scores <- dplyr::bind_rows(
  cbind(Model = "Mean baseline", score_model(test_margin, dummy_predictions)),
  cbind(Model = "Linear regression", score_model(test_margin, linear_predictions)),
  cbind(Model = "Ridge regression", score_model(test_margin, ridge_predictions))
)
readr::write_csv(test_scores, file.path(table_dir, "test_scores.csv"))

# Separate panels keep the nearly identical regression predictions visible.
prediction_data <- data.frame(
  actual_margin = test_margin,
  `Mean baseline` = dummy_predictions,
  `Linear regression` = linear_predictions,
  `Ridge regression` = ridge_predictions,
  check.names = FALSE
) |>
  tidyr::pivot_longer(-actual_margin, names_to = "Model", values_to = "Prediction")
prediction_data$Model <- factor(prediction_data$Model, levels = test_scores$Model)
prediction_plot <- ggplot2::ggplot(
  prediction_data,
  ggplot2::aes(x = actual_margin, y = Prediction, colour = Model, shape = Model)
) +
  ggplot2::facet_wrap(~Model, nrow = 1) +
  ggplot2::geom_abline(intercept = 0, slope = 1, linetype = "dashed") +
  ggplot2::geom_point(alpha = 0.55, size = 1.5) +
  ggplot2::scale_colour_manual(values = c(
    "Mean baseline" = "#882255",
    "Linear regression" = "#0072B2",
    "Ridge regression" = "#D55E00"
  )) +
  ggplot2::scale_shape_manual(values = c(
    "Mean baseline" = 15, "Linear regression" = 1, "Ridge regression" = 4
  )) +
  ggplot2::guides(
    colour = ggplot2::guide_legend(override.aes = list(alpha = 1, size = 3))
  ) +
  ggplot2::coord_equal() +
  ggplot2::theme_minimal(base_size = 12) +
  ggplot2::theme(legend.position = "bottom", legend.title = ggplot2::element_blank()) +
  ggplot2::labs(x = "Dataset-estimated net margin (USD)",
                y = "Predicted net margin (USD)")
ggplot2::ggsave(file.path(figure_dir, "actual_vs_predicted.png"),
                prediction_plot, width = 10, height = 4.5, dpi = 150)

saveRDS(final_linear, file.path(model_dir, "linear_regression.rds"))
saveRDS(list(model = final_ridge, lambda = best_lambda,
             predictor_columns = colnames(x_train),
             factor_levels = final_linear$xlevels,
             contrasts = final_linear$contrasts),
        file.path(model_dir, "ridge_regression.rds"))

message("Best ridge lambda: ", best_lambda)
message("Saved model evaluation CSVs to ", table_dir)
message("Saved predictions plot to ", figure_dir)
message("Saved fitted models to ", model_dir)
