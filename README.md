# Predicting Restaurant Net Margin from Food Delivery Orders

**DSCI 522 - Group 15 | Milestone 4**

## Authors

Jerry Jin, Afrah Zilani, and Jerry Zeng developed this project.

## Project overview

The project investigates whether an order's estimated restaurant net margin (in USD) can be predicted from information available when a food delivery order is placed. We use the [Global Food Delivery Restaurant Market 2026 dataset](https://www.kaggle.com/datasets/luthfimuthathohirin/global-food-delivery-restaurant-market-2026/data) by Luthfi Muthathohirin.

The supplied dataset has 8,000 orders and 26 columns. The analysis selects 11 order-time predictors and the target, creates a reproducible 80% training / 20% test split (6,400 / 1,600 orders; with random seed `522`), performs exploratory analysis, and compares a mean-prediction baseline, ordinary least-squares linear regression, and ridge regression. Model selection uses five-fold cross-validation on the training set; the held-out test set is used for final evaluation. The target is a *dataset-estimated* margin, not a verified accounting measure of realized restaurant profit.

## Project website

[Visit the project website](https://ubc-mds-2026-27.github.io/DSCI-522-Predicting-restaurant-net-margin/) · [Read the HTML report](https://ubc-mds-2026-27.github.io/DSCI-522-Predicting-restaurant-net-margin/reports/restaurant-net-margin-prediction.html) · [Download the PDF report](https://ubc-mds-2026-27.github.io/DSCI-522-Predicting-restaurant-net-margin/reports/restaurant-net-margin-prediction.pdf)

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

Example prompts we used include

- “Which plot do you think fits the best here?”
- “Is this discussion making sense?”
- “debug this code chunk for me”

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

### 1. Check the project directory

Run `docker compose config --services` from the folder containing `docker-compose.yml`. The output should include `analysis-env`.

Docker mounts only the project directory. Running the analysis and tests requires neither an SSH key nor a Git identity. For optional development over SSH, follow the [Positron setup](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/blob/main/CONTRIBUTING.md#working-in-the-container-with-positron-over-ssh).

### 2. Download the Docker image

Download the image pinned to a commit-SHA tag in `docker-compose.yml`:

```bash
docker compose pull
```

Wait for the download to finish before running the scripts. Docker selects the appropriate image for Intel/AMD or ARM computers.

### 3. Run the complete pipeline

From the repository root, run:

```bash
docker compose run --rm analysis-env make all
```

This command downloads missing data, validates and splits orders, creates figures and tables, fits and evaluates the models, and renders the Quarto website. The container includes GNU Make 4.3 and Quarto with Typst for PDF output.

Open `docs/index.html` for the homepage. The About page is in `docs/about.html`. The report is available in both formats under `docs/reports/`:

- `restaurant-net-margin-prediction.html`
- `restaurant-net-margin-prediction.pdf`

Make tracks the scripts, functions, data, results, website configuration, pages, README and bibliography. A second run with unchanged inputs should do no work.

### 4. Start again from scratch

Run these commands from the repository root with internet access to download the dataset again.

```bash
docker compose run --rm analysis-env make clean
docker compose run --rm analysis-env make all
```

The clean step removes the raw CSV, generated analysis outputs, Quarto cache and the entire `docs/` site. The raw CSV and published site are tracked in Git. Rebuild before committing and check for unexpected dataset changes using the checksum below.

### 5. Update the website

```bash
docker compose run --rm analysis-env make publish
```

This builds any missing or outdated prerequisites and runs `quarto render` when the site needs updating. Check for Quarto warnings and errors. Review the pages and both report formats, then include the complete `docs/` directory and its hidden `.nojekyll` file in the pull request. GitHub Pages serves `/docs` from `main` after the merge.

### 6. Container cleanup

The `--rm` option removes each temporary container when its command finishes.
Generated files remain in the mounted project folder. If you previously started
a background container, stop and remove it with:

```bash
docker compose down
```

## Run the function tests

From the repository root, run the tests in the project container:

```bash
docker compose run --rm analysis-env Rscript -e 'testthat::test_dir("tests/testthat")'
```

The suite checks data splitting, margin summaries, and model scoring on normal, edge, and invalid inputs. Look for zero failures and errors. For example, to run only the margin summary tests, use

```bash
docker compose run --rm analysis-env Rscript -e 'testthat::test_file("tests/testthat/test-summarise-margin.R")'
```

## Dataset and reproducibility

The project uses the [Global Food Delivery Restaurant Market 2026 dataset](https://www.kaggle.com/datasets/luthfimuthathohirin/global-food-delivery-restaurant-market-2026/data). If `data/raw/global_food_delivery_enriched_market_2026.csv` is missing, `make all` creates the required directories and downloads the public Kaggle ZIP.

If the download fails, download and extract the dataset from the linked Kaggle page. Create `data/raw/` under the repository root if necessary, then place `global_food_delivery_enriched_market_2026.csv` directly inside it. Run `docker compose run --rm analysis-env make all` to continue the pipeline.

The original CSV has SHA-256 checksum `31b2c932fddef2026085c98208b124d8ce4b47dfa9020272e3ba8f80e5699f38`. On macOS, verify it with:

```bash
shasum -a 256 data/raw/global_food_delivery_enriched_market_2026.csv
```

On Windows, use PowerShell:

```powershell
Get-FileHash -Algorithm SHA256 data/raw/global_food_delivery_enriched_market_2026.csv
```

The command prints a SHA-256 hash; it should match the expected checksum above (letter case does not matter). A match means the file contents match the reference dataset. If it differs, check that you downloaded the same dataset version. If Kaggle changes the dataset, a new download may not match. Use the original CSV committed in this repository for exact reproducibility.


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
├── _quarto.yml            # Website configuration and navigation
├── .nojekyll              # GitHub Pages marker
├── index.qmd              # Includes this README
├── about.qmd              # Team profiles
├── reports/
│   ├── references.bib
│   └── restaurant-net-margin-prediction.qmd
├── data/
│   ├── raw/               # Original dataset
│   └── processed/         # Training and test datasets
├── results/
│   ├── figures/           # Generated PNG visualizations
│   ├── tables/            # Generated CSV results
│   └── models/            # Saved regression models
├── docs/
│   ├── .nojekyll
│   ├── index.html         # Published homepage
│   ├── about.html
│   └── reports/           # HTML and PDF reports
├── renv/                  # R environment configuration
├── .Rprofile              # Activates renv
├── DSCI522-group-15.Rproj # RStudio project settings
├── .gitignore             # Git exclusions
├── DESCRIPTION            # R package dependencies
├── renv.lock              # Exact R dependency versions
├── Dockerfile             # Docker image specification
├── docker-compose.yml     # Container execution configuration
├── Makefile               # Runs the analysis pipeline
├── README.md              # Project overview and reproduction instructions
├── CHANGELOG.md           # Feedback, fixes, and links to supporting evidence
├── CONTRIBUTING.md        # Contributor guidelines
├── CODE_OF_CONDUCT.md     # Community guidelines
├── LICENSE.md             # Code license
└── REPORT_LICENSE.md      # License for the report text, figures, and tables
```

## Troubleshooting

If Docker is unavailable, start Docker Desktop and retry. If the image cannot be downloaded, check your internet connection and that the image tag in `docker-compose.yml` exists on Docker Hub.

If rendering reports missing pipeline outputs, run `docker compose run --rm analysis-env make all` to build the required files. Run all container commands from the repository root; script arguments use paths relative to that directory, while the `.qmd` file reads outputs using paths relative to `reports/`. If an R package is missing, run `git pull` and `docker compose pull` to obtain the latest environment configuration and image, then retry the failed command. If results differ between computers, compare the dataset checksum and container image tag.

## Contributing

To change the analysis, dependencies, or published report, follow [CONTRIBUTING.md](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/blob/main/CONTRIBUTING.md). It describes development in Positron over SSH, package updates, review, and report publication.

## Data source and attribution

Muthathohirin, L. *Global Food Delivery Restaurant Market 2026*. [Kaggle dataset](https://www.kaggle.com/datasets/luthfimuthathohirin/global-food-delivery-restaurant-market-2026/data).

## Licenses

- Code: MIT License (see [LICENSE.md](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/blob/main/LICENSE.md)).
- Report text and original figures: CC BY 4.0
  (see [REPORT_LICENSE.md](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/blob/main/REPORT_LICENSE.md)).
- Dataset: Subject to the original Kaggle dataset terms.
