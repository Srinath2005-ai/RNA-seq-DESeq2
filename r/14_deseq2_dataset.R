# Prepare and validate the DESeq2 dataset.
# Run from the repository root after preparing data/processed/raw_counts_clean.csv.

source(file.path("R", "input_validation.R"))
source(file.path("R", "prepare_deseq2_inputs.R"))

count_path <- file.path("data", "processed", "raw_counts_clean.csv")
metadata_path <- file.path("config", "deseq2_metadata.csv")
if (!file.exists(count_path)) stop("Count file not found: ", count_path)
if (!file.exists(metadata_path)) stop("Metadata file not found: ", metadata_path)

counts <- read.csv(count_path, check.names = FALSE, stringsAsFactors = FALSE)
metadata <- read.csv(metadata_path, check.names = FALSE, stringsAsFactors = FALSE)
prepared <- prepare_deseq2_inputs(counts, metadata)

if (!requireNamespace("DESeq2", quietly = TRUE)) {
  stop("DESeq2 is missing. Install it through BiocManager before running this script.")
}

dds <- DESeq2::DESeqDataSetFromMatrix(
  countData = prepared$count_matrix,
  colData = prepared$metadata,
  design = ~ Condition
)

dir.create("results", showWarnings = FALSE, recursive = TRUE)
saveRDS(dds, file.path("results", "deseq2_dataset.rds"))
message("Validated DESeq2 dataset saved to results/deseq2_dataset.rds")
