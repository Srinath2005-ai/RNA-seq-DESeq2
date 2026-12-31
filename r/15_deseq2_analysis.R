# Run the DESeq2 differential expression model.
# Run r/14_deseq2_dataset.R first, or use scripts/run_deseq2.R.

dataset_path <- file.path("results", "deseq2_dataset.rds")
if (!file.exists(dataset_path)) {
  stop("Missing ", dataset_path, ". Run r/14_deseq2_dataset.R first.")
}
if (!requireNamespace("DESeq2", quietly = TRUE)) {
  stop("DESeq2 is missing. Install it through BiocManager before running this script.")
}

dds <- readRDS(dataset_path)
dds <- DESeq2::DESeq(dds)
results_dds <- DESeq2::results(dds)

dir.create("results", showWarnings = FALSE, recursive = TRUE)
utils::write.csv(
  as.data.frame(results_dds),
  file.path("results", "deseq2_results.csv"),
  row.names = TRUE
)
saveRDS(dds, dataset_path)
message("Differential expression results saved to results/deseq2_results.csv")
