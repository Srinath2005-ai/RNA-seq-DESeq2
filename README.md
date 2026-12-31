# RNA-seq differential expression analysis with DESeq2

An R/Bioconductor project for exploring bulk RNA-seq count data, differential expression, and downstream functional interpretation.

> **Project status:** research/learning repository. The analysis scripts and result artefacts represent work in progress; this repository is not yet a fully automated, clean-install, end-to-end pipeline. The validation tests cover the input-validation layer, not every biological result.

## What is in this repository

- Count-table and sample-metadata validation.
- DESeq2 differential expression workflow for the treatment-sensitive versus treatment-resistant FFPE breast-tumour dataset.
- Exploratory PCA, volcano-plot and heatmap scripts.
- Exploratory biomarker ranking, GO, KEGG, GSEA and STRING outputs.
- A separate TPM expression dataset and metadata used in exploratory work.

The scripts under `r/` include exploratory notebooks/scripts and should be read in the documented order only where their inputs and object dependencies are satisfied. Some scripts still depend on objects created interactively in an R session; they are not all standalone entry points.

## Repository layout

```text
R/                         reusable input-validation functions
r/                         analysis scripts (some exploratory/session-dependent)
scripts/                   command-line validation and DESeq2 entry points
tests/                     dependency-free validation tests
config/                    sample metadata and configuration
data/raw_counts/           submitted raw-count matrix
data/processed/            cleaned count matrix
data/raw/                  additional expression input
results/                   tabular analysis outputs and reports
figures/                   generated figures
docs/                      methods, architecture and provenance notes
.github/workflows/         continuous-integration workflow
```

## Dataset and experimental design

The DESeq2 count-matrix workflow uses GEO series [GSE336901](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE336901), a human bulk RNA-seq study of FFPE breast-tumour samples comparing treatment-sensitive and treatment-resistant cases. GEO describes ten samples: five sensitive and five resistant. The repository's DESeq2 metadata contains these ten samples.

A second input, `data/raw/GSE267442_all-TPM.txt`, is a TPM expression matrix. TPM values are normalised expression measurements and **must not** be passed to DESeq2 as raw counts. Keep the two data sources and their metadata separate. See [data provenance](docs/data_provenance.md).

## Quick start: validate inputs

Requirements: R (base/recommended packages only for validation).

```bash
Rscript tests/run_tests.R
Rscript scripts/validate_project_inputs.R
```

The first command runs unit tests for validation logic. The second checks the committed processed count matrix against `config/deseq2_metadata.csv` and reports dimensions and condition labels.

## Run differential expression

Install DESeq2 in R through Bioconductor:

```r
if (!requireNamespace("BiocManager", quietly = TRUE)) {
  install.packages("BiocManager")
}
BiocManager::install("DESeq2")
```

From the repository root:

```bash
Rscript scripts/run_deseq2.R
```

This command validates the count matrix and metadata, creates the DESeq2 dataset, runs the model, and writes `results/deseq2_results.csv` and `results/deseq2_dataset.rds`.

The default contrast follows the factor-level order in the metadata: the second level is compared with the first. Check the factor levels and the resulting log2-fold-change direction before interpreting results.

## Statistical interpretation

- DESeq2 requires unnormalised integer gene counts. Do not use TPM, FPKM or already-normalised values as input to the negative-binomial count model.
- Review sample-level QC, library sizes, dispersion estimates, PCA and potential confounding before interpreting differential expression.
- Adjusted p-values control multiple testing; state the thresholds used for each result.
- Enrichment and biomarker analyses are exploratory and require independent validation. A gene selected by fold change or adjusted p-value is a candidate, not a validated clinical biomarker.
- With five samples per group, estimates and pathway findings should be interpreted cautiously. The small sample size limits power and generalisability.

## Quality checks and CI

GitHub Actions runs dependency-free unit tests and validates the committed count matrix and metadata on pushes and pull requests. These checks verify input handling only; they do not reproduce every enrichment analysis or independently validate the stored result files.

See [architecture](docs/architecture.md), [methods and limitations](docs/methodology.md), [development guide](CONTRIBUTING.md), and [security policy](SECURITY.md).

## Dependencies

The Conda `environment.yml` currently describes command-line sequencing utilities and Python tools; it is **not** a complete lockfile for the R/Bioconductor analyses. R package versions have not yet been pinned in a verified `renv.lock`. Do not treat the current environment file as a complete reproducibility specification.

## Data, code and licensing

The GEO datasets are third-party research data. Their access and reuse conditions are separate from the licence status of this repository's original code. The repository currently has no populated software licence file; no permission to reuse or redistribute the code should be inferred from the README. Dataset provenance and rights require review before commercial redistribution or licensing.

Aribase states that its repository score is a static assessment and does not execute or build the submitted code. A high score or licensing outcome is not guaranteed by CI passing. See [Aribase's assessment page](https://aribase.com/score).

## Citation

For the DESeq2 method, cite:

Love MI, Huber W, Anders S. Moderated estimation of fold change and dispersion for RNA-seq data with DESeq2. *Genome Biology*. 2014;15:550. https://doi.org/10.1186/s13059-014-0550-8

Cite GEO accession GSE336901 when using that dataset. Cite all additional databases and packages used in a specific analysis.
