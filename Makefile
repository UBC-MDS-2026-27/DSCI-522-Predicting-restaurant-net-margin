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
REPORT := reports/restaurant-net-margin-prediction
SITE_INPUTS := _quarto.yml .nojekyll index.qmd README.md about.qmd $(REPORT).qmd reports/references.bib
SITE_OUTPUTS := docs/index.html docs/about.html docs/$(REPORT).html docs/$(REPORT).pdf docs/.nojekyll
DATA_URL := https://www.kaggle.com/api/v1/datasets/download/luthfimuthathohirin/global-food-delivery-restaurant-market-2026

# Build the analysis, build the GitHub Pages site and both report formats.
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

# Render once for all pages, including when a single output is missing.
publish: $(SITE_OUTPUTS)

$(SITE_OUTPUTS) &: $(SITE_INPUTS) $(RAW_DATA) $(SPLIT_DATA) $(EDA_OUTPUTS) $(MODEL_OUTPUTS)
	quarto render
	cp .nojekyll docs/.nojekyll
	@for output in $(SITE_OUTPUTS); do test -f "$$output" || { echo "Missing $$output"; exit 1; }; done

# The bonus website is generated in full, including the Pages marker.
clean:
	rm -f $(RAW_DATA) $(SPLIT_DATA) $(EDA_OUTPUTS) $(MODEL_OUTPUTS)
	rm -rf docs .quarto reports/restaurant-net-margin-prediction_files
