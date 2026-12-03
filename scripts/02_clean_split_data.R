# 02_clean_split_data.R
# Read the original Kaggle CSV, select the 11 order-time predictors and target,
# and reproducibly split it into 80% training and 20% held-out test observations.
#
# Example (from repository root):
# Rscript scripts/02_clean_split_data.R \
#   --input=data/raw/global_food_delivery_enriched_market_2026.csv \
#   --train_output=data/processed/orders_train.csv \
#   --test_output=data/processed/orders_test.csv --seed=522

"Usage:
  02_clean_split_data.R --input=<file> --train_output=<file> --test_output=<file> [--seed=<n>]

Options:
  --input=<file>         Path to original raw dataset CSV.
  --train_output=<file>  Path at which to write training CSV.
  --test_output=<file>   Path at which to write test CSV.
  --seed=<n>             Random seed for sampling [default: 522].
" -> doc

args <- docopt::docopt(doc)
suppressPackageStartupMessages(library(tidyverse))

seed <- suppressWarnings(as.integer(args$seed))
if (is.na(seed)) stop("--seed must be an integer.")
if (!file.exists(args$input)) stop("Input CSV not found: ", args$input)
if (normalizePath(args$train_output, mustWork = FALSE) ==
    normalizePath(args$test_output, mustWork = FALSE)) {
  stop("Training and test output paths must be different.")
}

orders <- readr::read_csv(args$input, show_col_types = FALSE)
columns <- c(
  "metro_city", "cuisine_category", "order_channel", "order_value_usd",
  "discount_applied_usd", "delivery_distance_km", "estimated_prep_time_min",
  "delivery_fee_usd", "restaurant_price_tier", "is_peak_hour",
  "weather_condition", "estimated_restaurant_net_margin_usd"
)

missing_columns <- setdiff(columns, names(orders))
if (length(missing_columns) > 0) {
  stop("Missing required columns: ", paste(missing_columns, collapse = ", "))
}
if (nrow(orders) < 2) stop("At least two observations are required.")

# Preserve exactly the sampling procedure from the Milestone 2 .qmd.
set.seed(seed)
train_rows <- sample(seq_len(nrow(orders)), size = floor(0.8 * nrow(orders)))
orders_train <- orders |>
  dplyr::slice(train_rows) |>
  dplyr::select(dplyr::all_of(columns))
orders_test <- orders |>
  dplyr::slice(-train_rows) |>
  dplyr::select(dplyr::all_of(columns))

# The original analysis uses complete observations without imputation.
if (anyNA(orders_train) || anyNA(orders_test)) {
  stop("Missing values detected in selected columns; review preprocessing before modeling.")
}

dir.create(dirname(args$train_output), recursive = TRUE, showWarnings = FALSE)
dir.create(dirname(args$test_output), recursive = TRUE, showWarnings = FALSE)
readr::write_csv(orders_train, args$train_output)
readr::write_csv(orders_test, args$test_output)

message("Training: ", nrow(orders_train), " rows, ", ncol(orders_train),
        " columns -> ", args$train_output)
message("Test: ", nrow(orders_test), " rows, ", ncol(orders_test),
        " columns -> ", args$test_output)
