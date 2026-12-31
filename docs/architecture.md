# Architecture and execution model

## Current structure

The repository is a research-analysis workspace, not yet a packaged R application or fully orchestrated workflow.

| Layer | Location | Responsibility | Current state |
|---|---|---|---|
| Input data | `data/`, `config/` | Count matrices and sample metadata | Two distinct datasets are present; do not mix them |
| Validation | `R/input_validation.R`, `R/prepare_deseq2_inputs.R` | Validate counts, IDs, sample alignment and conditions | Reusable functions with unit tests |
| Entry points | `scripts/` | Validate project data or run DESeq2 | DESeq2 runner exists; requires DESeq2 installed |
| Exploratory analysis | `r/` | QC, visualisation, enrichment and biomarker exploration | Some scripts depend on interactive objects and manual execution order |
| Outputs | `results/`, `figures/` | Tables, plots and reports | Stored outputs exist; full regeneration is not yet automated |
| CI | `.github/workflows/` | Run tests and input validation | GitHub Actions workflow |

## DESeq2 data flow

1. Read `data/processed/raw_counts_clean.csv` and `config/deseq2_metadata.csv`.
2. Check unique gene IDs, numeric finite non-negative integer counts, unique sample IDs and exact agreement between count columns and metadata.
3. Reorder count columns to match metadata row order.
4. Construct a `DESeqDataSet` with design `~ Condition`.
5. Run DESeq2 and save the result table and fitted dataset.

## Important boundaries

- The GSE336901 count matrix is the input to the DESeq2 branch.
- The GSE267442 file is a TPM matrix for exploratory expression analysis. It is not a DESeq2 raw-count input.
- Enrichment scripts consume differential-expression outputs and require their own explicit, tested input/output contracts before being considered part of an automated pipeline.
- Files in `results/` and `figures/` are outputs, not proof that the current scripts can regenerate them from a clean checkout.

## Planned engineering work

1. Convert each downstream analysis into a function with explicit inputs and outputs.
2. Add small synthetic fixtures and unit tests for filtering, annotation, enrichment preparation and plotting.
3. Replace interactive object dependencies with saved, documented intermediate files.
4. Add a single workflow orchestrator only after each stage has deterministic inputs and outputs.
5. Pin R and Bioconductor package versions using a generated `renv.lock`.
