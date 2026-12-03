# 03_exploratory_analysis.R
# Read only the training CSV and write three EDA tables as CSV files and
# three figures as PNG files. The test set is intentionally never used.
#
# Example (from repository root):
# Rscript scripts/03_exploratory_analysis.R \
#   --input=data/processed/orders_train.csv --output_dir=results

"Usage:
  03_exploratory_analysis.R --input=<file> --output_dir=<dir>

Options:
  --input=<file>     Path to processed training CSV.
  --output_dir=<dir> Directory where tables/ and figures/ will be created.
" -> doc

args <- docopt::docopt(doc)
suppressPackageStartupMessages(library(tidyverse))

if (!file.exists(args$input)) stop("Training CSV not found: ", args$input)
orders_train <- readr::read_csv(args$input, show_col_types = FALSE)

required <- c(
  "metro_city", "cuisine_category", "order_channel", "restaurant_price_tier",
  "is_peak_hour", "weather_condition", "order_value_usd", "discount_applied_usd",
  "estimated_restaurant_net_margin_usd"
)
missing_columns <- setdiff(required, names(orders_train))
if (length(missing_columns)) {
  stop("Training CSV missing columns: ", paste(missing_columns, collapse = ", "))
}
if (nrow(orders_train) == 0 || anyNA(orders_train)) {
  stop("Expected nonempty, complete training data (no missing values).")
}

table_dir <- file.path(args$output_dir, "tables")
figure_dir <- file.path(args$output_dir, "figures")
dir.create(table_dir, recursive = TRUE, showWarnings = FALSE)
dir.create(figure_dir, recursive = TRUE, showWarnings = FALSE)

# Table 1 in the existing report: types and missing-value counts.
variable_summary <- tibble::tibble(
  Variable = names(orders_train),
  Type = vapply(orders_train, function(x) paste(class(x), collapse = ", "), character(1)),
  Missing = as.integer(colSums(is.na(orders_train)))
)
readr::write_csv(variable_summary, file.path(table_dir, "variable_summary.csv"))

# Table 2: distribution of categorical predictor values.
categorical <- c("metro_city", "cuisine_category", "order_channel",
                 "restaurant_price_tier", "is_peak_hour", "weather_condition")
category_counts <- orders_train |>
  dplyr::select(dplyr::all_of(categorical)) |>
  dplyr::mutate(dplyr::across(dplyr::everything(), as.character)) |>
  tidyr::pivot_longer(dplyr::everything(), names_to = "Variable", values_to = "Category") |>
  dplyr::count(Variable, Category, name = "Orders")
readr::write_csv(category_counts, file.path(table_dir, "category_counts.csv"))

# Table 3: estimated restaurant net margin.
margin <- orders_train$estimated_restaurant_net_margin_usd
margin_summary <- tibble::tibble(
  Orders = length(margin), Minimum_USD = min(margin), Median_USD = median(margin),
  Mean_USD = mean(margin), SD_USD = sd(margin), Maximum_USD = max(margin),
  Negative_orders = sum(margin < 0), Negative_percent = 100 * mean(margin < 0)
)
readr::write_csv(margin_summary, file.path(table_dir, "margin_summary.csv"))

# Figure 1: distribution of estimated net margin.
histogram <- ggplot2::ggplot(
  orders_train, ggplot2::aes(x = estimated_restaurant_net_margin_usd)
) +
  ggplot2::geom_histogram(bins = 30, fill = "steelblue", colour = "white") +
  ggplot2::geom_vline(xintercept = 0, linetype = "dashed") +
  ggplot2::labs(x = "Estimated net margin (USD)", y = "Number of orders") +
  ggplot2::theme_minimal()
ggplot2::ggsave(file.path(figure_dir, "margin_histogram.png"),
                histogram, width = 7, height = 4, dpi = 150)

# Figure 2: net margin versus order value and discount.
scatter_data <- orders_train |>
  dplyr::select(estimated_restaurant_net_margin_usd, order_value_usd,
                discount_applied_usd) |>
  tidyr::pivot_longer(c(order_value_usd, discount_applied_usd),
                      names_to = "Predictor", values_to = "Value") |>
  dplyr::mutate(Predictor = dplyr::recode(
    Predictor, order_value_usd = "Order value", discount_applied_usd = "Discount"
  ))
scatterplot <- ggplot2::ggplot(
  scatter_data,
  ggplot2::aes(x = Value, y = estimated_restaurant_net_margin_usd)
) +
  ggplot2::geom_point(alpha = 0.2, colour = "steelblue", size = 1) +
  ggplot2::facet_wrap(~ Predictor, scales = "free_x") +
  ggplot2::labs(x = "Amount (USD)", y = "Estimated net margin (USD)") +
  ggplot2::theme_minimal()
ggplot2::ggsave(file.path(figure_dir, "margin_scatterplots.png"),
                scatterplot, width = 9, height = 4, dpi = 150)

# Figure 3: net margin by order channel.
boxplot <- ggplot2::ggplot(
  orders_train,
  ggplot2::aes(x = estimated_restaurant_net_margin_usd, y = order_channel)
) +
  ggplot2::geom_boxplot(fill = "lightblue", outlier.alpha = 0.3) +
  ggplot2::labs(x = "Estimated net margin (USD)", y = "Order channel") +
  ggplot2::theme_minimal()
ggplot2::ggsave(file.path(figure_dir, "margin_by_channel.png"),
                boxplot, width = 8, height = 4, dpi = 150)

message("Saved 3 CSV tables to ", table_dir)
message("Saved 3 PNG figures to ", figure_dir)
