#!/usr/bin/env Rscript
# Validate repository data without running the full DESeq2 model.

source(file.path("R", "input_validation.R"))
source(file.path("R", "prepare_deseq2_inputs.R"))

count_path <- file.path("data", "processed", "raw_counts_clean.csv")
metadata_path <- file.path("config", "deseq2_metadata.csv")
if (!file.exists(count_path)) stop("Missing input count file: ", count_path)
if (!file.exists(metadata_path)) stop("Missing sample metadata: ", metadata_path)

counts <- read.csv(count_path, check.names = FALSE, stringsAsFactors = FALSE)
metadata <- read.csv(metadata_path, check.names = FALSE, stringsAsFactors = FALSE)
prepared <- prepare_deseq2_inputs(counts, metadata)

cat("Input validation passed.\n")
cat("Genes:", nrow(prepared$count_matrix), "\n")
cat("Samples:", ncol(prepared$count_matrix), "\n")
cat("Conditions:", paste(levels(prepared$metadata$Condition), collapse = ", "), "\n")
