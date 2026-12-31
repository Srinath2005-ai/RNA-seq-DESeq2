# Data provenance and rights register

This file records the data sources identifiable from the repository at the time of review. It is not a legal opinion or a substitute for checking the source terms before redistribution.

| Repository file | Source indicated by filename/content | Data type | Role |
|---|---|---|---|
| `data/raw_counts/GSE336901_Fig3_FFPE_raw_counts_matrix_GEO.csv` | GEO GSE336901 | Submitter-provided gene-level raw counts | DESeq2 input |
| `data/processed/raw_counts_clean.csv` | Derived from the GSE336901 matrix | Cleaned integer count matrix | DESeq2 input |
| `config/deseq2_metadata.csv` | GEO sample descriptions for GSE336901 | Ten sample labels and response groups | DESeq2 design |
| `data/raw/GSE267442_all-TPM.txt` | GEO GSE267442 | TPM expression matrix | Separate exploratory analysis |
| `config/sample_metadata.csv` | Project-curated sample labels | Metadata for the separate expression input | Exploratory analysis |

## GSE336901

NCBI GEO describes GSE336901 as bulk RNA-seq profiling of FFPE breast-tumour samples comparing treatment-sensitive and treatment-resistant cases. The study contains ten samples, five per group, and reports that a gene-level raw-count matrix is supplied as processed data.

- GEO record: https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE336901
- BioProject: PRJNA1483549
- Organism: *Homo sapiens*
- Reference assembly reported on sample records: GRCh38

## GSE267442

The repository contains a TPM matrix named for GSE267442. TPM is normalised expression, not raw integer counts. Confirm the accession metadata, sample identities and source terms before using this matrix or its outputs in a separate analysis.

## Rights and provenance checks still required

- Confirm the source terms and attribution requirements for every downloaded dataset.
- Confirm whether all original scripts were authored by the repository owner or include copied third-party material.
- Identify the licence terms of any reused code, figures, annotations and generated assets.
- Keep third-party data rights separate from the licence granted to original code.
- Do not claim exclusive ownership or offer third-party GEO data for licensing without confirming the rights.

Public GEO access does not, by itself, establish that every downstream commercial use or redistribution is unrestricted.
