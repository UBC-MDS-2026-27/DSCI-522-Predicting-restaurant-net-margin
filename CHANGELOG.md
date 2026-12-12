# Changelog

## Milestone 4: responses to earlier feedback

This is a feedback inventory, not a declaration that every item is fixed.
TA feedback below is from **Milestone 1**, as confirmed by the team; issues
#49–51 are the team's transcription of that feedback, not the original TA posts.
The individual TA's name was not recorded in those issues.

Evidence links point to commits, pull requests, or the relevant source lines.

## TA feedback — Milestone 1

### TA-01: Repair the report link

- **Feedback source:** TA, Milestone 1; transcribed in [issue #49](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/issues/49).
- **Feedback:** The README report link returned a 404. Provide a working link and verify it opens.
- **Status:** Complete
- **Change made:** Junwen corrected the report link to the Pages root. Jerry updated the URL after the repository was renamed.
- **Contributor(s):** Junwen Zeng, Jerry Jin
- **Evidence:** [Junwen Zeng, d29c73a](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/d29c73a6caac31730388225c845bf64178256ec1), [Jerry Jin, d773fd0](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/d773fd0cd05b3e139dd8da78af73879bda57c4b3)
- **Verification:** The README link opened the published restaurant margin report.

### TA-02: Add numerical findings to the README

- **Feedback source:** TA, Milestone 1; transcribed in [issue #49](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/issues/49).
- **Feedback:** Include high-level findings supported by actual model results, using regression metrics appropriate to this project.
- **Status:** Complete
- **Change made:** Added held-out regression metrics and explained the limits of using estimated profit margins.
- **Contributor(s):** Junwen Zeng
- **Evidence:** [Junwen Zeng, b92bf78](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/b92bf78181d73b9bcf9f35dd25ca7b0da2a10850)
- **Verification:** The README reports RMSE of USD 1.07, MAE of USD 0.68 and R² of 0.99, consistent with the rounded test results.

### TA-03: License the report as well as the code

- **Feedback source:** TA, Milestone 1; transcribed in [issue #49](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/issues/49).
- **Feedback:** Clearly identify a license covering report content in addition to the code license.
- **Status:** Complete
- **Change made:** Added REPORT_LICENSE.md and distinguished the report’s CC BY 4.0 license from the code’s MIT license.
- **Contributor(s):** Junwen Zeng
- **Evidence:** [Junwen Zeng, b92bf78](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/b92bf78181d73b9bcf9f35dd25ca7b0da2a10850)
- **Verification:** Checked the README license links and coverage of original text, figures and tables.

### TA-04: Update the repository structure listing

- **Feedback source:** TA, Milestone 1; transcribed in [issue #49](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/issues/49).
- **Feedback:** Make the README directory listing reflect the root-level files and folders and their purposes.
- **Status:** Complete
- **Change made:** Junwen expanded the README directory tree. Jerry added CHANGELOG.md, REPORT_LICENSE.md and the RStudio project file with descriptions.
- **Contributor(s):** Junwen Zeng, Jerry Jin
- **Evidence:** [Junwen Zeng, b92bf78](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/b92bf78181d73b9bcf9f35dd25ca7b0da2a10850), [Jerry Jin, 67b512e](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/67b512efff17f8628fa9a3ea293a5d55c60c9466)
- **Verification:** Compared the listing with the tracked root files and directories.

### TA-05: Explain AI use and include prompts

- **Feedback source:** TA, Milestone 1; transcribed in [issue #49](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/issues/49).
- **Feedback:** Explain which tools supported which tasks, include actual example prompts, and link instruction files if used. The two TA comments about prompts are consolidated here.
- **Status:** Complete
- **Change made:** Junwen described ChatGPT use and review of suggestions. Jerry added three example prompts.
- **Contributor(s):** Junwen Zeng, Jerry Jin
- **Evidence:** [Junwen Zeng, b92bf78](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/b92bf78181d73b9bcf9f35dd25ca7b0da2a10850), [Jerry Jin, 362fadc](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/362fadcce58f1a338df38f0d69c24f55248b48dc)
- **Verification:** The README includes examples covering plot selection, discussion clarity and debugging.

### TA-06: Report findings in the summary

- **Feedback source:** TA, Milestone 1; transcribed in [issue #50](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/issues/50).
- **Feedback:** Replace planning language with completed findings and verified test results, including a comparison against the baseline.
- **Status:** Complete
- **Change made:** Junwen replaced the planned evaluation with test findings. Jerry linked the summary values to the saved scores using inline R.
- **Contributor(s):** Junwen Zeng, Jerry Jin
- **Evidence:** [Junwen Zeng, b590ad1](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/b590ad1c51e1c9d21a1578fd7c5387cd34a56621), [Jerry Jin, b80b431](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/b80b431dacf4205ad1d43afea51eb55eacde7fd9)
- **Verification:** The rendered summary compares regression RMSE of USD 1.07 with baseline RMSE of USD 10.79 and reports R² of 0.99.

### TA-07: Explain the research question’s importance

- **Feedback source:** TA, Milestone 1; transcribed in [issue #50](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/issues/50).
- **Feedback:** Add a clear explanation of why the question is worth investigating.
- **Status:** Complete
- **Change made:** Explained why predicting estimated margins could help restaurants make pricing and promotion decisions.
- **Contributor(s):** Junwen Zeng
- **Evidence:** [Junwen Zeng, b590ad1](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/b590ad1c51e1c9d21a1578fd7c5387cd34a56621)
- **Verification:** Confirmed that the summary connects the research question to restaurant decisions.

### TA-08: Describe and justify evaluation metrics

- **Feedback source:** TA, Milestone 1; transcribed in [issue #50](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/issues/50).
- **Feedback:** Name and justify the metrics in Methods, and distinguish cross-validation from test evaluation. Repeated TA comments about the missing metric are consolidated here.
- **Status:** Complete
- **Change made:** Junwen explained RMSE, MAE, R² and the evaluation procedure. Jerry added the limitation of measuring errors in dollars across different order sizes.
- **Contributor(s):** Junwen Zeng, Jerry Jin
- **Evidence:** [Junwen Zeng, b590ad1](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/b590ad1c51e1c9d21a1578fd7c5387cd34a56621), [Jerry Jin, b80b431](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/b80b431dacf4205ad1d43afea51eb55eacde7fd9)
- **Verification:** Section 3.5 justifies RMSE and distinguishes training-set cross-validation from held-out evaluation.

### TA-09: Improve the final figure’s legend and symbols

- **Feedback source:** TA, Milestone 1; transcribed in [issue #50](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/issues/50).
- **Feedback:** Add a legend and distinguish baseline and regression predictions using readable colours and marker shapes.
- **Status:** Needs verification
- **Change made:** Separated the models into panels with shared scales, distinct markers, and a larger, opaque legend. Updated the caption and interpretation.
- **Contributor(s):** Jerry Jin
- **Evidence:** [Plot code](scripts/04_fit_evaluate_models.R#L159-L194), [Report source](analysis/restaurant-net-margin-prediction.qmd#L469-L476)
- **Verification:** The plot definitions and narrative agree. Visual review of the rebuilt figure is pending.

### TA-10: Render readable tables

- **Feedback source:** TA, Milestone 1; transcribed in [issue #50](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/issues/50).
- **Feedback:** Render real tables, replace underscores in display labels with spaces, and use clear units and consistent rounding. The Breast Cancer Predictor example was suggested as a reference.
- **Status:** Complete
- **Change made:** Junwen formatted saved results with knitr and added model table labels. Jerry replaced remaining underscored labels, added units, rounded margin statistics and repaired the price-tier rows.
- **Contributor(s):** Junwen Zeng, Jerry Jin
- **Evidence:** [Junwen Zeng, ed7fb7a](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/ed7fb7a2c5f43a81bb43741151729ee943a5865f), [Junwen Zeng, b590ad1](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/b590ad1c51e1c9d21a1578fd7c5387cd34a56621), [Jerry Jin, 18bfed4](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/18bfed4f624624132fb10fa23b700a193da732a5)
- **Verification:** All nine rendered tables had consistent row widths and no underscores in their cells. All 31 category counts matched the CSV.

### TA-11: Replace Discussion placeholders with results

- **Feedback source:** TA, Milestone 1; transcribed in [issue #50](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/issues/50).
- **Feedback:** In Sections 5.1 and 5.3, directly answer the question, compare models, and explain whether expectations about order value and discounts were supported.
- **Status:** Complete
- **Change made:** Junwen interpreted model performance and compared order value and discounts with initial expectations. Jerry made the reported scores and correlations dynamic.
- **Contributor(s):** Junwen Zeng, Jerry Jin
- **Evidence:** [Junwen Zeng, b590ad1](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/b590ad1c51e1c9d21a1578fd7c5387cd34a56621), [Jerry Jin, b80b431](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/b80b431dacf4205ad1d43afea51eb55eacde7fd9)
- **Verification:** Sections 5.1 and 5.3 report the baseline comparison and explain why the positive discount correlation was unexpected.

### TA-12: Correct section numbering

- **Feedback source:** TA, Milestone 1; transcribed in [issue #50](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/issues/50).
- **Feedback:** Fix the jump from Section 5.4 to 5.6.
- **Status:** Complete
- **Change made:** Renumbered Future Research Directions from 5.6 to 5.5.
- **Contributor(s):** Junwen Zeng
- **Evidence:** [Junwen Zeng, b590ad1](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/b590ad1c51e1c9d21a1578fd7c5387cd34a56621)
- **Verification:** The rendered discussion proceeds directly from Section 5.4 to 5.5.

### TA-13: Support claims and cite software

- **Feedback source:** TA, Milestone 1; transcribed in [issue #50](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/issues/50).
- **Feedback:** Add references supporting Introduction claims and cite analysis packages, with matching reference entries.
- **Status:** In progress
- **Change made:** Added a BibTeX bibliography and citations for the dataset, R and analysis packages.
- **Contributor(s):** Junwen Zeng
- **Evidence:** [Junwen Zeng, b590ad1](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/b590ad1c51e1c9d21a1578fd7c5387cd34a56621)
- **Verification:** Software references are present. Background claims in the Introduction still need supporting citations.

### TA-14: Correct grammar and standardize spelling

- **Feedback source:** TA, Milestone 1; transcribed in [issue #50](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/issues/50).
- **Feedback:** Proofread phrases such as dine-in point-of-sale systems, column-wise counts, and held-out test data; use because rather than if when describing verified absence of missing data; choose consistent British or American spelling.
- **Status:** Complete
- **Change made:** Corrected compound modifiers and imputation wording, standardized American spelling, and updated the description of unit tests.
- **Contributor(s):** Junwen Zeng, Jerry Jin
- **Evidence:** [ed7fb7a](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/ed7fb7a2c5f43a81bb43741151729ee943a5865f), [b590ad1](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/b590ad1c51e1c9d21a1578fd7c5387cd34a56621), [Report source](analysis/restaurant-net-margin-prediction.qmd#L87-L210)
- **Verification:** Checked the revised wording and spelling in the report source.

### TA-15: Document cloning and navigation

- **Feedback source:** TA, Milestone 1; transcribed in [issue #51](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/issues/51).
- **Feedback:** Add git clone and cd instructions so a new user can obtain and enter the repository.
- **Status:** Complete
- **Change made:** Added the HTTPS clone command and the command to enter the project directory. Updated both after the repository rename.
- **Contributor(s):** Jerry Jin
- **Evidence:** [e397030](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/e39703017f9fc75a73ee78bbb50cf74148739bfa), [d773fd0](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/d773fd0cd05b3e139dd8da78af73879bda57c4b3)
- **Verification:** The clone URL and directory name in the README match.

### TA-16: Correct the working-directory verification

- **Feedback source:** TA, Milestone 1; transcribed in [issue #51](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/issues/51).
- **Feedback:** getwd() displays a directory path, not its contents. Use list.files() or an equivalent clear file-location check, or explain how revised instructions replace this step.
- **Status:** Complete
- **Change made:** Replaced the getwd() check with repository navigation and a Compose service check.
- **Contributor(s):** Jerry Jin
- **Evidence:** [e397030](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/e39703017f9fc75a73ee78bbb50cf74148739bfa), [README](README.md#L68-L72)
- **Verification:** Running `docker compose config --services` at the project root returned `analysis-env`.

### TA-17: Explain SHA-256 verification output

- **Feedback source:** TA, Milestone 1; transcribed in [issue #51](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/issues/51).
- **Feedback:** Give the expected checksum, explain what a match means, and explain how to investigate a mismatch or different dataset version.
- **Status:** Complete
- **Change made:** Added the expected SHA-256 hash, macOS and Windows commands, and advice for mismatches.
- **Contributor(s):** Afrah Zilani, Jerry Jin
- **Evidence:** [61db7dc](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/61db7dc0dea73d16b04a3182ce527c192820698b), [b80b431](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/b80b431dacf4205ad1d43afea51eb55eacde7fd9)
- **Verification:** The README explains case-insensitive comparison, dataset version changes, and how to find the reference CSV.

## Peer feedback — review issue #14

Source: [team review request](https://github.com/UBC-MDS-2026-27/data-analysis-review-2026/issues/14).
All three reviews available when this inventory was prepared are included below.

### PEER-01: Explain RMSE’s order-size limitation

- **Feedback source:** Peer review by @owenlin926: [review comment](https://github.com/UBC-MDS-2026-27/data-analysis-review-2026/issues/14#issuecomment-7503529373).
- **Feedback:** A dollar error has different practical importance on small versus large orders. Acknowledge this limitation; changing the primary metric is not required.
- **Status:** Complete
- **Change made:** Added an explanation in Methods, Section 3.5, that RMSE weights the same dollar error equally across differently sized orders. Included a USD 5 error example for USD 25 and USD 100 orders and explained why dollar-based RMSE is retained.
- **Contributor(s):** Jerry Jin (@MasterJJJJ)
- **Evidence:** [Commit b80b431 — ChangeLog added, Owen’s feedback on RMSE addressed](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/b80b431dacf4205ad1d43afea51eb55eacde7fd9).
- **Verification:** Confirmed that Section 3.5 of the [published report](https://ubc-mds-2026-27.github.io/DSCI-522-Predicting-restaurant-net-margin/) explains why a USD 5 prediction error contributes equally to RMSE on USD 25 and USD 100 orders even though its practical impact may differ.

### PEER-02: Clarify the benefit to delivery platforms

- **Feedback source:** Peer review by @owenlin926: [review comment](https://github.com/UBC-MDS-2026-27/data-analysis-review-2026/issues/14#issuecomment-7503529373).
- **Feedback:** Give a concrete reason platforms would use the analysis, or narrow the stated motivation to restaurants. Suggested applications were examples, not requirements.
- **Status:** Complete
- **Change made:** Explained how a delivery platform could identify low-margin promotions and suggest a minimum order value.
- **Contributor(s):** Jerry Jin
- **Evidence:** [Report source](analysis/restaurant-net-margin-prediction.qmd#L97)
- **Verification:** Section 2.2 includes a concrete example and describes how a restaurant could check it.

### PEER-03: Interpret the findings in Discussion

- **Feedback source:** Peer review by @owenlin926: [review comment](https://github.com/UBC-MDS-2026-27/data-analysis-review-2026/issues/14#issuecomment-7503529373).
- **Feedback:** Sections 5.1 and 5.3 should explain what the results reveal, using plots or error metrics. Reporting coefficients is an optional way to strengthen interpretation.
- **Status:** Complete
- **Change made:** Junwen interpreted prediction errors and the order-value and discount relationships. Jerry tied the reported numbers to the underlying data.
- **Contributor(s):** Junwen Zeng, Jerry Jin
- **Evidence:** [Junwen Zeng, b590ad1](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/b590ad1c51e1c9d21a1578fd7c5387cd34a56621), [Jerry Jin, b80b431](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/b80b431dacf4205ad1d43afea51eb55eacde7fd9)
- **Verification:** Sections 5.1 and 5.3 compare regression with the baseline and distinguish correlation from an independent discount effect.

### PEER-04: Complete modularity, tests, and automation

- **Feedback source:** Peer review by @owenlin926: [review comment](https://github.com/UBC-MDS-2026-27/data-analysis-review-2026/issues/14#issuecomment-7503529373).
- **Feedback:** Extract reusable functions, add testthat tests, and automate the pipeline with Make. The reviewer noted that these were expected Milestone 4 additions.
- **Status:** Needs verification
- **Change made:** Junwen extracted and tested the train/test split, Afrah the margin summary and Jerry the scoring function. Jerry added Make automation and file dependencies.
- **Contributor(s):** Junwen Zeng, Afrah Zilani, Jerry Jin
- **Evidence:** [Junwen Zeng, 0461153](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/04611537f213ce00353e9b0f992ede45881aacac), [Afrah Zilani, c1c8994](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/c1c89945b466a8911a4458ad0b09f6103274439b), [Jerry Jin, 216e358](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/216e35821627c44b27ced406aa222be827630553), [Jerry Jin, 65f798e](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/65f798e21857298613998c7537cbf62ccaab76e0), [Jerry Jin, b80b431](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/b80b431dacf4205ad1d43afea51eb55eacde7fd9)
- **Verification:** Confirmed three function files and corresponding tests. A full test run on the merged project remains to be verified.

### PEER-05: Add the Rosenblatt DOI

- **Feedback source:** Peer review by @owenlin926: [review comment](https://github.com/UBC-MDS-2026-27/data-analysis-review-2026/issues/14#issuecomment-7503529373).
- **Feedback:** Include https://doi.org/10.1038/s41467-024-46150-w in the reference.
- **Status:** Complete
- **Change made:** Added the DOI for Rosenblatt et al. (2024) to the BibTeX entry.
- **Contributor(s):** Junwen Zeng
- **Evidence:** [Junwen Zeng, b590ad1](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/b590ad1c51e1c9d21a1578fd7c5387cd34a56621)
- **Verification:** Confirmed that 10.1038/s41467-024-46150-w appears in the bibliography and rendered HTML.

### PEER-06: Simplify reproduction without development credentials

- **Feedback source:** Peer review by @caryling11: [review comment](https://github.com/UBC-MDS-2026-27/data-analysis-review-2026/issues/14#issuecomment-7582225222).
- **Feedback:** The analysis service mounts an SSH public key and Git configuration even for reproduction. Separate development setup from analysis execution, or otherwise remove unnecessary setup requirements.
- **Status:** Done
- **Change made:** Removed the host-specific `~/.ssh/id_ed25519.pub` and `~/.gitconfig` volume mounts from `docker-compose.yml` so only the repository directory (` .:/workspace`) is mounted, allowing anyone to reproduce the analysis without local SSH keys or Git credentials.
- **Contributor(s):** Afrah Zilani (Compose), Jerry Jin (documentation)
- **Evidence:** [bed4fb8](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/bed4fb86fde81bfa1e978d13429d7498694bcff8), [Reproduction instructions](README.md#L68-L72)
- **Verification:** Ran `docker compose run --rm analysis-env make clean` followed by `docker compose run --rm analysis-env make all` without mounting SSH or Git credentials; the full pipeline executed cleanly and regenerated all outputs and `docs/index.html`.

### PEER-07: Use meaningful numerical validation ranges

- **Feedback source:** Peer review by @caryling11: [review comment](https://github.com/UBC-MDS-2026-27/data-analysis-review-2026/issues/14#issuecomment-7582225222).
- **Feedback:** Five predictors share a 0–10,000 range despite differing units. Define justified variable-specific bounds so unrealistic observations, such as a 9,000 km delivery, do not silently pass.
- **Status:** Done
- **Change made:** Replaced the shared `0`–`10000` `pointblank::col_vals_between()` rule in `scripts/02_clean_split_data.R` (Checklist 7) with individual, unit-appropriate bounds for each numeric predictor: `order_value_usd` and `discount_applied_usd` in `[0, 1000]` USD, `delivery_distance_km` in `[0, 100]` km, `estimated_prep_time_min` in `[0, 180]` minutes, and `delivery_fee_usd` in `[0, 100]` USD, plus a `pointblank::col_vals_expr()` check ensuring `discount_applied_usd <= order_value_usd`.
- **Contributor(s):** @afrah15
- **Evidence:** [PR #64](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/pull/64)
- **Verification:** Executed `scripts/02_clean_split_data.R` via `docker compose run --rm analysis-env make all`; all raw observations passed the variable-specific bounds and wrote `data/processed/orders_train.csv` and `data/processed/orders_test.csv` without errors.

### PEER-08: Make validation warnings informative

- **Feedback source:** Peer review by @caryling11: [review comment](https://github.com/UBC-MDS-2026-27/data-analysis-review-2026/issues/14#issuecomment-7582225222).
- **Feedback:** The warning seen during make all does not identify the failed check or variables. Provide enough context to locate and interpret the validation failure.
- **Status:** Done
- **Change made:** Updated Checklists 10 and 11 (`pointblank::specially()` correlation checks) in `scripts/02_clean_split_data.R` to include descriptive `brief` labels and emit explicit `warning()` messages naming the checklist step, script file, offending variable(s), and Pearson correlation coefficient (`r`) whenever `|r| >= 0.95`.
- **Contributor(s):** @afrah15
- **Evidence:** [PR #64](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/pull/64)
- **Verification:** Ran `docker compose run --rm analysis-env make all` and verified that the validation warning now clearly identifies Checklist 10 in `scripts/02_clean_split_data.R`, the specific predictor (`order_value_usd`), and its exact correlation with `estimated_restaurant_net_margin_usd`.
  

### PEER-09: Repair restaurant-price-tier table rendering

- **Feedback source:** Peer review by @PaiHwai22: [review comment](https://github.com/UBC-MDS-2026-27/data-analysis-review-2026/issues/14#issuecomment-7602307208).
- **Feedback:** Dollar signs in price-tier labels render as math and disrupt rows/count alignment. Recode or escape the display labels, then verify Moderate and Premium counts remain correctly aligned.
- **Status:** Complete
- **Change made:** Removed dollar-sign prefixes from displayed price tiers so Quarto does not interpret them as math. The source data retain their original labels.
- **Contributor(s):** Jerry Jin
- **Evidence:** [Jerry Jin, 18bfed4](https://github.com/UBC-MDS-2026-27/DSCI-522-Predicting-restaurant-net-margin/commit/18bfed4f624624132fb10fa23b700a193da732a5)
- **Verification:** The rendered table matches the CSV for Budget (2,773), Moderate (2,775) and Premium / Fine Dining (852).

### PEER-10: Explain unusually high predictive performance near the results

- **Feedback source:** Peer review by @PaiHwai22: [review comment](https://github.com/UBC-MDS-2026-27/data-analysis-review-2026/issues/14#issuecomment-7602307208).
- **Feedback:** Discuss near-perfect R-squared beside the test results and figure, including the possibility of a constructed target. Additional diagnostic modelling was suggested, not mandatory.
- **Status:** Complete
- **Change made:** Discussed how predictors could reproduce a constructed target and why testing against independent accounts matters.
- **Contributor(s):** Jerry Jin
- **Evidence:** [Report source](analysis/restaurant-net-margin-prediction.qmd#L464)
- **Verification:** The explanation follows the test table. Both saved regression R² values round to 0.99.

### PEER-11: Interpret the small ridge penalty and similar scores

- **Feedback source:** Peer review by @PaiHwai22: [review comment](https://github.com/UBC-MDS-2026-27/data-analysis-review-2026/issues/14#issuecomment-7602307208).
- **Feedback:** Explain that the selected penalty is at the bottom of the grid and that ridge gives nearly identical predictions to linear regression. Extending the grid is an optional investigation, not a required claim of improvement.
- **Status:** Complete
- **Change made:** Explained the limited shrinkage at the smallest tested penalty and quantified the difference in test RMSE.
- **Contributor(s):** Jerry Jin
- **Evidence:** [Report source](analysis/restaurant-net-margin-prediction.qmd#L436), [Report source](analysis/restaurant-net-margin-prediction.qmd#L466)
- **Verification:** The saved grid starts at the selected λ of 0.00001. The absolute test RMSE difference rounds to USD 0.00006.


### PC-01: Author affiliations

- **Feedback source:** Peer review by @PaiHwai22: [review comment](https://github.com/UBC-MDS-2026-27/data-analysis-review-2026/issues/14#issuecomment-7602307208).
- **Feedback:** The authors-and-affiliations checkbox was unchecked. Verify that the report provides the authors and their institutional affiliation.
- **Status:** Needs verification
- **Change made:** Added the University of British Columbia affiliation for each author.
- **Contributor(s):** Jerry Jin
- **Evidence:** [Report source](analysis/restaurant-net-margin-prediction.qmd#L3-L8)
- **Verification:** All three author entries have an affiliation. Check the title block after rendering.

### PC-02: Confirm other unchecked criteria are addressed

- **Feedback source:** [Reviews in issue #14](https://github.com/UBC-MDS-2026-27/data-analysis-review-2026/issues/14).
- **Feedback:** @caryling11 left modularity, tests, results, conclusions, and references unchecked; @PaiHwai22 left tests, results, conclusions, and references unchecked. @owenlin926’s unchecked criteria correspond to PEER-01–PEER-05. Link relevant fixes above and record any remaining concerns without assuming all unchecked boxes imply separate defects.
- **Status:** Needs verification
- **Change made:** Cross-checked the review checklist against the functions, tests, results, discussion, and bibliography. See PEER-03 through PEER-05 for individual contributions.
- **Contributor(s):** Junwen Zeng, Afrah Zilani, Jerry Jin
- **Evidence:** [Functions](R/), [Tests](tests/testthat/), [Report source](analysis/restaurant-net-margin-prediction.qmd#L480-L531), [Bibliography](analysis/references.bib)
- **Verification:** Three function files and three corresponding test files are present. Container test results and the final HTML still need review.

Issue #13 is excluded: the instructor explicitly replied that it was posted to
the wrong group. Other project-planning issues are not automatically classified
as TA feedback. Add any further grading feedback here if it was not transcribed
in issues #49–51.
