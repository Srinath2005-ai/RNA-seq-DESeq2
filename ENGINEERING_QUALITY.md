# Engineering quality upgrade

## Scope

This change adds a small, independently testable R validation layer and continuous
integration checks. It does not replace or claim to have refactored the existing
exploratory analysis scripts.

## New validation functions

- `validate_count_matrix()` checks dimensions, gene and sample identifiers,
  numeric values, missing/non-finite values, and negative counts.
- `validate_sample_metadata()` checks required columns, unique sample IDs,
  non-empty experimental conditions, and exact agreement with count-matrix samples.

## Run tests locally

From the repository root, install testthat if necessary and run:

```r
install.packages("testthat")
source("R/input_validation.R")
testthat::test_dir("tests/testthat")
```

Or run:

```bash
Rscript tests/testthat.R
```

## Continuous integration

GitHub Actions runs the validation tests on pushes to the main branch and
engineering branches, pull requests targeting main, and manual workflow runs.

## Dependency reproducibility

The repository's existing environment file is not a complete R dependency lock.
Before claiming fully reproducible R environments, initialise and commit an
`renv.lock` generated from the actual working R environment:

```r
install.packages("renv")
renv::init()
renv::snapshot()
```

Review the lockfile before committing it, particularly Bioconductor package
versions and the R version.

## Remaining work before a strong software-quality claim

- Integrate the validators into the existing analysis entry points.
- Add tests for each analysis function using small synthetic fixtures.
- Record exact R and Bioconductor dependency versions with renv.
- Add a clean-install integration test and an end-to-end run on a small,
  redistributable example dataset.
- Audit dataset and dependency licences before any commercial licensing review.

Passing these tests demonstrates only that the added validation layer behaves
as expected. It does not validate all scientific results or guarantee a third-party
assessment score or licensing offer.
