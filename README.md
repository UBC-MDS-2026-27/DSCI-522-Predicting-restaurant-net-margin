# Predicting Restaurant Net Margin from Food Delivery Orders

**DSCI 522 - Group 15 | Milestone 3**

## Authors

Jerry Jin, Afrah Zilani, and Jerry Zeng developed this project.

## Project overview

The project investigates whether an order's estimated restaurant net margin (in USD) can be predicted from information available when a food delivery order is placed. We use the [Global Food Delivery Restaurant Market 2026 dataset](https://www.kaggle.com/datasets/luthfimuthathohirin/global-food-delivery-restaurant-market-2026/data) by Luthfi Muthathohirin.

The supplied dataset has 8,000 orders and 26 columns. The analysis selects 11 order-time predictors and the target, creates a reproducible 80% training / 20% test split (6,400 / 1,600 orders; with random seed `522`), performs exploratory analysis, and compares a mean-prediction baseline, ordinary least-squares linear regression, and ridge regression. Model selection uses five-fold cross-validation on the training set; the held-out test set is used for final evaluation. The target is a *dataset-estimated* margin, not a verified accounting measure of realized restaurant profit.

## Published report

[Read the full analysis report](https://ubc-mds-2026-27.github.io/DSCI-522-Predicting-restaurant-net-margin/).

## Key Findings

We compared three regression approaches to predict estimated
restaurant net margin: a mean-prediction baseline, ordinary
linear regression, and ridge regression.

The best-performing model achieved the following results
on the held-out test dataset:

- **RMSE:** 1.07 USD
- **MAE:** 0.68 USD
- **R²:** 0.99

Order value showed a strong positive correlation with
estimated restaurant net margin (r ≈ 0.983).

Because the target represents estimated rather than
verified restaurant profit, these findings should
be interpreted with caution.

## AI use statement

ChatGPT assisted with debugging, documentation structure and wording, and preparation of the dependency declaration. AI-generated suggestions were reviewed before incorporation into the project. The team remains responsible for the correctness of the analysis, results, and submitted code.

## Requirements

Install [Git](https://git-scm.com/downloads) and [Docker Desktop](https://www.docker.com/products/docker-desktop/) on Windows or macOS. Start Docker Desktop before running the commands below. Use Terminal on macOS or PowerShell on Windows. Internet access is required to download the image and, if the raw CSV is absent, the dataset.

The container supplies R 4.6.1, Quarto, and the R packages recorded in `renv.lock`, including `docopt` for command-line arguments and `pointblank` for data validation. You do not need to install R, Quarto, or the project's R packages on your computer.

## Get the project

Clone the repository and enter its root directory:

```bash
git clone https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin.git
cd DSCI-522-Predicting-restaurant-net-margin
```

If you already have a checkout, open its root directory and run `git pull` to get the latest changes. Run all subsequent terminal commands from that directory, which contains `docker-compose.yml`.

## Run the analysis

### 1. Prepare the mounted files

If `~/.ssh/id_ed25519.pub` does not exist, generate an SSH key:

```bash
ssh-keygen -t ed25519
```

Press Enter at each prompt to accept the default location and settings. Keep an existing key if you already have one. Docker mounts the public key into the container; if it is missing, Docker may create a directory at that path instead, preventing SSH connections.

The container also mounts `~/.gitconfig`. Before starting it, check your Git identity:

```bash
git config --global user.name
git config --global user.email
```

If either value is missing, set it on your computer, replacing these examples with your own name and GitHub email:

```bash
git config --global user.name "Your Name"
git config --global user.email "your-email@example.com"
```

### 2. Download the Docker image

Download the image pinned to a commit-SHA tag in `docker-compose.yml`:

```bash
docker compose pull
```

Wait for the download to finish before running the scripts. Docker selects the appropriate image for Intel/AMD or ARM computers.

### Run the complete pipeline with Make

After completing the setup and image download above, run the complete analysis,
render the report, and copy it to `docs/index.html` with:

```bash
docker compose run --rm analysis-env make all
```

The Makefile uses GNU Make 4.3 or newer, supplied by the container. It reruns
steps when their inputs or scripts change, or when an output is missing. Scripts
that create several outputs run once for the entire group. With no changes, only
the lightweight publication step runs. The report embeds its figures and other
resources in its HTML file.

To remove the downloaded CSV and all generated analysis outputs before rebuilding:

```bash
docker compose run --rm analysis-env make clean
docker compose run --rm analysis-env make all
```

Cleanup preserves `docs/` so the published report remains available. Rebuilding
after cleanup requires internet access to download the dataset again. The current
repository tracks generated files, so cleanup will show deletions in `git status`
until those files are rebuilt. To publish an up-to-date report separately, run
`docker compose run --rm analysis-env make publish`. This updates local files in
`docs/`; publishing them online still requires committing and pushing those files.

The individual commands below remain available for inspecting a specific step.

### 3. Download the raw data

Run the following commands in order from the repository root, waiting for each command to finish successfully before continuing. Each command is written on one line so it can be copied into either macOS Terminal or Windows PowerShell.

The first script downloads the public Kaggle ZIP and saves the raw CSV. It creates the output directory if needed and keeps an existing CSV by default:

```bash
docker compose run --rm analysis-env Rscript scripts/01_download_data.R --url=https://www.kaggle.com/api/v1/datasets/download/luthfimuthathohirin/global-food-delivery-restaurant-market-2026 --output=data/raw/global_food_delivery_enriched_market_2026.csv
```

To intentionally replace an existing raw CSV with a fresh download, append `--overwrite`. For exact reproducibility, keep the committed dataset and verify its checksum as described below.

### 4. Validate, prepare, and split the data

The second script checks required columns and missing values, selects the 11 predictors and target, and saves an 80% training / 20% test split using seed `522`:

```bash
docker compose run --rm analysis-env Rscript scripts/02_clean_split_data.R --input=data/raw/global_food_delivery_enriched_market_2026.csv --train_output=data/processed/orders_train.csv --test_output=data/processed/orders_test.csv --seed=522
```

With the supplied dataset, this creates `data/processed/orders_train.csv` with 6,400 rows and 12 columns and `data/processed/orders_test.csv` with 1,600 rows and 12 columns.

### 5. Generate exploratory figures and tables

The third script reads only the training data and saves exploratory tables in `results/tables/` and figures in `results/figures/`:

```bash
docker compose run --rm analysis-env Rscript scripts/03_exploratory_analysis.R --input=data/processed/orders_train.csv --output_dir=results
```

### 6. Fit and evaluate the models

The fourth script compares the mean baseline, linear regression, and ridge regression. It uses seed `522` for five-fold cross-validation on the training data and evaluates the fitted models on the held-out test data:

```bash
docker compose run --rm analysis-env Rscript scripts/04_fit_evaluate_models.R --train=data/processed/orders_train.csv --test=data/processed/orders_test.csv --output_dir=results --seed=522
```

The script saves evaluation tables in `results/tables/`, the actual-versus-predicted plot in `results/figures/`, and fitted linear and ridge models in `results/models/`. The scripts create their output directories as needed.

### 7. Render and inspect the report

After all four scripts finish successfully, render the report inside the container:

```bash
docker compose run --rm analysis-env quarto render analysis/restaurant-net-margin-prediction.qmd
```

The explicit report path is required because the repository has no root `_quarto.yml` listing it. Rendering reads the saved pipeline outputs and writes `analysis/restaurant-net-margin-prediction.html`; it does not download data, recreate the split, or fit models. If required outputs are missing, the report stops and lists them.

Open `analysis/restaurant-net-margin-prediction.html` in your browser and check that it includes the exploratory figures, model comparison, and final test evaluation. Figures are embedded in the HTML. To regenerate results after changing the raw data or analysis, rerun the scripts in order before rendering again.

### 8. Container cleanup

The `--rm` option removes each temporary container when its command finishes. Generated files remain on your computer because the repository is mounted at `/workspace` inside the container.

If you started a background container with `docker compose up -d`, stop and remove it when finished:

```bash
docker compose down
```

## Run the function tests

From the repository root, run the tests in the project container:

```bash
docker compose run --rm analysis-env Rscript -e 'testthat::test_dir("tests/testthat")'
```

The scoring function in `R/score_model.R` calculates RMSE, MAE, and R-squared
from observed and predicted margins. Its tests cover perfect and imperfect
predictions, constant observations, and invalid inputs. Constant observations
have an undefined R-squared, returned as `NA`. The testthat version is declared
in `DESCRIPTION` and already pinned in `renv.lock`.

## Dataset and reproducibility

The project uses the [Global Food Delivery Restaurant Market 2026 dataset](https://www.kaggle.com/datasets/luthfimuthathohirin/global-food-delivery-restaurant-market-2026/data). If `data/raw/global_food_delivery_enriched_market_2026.csv` is missing, the download script in step 3 creates the required directories and downloads the public Kaggle ZIP.

If the download fails, download and extract the dataset from the linked Kaggle page. Create `data/raw/` under the repository root if necessary, then place `global_food_delivery_enriched_market_2026.csv` directly inside it. Continue with the data-preparation command in step 4, then run the exploratory and modeling scripts before rendering the report.

The original CSV has SHA-256 checksum `31b2c932fddef2026085c98208b124d8ce4b47dfa9020272e3ba8f80e5699f38`. On macOS, verify it with:

```bash
shasum -a 256 data/raw/global_food_delivery_enriched_market_2026.csv
```

On Windows, use PowerShell:

```powershell
Get-FileHash -Algorithm SHA256 data/raw/global_food_delivery_enriched_market_2026.csv
```

If Kaggle changes the dataset, a new download may not match. Use the original CSV committed in this repository for exact reproducibility.


## Repository Structure

The project is organized as follows:

```text
.
├── .github/
│   └── workflows/         # GitHub Actions workflows
├── R/                     # Reusable R functions
├── scripts/               # Data processing and analysis scripts
│   ├── 01_download_data.R
│   ├── 02_clean_split_data.R
│   ├── 03_exploratory_analysis.R
│   └── 04_fit_evaluate_models.R
├── tests/
│   └── testthat/          # Automated unit tests
├── analysis/
│   └── restaurant-net-margin-prediction.qmd
├── data/
│   ├── raw/               # Original dataset
│   └── processed/         # Training and test datasets
├── results/
│   ├── figures/           # Generated PNG visualizations
│   ├── tables/            # Generated CSV results
│   └── models/            # Saved regression models
├── docs/
│   └── index.html         # Published GitHub Pages report
├── renv/                  # R environment configuration
├── .Rprofile              # Activates renv
├── .gitignore             # Git exclusions
├── DESCRIPTION            # R package dependencies
├── renv.lock              # Exact R dependency versions
├── Dockerfile             # Docker image specification
├── docker-compose.yml     # Container execution configuration
├── Makefile               # Runs the analysis pipeline
├── README.md              # Project overview and reproduction instructions
├── CONTRIBUTING.md        # Contributor guidelines
├── CODE_OF_CONDUCT.md     # Community guidelines
└── LICENSE.md             # Code license
```

## Running Tests

The project uses the `testthat` package to test the R functions.

To run all tests inside the Docker analysis environment, execute:

```bash
docker compose run --rm analysis-env Rscript -e 'testthat::test_dir("tests/testthat")'
```

To run tests for an individual function, execute:

```bash
docker compose run --rm analysis-env Rscript -e 'testthat::test_file("tests/testthat/test-summarise-margin.R")'
```

The tests check normal inputs, edge cases, and invalid inputs to ensure that the functions return correct results and handle errors appropriately.


## Troubleshooting

If Docker is unavailable, start Docker Desktop and retry. If the image cannot be downloaded, check your internet connection and that the image tag in `docker-compose.yml` exists on Docker Hub.

If Docker has created a directory named `~/.ssh/id_ed25519.pub` or `~/.gitconfig`, stop the container with `docker compose down`. Remove only that incorrectly created directory, then create the missing key or Git configuration using the setup instructions above before retrying.

If rendering reports missing pipeline outputs, run steps 3 through 6 successfully before retrying step 7. Run all container commands from the repository root; script arguments use paths relative to that directory, while the `.qmd` file reads outputs using paths relative to `analysis/`. If an R package is missing, run `git pull` and `docker compose pull` to obtain the latest environment configuration and image, then retry the failed command. If results differ between computers, compare the dataset checksum and container image tag.

## Contributing

To change the analysis, dependencies, or published report, follow [CONTRIBUTING.md](CONTRIBUTING.md). It describes development in Positron over SSH, package updates, review, and report publication.

## Data source and attribution

Muthathohirin, L. *Global Food Delivery Restaurant Market 2026*. [Kaggle dataset](https://www.kaggle.com/datasets/luthfimuthathohirin/global-food-delivery-restaurant-market-2026/data).

## Licenses

- Code: MIT License (see [LICENSE.md](LICENSE.md)).
- Report text and original figures: CC BY 4.0
  (see [REPORT_LICENSE.md](REPORT_LICENSE.md)).
- Dataset: Subject to the original Kaggle dataset terms.
