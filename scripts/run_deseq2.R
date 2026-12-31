#!/usr/bin/env Rscript
# Reproducible DESeq2 entry point. Run from the repository root:
# Rscript scripts/run_deseq2.R

args <- commandArgs(trailingOnly = TRUE)
project_root <- if (length(args)) args[[1]] else getwd()
if (!file.exists(file.path(project_root, "R", "input_validation.R"))) {
  stop("Project root not found. Run from the repository root or pass its path.")
}
setwd(normalizePath(project_root))

required_packages <- c("DESeq2")
missing <- required_packages[!vapply(required_packages, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing)) {
  stop("Install required Bioconductor package(s) first: ", paste(missing, collapse = ", "))
}

source(file.path("R", "input_validation.R"))
source(file.path("R", "prepare_deseq2_inputs.R"))

count_path <- file.path("data", "processed", "raw_counts_clean.csv")
metadata_path <- file.path("config", "deseq2_metadata.csv")
if (!file.exists(count_path)) stop("Count file not found: ", count_path)
if (!file.exists(metadata_path)) stop("Metadata file not found: ", metadata_path)

counts <- read.csv(count_path, check.names = FALSE, stringsAsFactors = FALSE)
metadata <- read.csv(metadata_path, check.names = FALSE, stringsAsFactors = FALSE)
prepared <- prepare_deseq2_inputs(counts, metadata)

dds <- DESeq2::DESeqDataSetFromMatrix(
  countData = prepared$count_matrix,
  colData = prepared$metadata,
  design = stats::as.formula("~ Condition")
)
dds <- DESeq2::DESeq(dds)
res <- DESeq2::results(dds, contrast = c("Condition", levels(prepared$metadata$Condition)[2],
                                         levels(prepared$metadata$Condition)[1]))
dir.create("results", showWarnings = FALSE, recursive = TRUE)
utils::write.csv(as.data.frame(res), file.path("results", "deseq2_results.csv"))
saveRDS(dds, file.path("results", "deseq2_dataset.rds"))
message("DESeq2 completed. Results: results/deseq2_results.csv")
