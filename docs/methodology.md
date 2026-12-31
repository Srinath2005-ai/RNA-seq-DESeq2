# Methods and scientific limitations

## Differential expression dataset

The DESeq2 analysis uses the GSE336901 gene-level count matrix and the ten-sample metadata table in `config/deseq2_metadata.csv`. GEO describes five treatment-sensitive and five treatment-resistant FFPE breast-tumour samples.

The model implemented by the current runner is `~ Condition`. The script uses the factor-level order in the metadata to set the reported contrast. Verify the contrast direction in the output before assigning biological meaning to positive or negative log2 fold changes.

## Input requirements

DESeq2's negative-binomial model requires unnormalised integer counts. The validation layer rejects missing, non-finite, negative and fractional count values, duplicate gene identifiers, missing sample columns and metadata/count mismatches.

The separate GSE267442 file is labelled as TPM. It must not be used as the raw count matrix for DESeq2.

## Thresholds and downstream analyses

Exploratory scripts use thresholds such as adjusted p-value below 0.05 and absolute log2 fold change above 1 in some analyses. Thresholds should be reported alongside every result and applied consistently. GSEA should use a complete ranked gene list and a documented ranking statistic; over-representation analysis should define its gene universe.

## Limitations

- Five biological samples per group provide limited statistical power.
- No covariate-adjusted model is implemented in the current DESeq2 entry point.
- Batch effects, clinical confounders and sample-level outliers need explicit review.
- Some downstream scripts rely on objects created in earlier interactive sessions.
- Stored enrichment and STRING outputs have not been regenerated and verified by CI.
- Biomarker labels are exploratory candidates and are not clinical validation.
- No independent cohort validation is included in this repository's automated workflow.

Do not interpret pathway enrichment as proof of mechanism or clinical utility.
