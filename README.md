# Clinical trial analysis pipeline (CDISC pilot study)

![tests](https://github.com/Namrata-Gogineni/clinical-trial-pipeline/actions/workflows/ci.yml/badge.svg)

A reproducible R pipeline that turns CDISC SDTM data from the public CDISC pilot study into analysis-ready ADaM datasets, then into summary tables and figures of the kind used in early-phase clinical trial reporting.

The data come from the [`pharmaversesdtm`](https://pharmaverse.github.io/pharmaversesdtm/) package, so no confidential data are used.

## What it does

- **ADSL** (subject-level dataset): treatment, demographics, age groups and the safety population flag. *Done.*
- **ADAE** (adverse events) and **ADLB** (laboratory results). *In progress.*
- **Tables and figures:** demographics, adverse events by body system, lab shift tables and lab values over time. *Planned.*
- **Independent QC:** one table re-programmed in Python to confirm the numbers match. *Planned.*

## Engineering practices

- **Unit tests** with `testthat`, including edge cases such as age boundaries and duplicate subjects
- **Continuous integration:** GitHub Actions runs the tests and rebuilds ADSL on every push
- **Docker** image for a fully reproducible environment
- **Derivation spec** documenting every variable: [`docs/adsl_spec.md`](docs/adsl_spec.md)

## Project structure

```
R/          reusable derivation functions
scripts/    pipeline steps, run in order
tests/      unit tests
docs/       derivation specs
outputs/    generated datasets (not committed)
```

## How to run

In R, from the project root:

```r
install.packages(c("dplyr", "testthat", "pharmaversesdtm"))
testthat::test_dir("tests/testthat")
source("scripts/01_build_adsl.R")
```

Or with Docker:

```bash
docker build -t clinical-trial-pipeline .
docker run --rm clinical-trial-pipeline
```

## Roadmap

1. Rebuild ADSL with `admiral` and add treatment dates from EX
2. Add ADAE and ADLB
3. Tables with `rtables` and figures with `ggplot2`
4. Python double-programming check
5. Interactive review app with `teal`
