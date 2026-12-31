# Prepare and validate count data and sample metadata for DESeq2.

prepare_deseq2_inputs <- function(counts, metadata,
                                 gene_id_col = "gene_id",
                                 sample_id_col = "Sample",
                                 condition_col = "Condition",
                                 annotation_cols = "gene_symbol") {
  if (!is.data.frame(counts)) {
    stop("`counts` must be a data frame.", call. = FALSE)
  }
  if (!gene_id_col %in% names(counts)) {
    stop("Count table is missing gene ID column: ", gene_id_col, call. = FALSE)
  }
  gene_ids <- as.character(counts[[gene_id_col]])
  if (!length(gene_ids) || anyNA(gene_ids) || any(!nzchar(trimws(gene_ids)))) {
    stop("Gene identifiers must be non-empty.", call. = FALSE)
  }
  if (anyDuplicated(gene_ids)) {
    stop("Gene identifiers must be unique before DESeq2 analysis.", call. = FALSE)
  }

  if (!is.data.frame(metadata)) {
    stop("`metadata` must be a data frame.", call. = FALSE)
  }
  if (!sample_id_col %in% names(metadata)) {
    stop("Metadata is missing sample ID column: ", sample_id_col, call. = FALSE)
  }
  annotation_cols <- intersect(annotation_cols, names(counts))
  sample_columns <- setdiff(names(counts), c(gene_id_col, annotation_cols))
  validate_sample_metadata(
    metadata,
    count_samples = sample_columns,
    sample_id_col = sample_id_col,
    condition_col = condition_col
  )

  sample_ids <- as.character(metadata[[sample_id_col]])
  count_matrix <- as.matrix(counts[, sample_ids, drop = FALSE])
  suppressWarnings(storage.mode(count_matrix) <- "numeric")
  if (anyNA(count_matrix) || any(!is.finite(count_matrix))) {
    stop("Sample count columns must contain only finite numeric values.", call. = FALSE)
  }
  if (any(count_matrix < 0)) {
    stop("Raw counts must be non-negative.", call. = FALSE)
  }
  if (any(count_matrix != floor(count_matrix))) {
    stop("DESeq2 requires unnormalised integer counts; TPM/FPKM values are not valid input.",
         call. = FALSE)
  }
  storage.mode(count_matrix) <- "integer"
  rownames(count_matrix) <- gene_ids
  colnames(count_matrix) <- sample_ids

  validate_count_matrix(count_matrix)
  metadata <- metadata[match(sample_ids, metadata[[sample_id_col]]), , drop = FALSE]
  rownames(metadata) <- metadata[[sample_id_col]]
  metadata[[condition_col]] <- droplevels(factor(metadata[[condition_col]]))
  if (nlevels(metadata[[condition_col]]) < 2L) {
    stop("At least two experimental conditions are required.", call. = FALSE)
  }

  list(count_matrix = count_matrix, metadata = metadata)
}
