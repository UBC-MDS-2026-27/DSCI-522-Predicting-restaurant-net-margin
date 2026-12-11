# Run inside the project container (GNU Make 4.3 or newer):
# docker compose run --rm analysis-env make all
.DEFAULT_GOAL := all
.DELETE_ON_ERROR:
.PHONY: all clean publish

RAW_DATA := data/raw/global_food_delivery_enriched_market_2026.csv
SPLIT_DATA := data/processed/orders_train.csv data/processed/orders_test.csv
EDA_OUTPUTS := results/tables/variable_summary.csv \
	results/tables/category_counts.csv results/tables/margin_summary.csv \
	results/figures/margin_histogram.png results/figures/margin_scatterplots.png \
	results/figures/margin_by_channel.png
MODEL_OUTPUTS := results/tables/cv_baseline.csv results/tables/cv_linear.csv \
	results/tables/ridge_grid.csv results/tables/model_comparison.csv \
	results/tables/best_lambda.csv results/tables/test_scores.csv \
	results/figures/actual_vs_predicted.png \
	results/models/linear_regression.rds results/models/ridge_regression.rds
REPORT := analysis/restaurant-net-margin-prediction.html
DATA_URL := https://www.kaggle.com/api/v1/datasets/download/luthfimuthathohirin/global-food-delivery-restaurant-market-2026

# Build the analysis, render the report, and update the GitHub Pages copy.
all: publish

# Download again when the download script changes, rather than silently skipping.
$(RAW_DATA): scripts/01_download_data.R
	Rscript scripts/01_download_data.R --url=$(DATA_URL) --output=$@ --overwrite

# Grouped targets (&:) run each script once for all files it creates, even with -j.
$(SPLIT_DATA) &: $(RAW_DATA) scripts/02_clean_split_data.R R/split_orders_train_test.R
	Rscript scripts/02_clean_split_data.R --input=$(RAW_DATA) --train_output=data/processed/orders_train.csv --test_output=data/processed/orders_test.csv --seed=522

# Exploratory analysis uses only the training split.
$(EDA_OUTPUTS) &: data/processed/orders_train.csv scripts/03_exploratory_analysis.R R/summarise_margin.R
	Rscript scripts/03_exploratory_analysis.R --input=data/processed/orders_train.csv --output_dir=results

# Fit, compare, and evaluate models using the saved train/test split.
$(MODEL_OUTPUTS) &: $(SPLIT_DATA) scripts/04_fit_evaluate_models.R R/score_model.R
	Rscript scripts/04_fit_evaluate_models.R --train=data/processed/orders_train.csv --test=data/processed/orders_test.csv --output_dir=results --seed=522

# The report reads both split files and every generated figure and table.
$(REPORT): analysis/restaurant-net-margin-prediction.qmd analysis/references.bib $(RAW_DATA) $(SPLIT_DATA) $(EDA_OUTPUTS) $(MODEL_OUTPUTS)
	quarto render analysis/restaurant-net-margin-prediction.qmd --to html

# The report embeds its resources, so the HTML is sufficient for GitHub Pages.
publish: docs/index.html docs/.nojekyll

docs/index.html: $(REPORT)
	mkdir -p docs
	cp $(REPORT) $@

# Recreate the Pages marker if missing without copying an unchanged report.
docs/.nojekyll:
	mkdir -p docs
	touch $@

# Remove only known pipeline outputs. Keep docs/ available for GitHub Pages.
clean:
	rm -f $(RAW_DATA) $(SPLIT_DATA) $(EDA_OUTPUTS) $(MODEL_OUTPUTS) $(REPORT)
	rm -rf analysis/restaurant-net-margin-prediction_files
