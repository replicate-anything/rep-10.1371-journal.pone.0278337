# rep-10.1371-journal.pone.0278337

Replication study (yaml-mapped; analysis files live in `R/` and `data/`) for:

> Geissler, Hartmann, Humphreys, Klüver, and Giesecke (2022). *Public support for global vaccine sharing in the COVID-19 pandemic: Evidence from Germany.* PLOS ONE. [doi:10.1371/journal.pone.0278337](https://doi.org/10.1371/journal.pone.0278337)

Source analysis repository: [wzb-ipi/vaccine_solidarity](https://github.com/wzb-ipi/vaccine_solidarity)

## Run

From this study folder. Display uses baked files in `outputs/` (for example `outputs/fig_1.png`). Yaml maps analysis files in `R/` and `data/*.rda`:

```r
library(replicateEverything)
run_replication("local", "fig_1")
```

## Layout

```
rep-10.1371-journal.pone.0278337/
  replication.yml          # contract: points at R/, data/*.rda, outputs/
  data/                    # wave4_conjoint, wave2_survey, vignette_labels (.rda)
  data-raw/                # CSV sources + build/sync scripts
  R/                       # analysis source named by yaml (edit these files)
  outputs/                 # baked Display products (canonical default)
    helpers.R              # shared helpers
    prep_data.R            # rebuild analysis data from combined.csv
    prep_data_tab_2.R      # conjoint reshape for Table 2
    make_figure_*.R        # figure builders
    make_table_*.R         # table builders
    format_outputs.R       # display formatters
    build_report.R         # write inst/report/artifacts/*
  inst/
    replication.yml        # installed copy (do not edit by hand)
    replication_code/      # installed copies of make_*/prep_*/format_outputs.R
    report/artifacts/        # precomputed outputs for Shiny Display
```

### R/ vs inst/replication_code/

`R/` is the **only place to edit** analysis code. Files under `inst/replication_code/` are **generated copies** so `replicateEverything::get_code()` can show source after `R CMD INSTALL` (installed packages do not ship `R/`). Regenerate with:

```bash
Rscript data-raw/sync_replication_code.R
```

Run this after changing any `make_*`, `prep_data*`, or `format_outputs.R`, and before release. A test checks the copies stay in sync.

`inst/replication.yml` is synced the same way from the package-root `replication.yml`.

## Package install (optional)

The same study also installs as an R package. Live Display still uses `outputs/` after a bake; `inst/report/artifacts/` is a package-install copy.

```r
# from monorepo root
devtools::install("rep-10.1371-journal.pone.0278337")

library(rep1371journalpone0278337)
make_figure_1()
make_table_1()

library(replicateEverything)
run_replication("10.1371/journal.pone.0278337", "fig_1")
get_code("10.1371/journal.pone.0278337", "fig_1")
```

## Bake

```r
replicateEverything::build_study_outputs(".", install_deps = TRUE)
```

`build_report()` writes the package-install copy under `inst/report/artifacts/` for release / CI.

### Replication vignette (Quarto)

The main analysis is in `vignettes/vaccine-solidarity-replication.qmd` (mirrors
`vaccine_solidarity/analysis.Rmd` using one `make_*` script per figure/table).
Render locally:

```bash
quarto render vignettes/vaccine-solidarity-replication.qmd
```

For a full HTML site including the vignette, run `pkgdown::build_site()`. Tables
and figures run live in the vignette (~10 seconds total). Bake `outputs/` with
`build_study_outputs(".")`. Run `build_report()` separately only if you need the
package-install copy under `inst/report/artifacts/`.

## Data

Package data are built from CSV sources in `data-raw/`:

```bash
Rscript data-raw/build_package_data.R
Rscript data-raw/sync_replication_code.R
```

To rebuild from raw survey export (requires `combined.csv` from vaccine_solidarity):

```r
prep_data("path/to/combined.csv")
```

## Tests

```r
devtools::test("rep-10.1371-journal.pone.0278337")
```

## Registry integration

See `INTEGRATION.md`. Registry stub YAML uses:

- `paper.package_folder` — sibling folder name for local/monorepo use
- `paper.package_repo` — GitHub slug for online install once published
