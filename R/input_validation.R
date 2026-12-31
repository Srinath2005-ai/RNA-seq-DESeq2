#' Validate an RNA-seq count matrix
#'
#' Checks that the matrix has unique gene identifiers, unique sample names,
#' finite non-negative numeric counts, and at least one gene and sample.
#' @param counts A matrix or data frame with genes in rows and samples in columns.
#' @return The validated count matrix, invisibly.
#' @export
validate_count_matrix <- function(counts) {
  if (!is.matrix(counts) && !is.data.frame(counts)) {
    stop("`counts` must be a matrix or data frame.", call. = FALSE)
  }
  if (nrow(counts) < 1L || ncol(counts) < 1L) {
    stop("`counts` must contain at least one gene and one sample.", call. = FALSE)
  }
  if (is.null(rownames(counts)) || anyNA(rownames(counts)) ||
      any(!nzchar(trimws(rownames(counts))))) {
    stop("Count matrix must have non-empty gene identifiers as row names.", call. = FALSE)
  }
  if (anyDuplicated(rownames(counts))) {
    stop("Gene identifiers must be unique.", call. = FALSE)
  }
  if (is.null(colnames(counts)) || anyNA(colnames(counts)) ||
      any(!nzchar(trimws(colnames(counts))))) {
    stop("Count matrix must have non-empty sample names as column names.", call. = FALSE)
  }
  if (anyDuplicated(colnames(counts))) {
    stop("Sample names must be unique.", call. = FALSE)
  }
  numeric_columns <- vapply(counts, is.numeric, logical(1))
  if (!all(numeric_columns)) {
    stop("All count matrix columns must be numeric.", call. = FALSE)
  }
  values <- as.matrix(counts)
  if (anyNA(values) || any(!is.finite(values))) {
    stop("Counts must not contain missing or non-finite values.", call. = FALSE)
  }
  if (any(values < 0)) {
    stop("Counts must be non-negative.", call. = FALSE)
  }
  invisible(counts)
}

#' Validate RNA-seq sample metadata against count matrix samples
#'
#' @param metadata A data frame containing sample identifiers and conditions.
#' @param count_samples Character vector of sample names in the count matrix.
#' @param sample_id_col Column containing sample identifiers.
#' @param condition_col Column containing experimental conditions.
#' @return The validated metadata, invisibly.
#' @export
validate_sample_metadata <- function(metadata, count_samples,
                                     sample_id_col = "sample_id",
                                     condition_col = "condition") {
  if (!is.data.frame(metadata)) {
    stop("`metadata` must be a data frame.", call. = FALSE)
  }
  required <- c(sample_id_col, condition_col)
  missing_columns <- setdiff(required, names(metadata))
  if (length(missing_columns)) {
    stop("Metadata is missing required column(s): ",
         paste(missing_columns, collapse = ", "), call. = FALSE)
  }
  ids <- as.character(metadata[[sample_id_col]])
  conditions <- as.character(metadata[[condition_col]])
  if (!length(ids) || anyNA(ids) || any(!nzchar(trimws(ids)))) {
    stop("Sample identifiers must be present and non-empty.", call. = FALSE)
  }
  if (anyDuplicated(ids)) {
    stop("Sample identifiers in metadata must be unique.", call. = FALSE)
  }
  if (anyNA(conditions) || any(!nzchar(trimws(conditions)))) {
    stop("Experimental conditions must be present and non-empty.", call. = FALSE)
  }
  if (anyDuplicated(count_samples)) {
    stop("`count_samples` must contain unique sample names.", call. = FALSE)
  }
  missing_samples <- setdiff(count_samples, ids)
  extra_samples <- setdiff(ids, count_samples)
  if (length(missing_samples) || length(extra_samples)) {
    details <- c(
      if (length(missing_samples)) paste0("missing metadata for: ", paste(missing_samples, collapse = ", ")),
      if (length(extra_samples)) paste0("metadata contains unknown samples: ", paste(extra_samples, collapse = ", "))
    )
    stop(paste(details, collapse = "; "), call. = FALSE)
  }
  invisible(metadata)
}
