# rep-10.1371-journal.pone.0278337

Yaml-mapped replication of:

> Geissler, Hartmann, Humphreys, Klüver, and Giesecke (2022). *Public support for global vaccine sharing in the COVID-19 pandemic: Evidence from Germany.* PLOS ONE. [doi:10.1371/journal.pone.0278337](https://doi.org/10.1371/journal.pone.0278337)

Source analysis repository: [wzb-ipi/vaccine_solidarity](https://github.com/wzb-ipi/vaccine_solidarity)

This study remains an R package. The contract is the root `replication.yml`. Analysis files live in `R/` and `data/`; yaml names those paths. Display uses baked files in `outputs/`.

## Run

From this study folder:

```r
library(replicateEverything)
run_replication("local", "fig_1")
```

The same functions can also be called from the installed package:

```r
library(rep1371journalpone0278337)
make_figure_1()
make_table_1()
```

## Layout

```
rep-10.1371-journal.pone.0278337/
  replication.yml          # contract: points at R/, data/*.rda, outputs/
  DESCRIPTION              # R package metadata
  data/                    # wave4_conjoint, wave2_survey, vignette_labels (.rda)
  data-raw/                # CSV sources + build script
  R/                       # analysis source named by yaml
  outputs/                 # baked Display products
  vignettes/               # replication vignette
  tests/                   # package tests
```

## Bake

```r
replicateEverything::build_study_outputs(".", install_deps = TRUE)
```

## Replication vignette

The analysis narrative is in `vignettes/vaccine-solidarity-replication.qmd`. Render locally:

```bash
quarto render vignettes/vaccine-solidarity-replication.qmd
```

## Data

Package data are built from CSV sources in `data-raw/`:

```bash
Rscript data-raw/build_package_data.R
```

To rebuild from the raw survey export (requires `combined.csv` from vaccine_solidarity):

```r
prep_data("path/to/combined.csv")
```

## Tests

```r
devtools::test()
```
