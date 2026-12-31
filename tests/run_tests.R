# Dependency-free unit tests for the repository's input-validation layer.
# Run from the repository root: Rscript tests/run_tests.R

source(file.path("R", "input_validation.R"))
source(file.path("R", "prepare_deseq2_inputs.R"))

passed <- 0L
failed <- character()

check <- function(description, expression) {
  ok <- tryCatch({
    force(expression)
    TRUE
  }, error = function(e) {
    failed <<- c(failed, paste0(description, ": ", conditionMessage(e)))
    FALSE
  })
  if (ok) {
    passed <<- passed + 1L
    cat("PASS:", description, "\n")
  } else {
    cat("FAIL:", tail(failed, 1L), "\n")
  }
}

expect_error <- function(expression, pattern) {
  error <- tryCatch({
    force(expression)
    NULL
  }, error = identity)
  if (is.null(error)) stop("Expected an error matching: ", pattern)
  if (!grepl(pattern, conditionMessage(error), ignore.case = TRUE)) {
    stop("Unexpected error: ", conditionMessage(error))
  }
  invisible(TRUE)
}

check("valid count matrix passes", {
  x <- matrix(c(10, 20, 5, 8), nrow = 2,
              dimnames = list(c("geneA", "geneB"), c("S1", "S2")))
  validate_count_matrix(x)
})

check("count matrix rejects duplicate gene IDs", {
  x <- matrix(1:4, nrow = 2,
              dimnames = list(c("geneA", "geneA"), c("S1", "S2")))
  expect_error(validate_count_matrix(x), "unique")
})

check("count matrix rejects missing values", {
  x <- matrix(c(1, NA_real_), nrow = 1,
              dimnames = list("geneA", c("S1", "S2")))
  expect_error(validate_count_matrix(x), "missing or non-finite")
})

check("metadata rejects duplicate samples", {
  m <- data.frame(sample_id = c("S1", "S1"),
                  condition = c("control", "treated"))
  expect_error(validate_sample_metadata(m, c("S1", "S2")), "unique")
})

check("metadata rejects sample mismatch", {
  m <- data.frame(sample_id = c("S1", "S3"),
                  condition = c("control", "treated"))
  expect_error(validate_sample_metadata(m, c("S1", "S2")), "missing metadata|unknown samples")
})

check("DESeq2 input preparation reorders samples to metadata", {
  counts <- data.frame(gene_id = c("g1", "g2"), gene_symbol = c("A", "B"),
                       S2 = c(8, 4), S1 = c(5, 9), check.names = FALSE)
  metadata <- data.frame(Sample = c("S1", "S2"),
                         Condition = c("control", "treated"))
  prepared <- prepare_deseq2_inputs(counts, metadata)
  stopifnot(identical(colnames(prepared$count_matrix), c("S1", "S2")))
  stopifnot(identical(rownames(prepared$count_matrix), c("g1", "g2")))
  stopifnot(identical(rownames(prepared$metadata), c("S1", "S2")))
  stopifnot(typeof(prepared$count_matrix) == "integer")
})

check("DESeq2 input preparation rejects fractional TPM-like values", {
  counts <- data.frame(gene_id = "g1", S1 = 1.5, S2 = 2)
  metadata <- data.frame(Sample = c("S1", "S2"),
                         Condition = c("control", "treated"))
  expect_error(prepare_deseq2_inputs(counts, metadata), "integer counts")
})

check("DESeq2 input preparation rejects negative counts", {
  counts <- data.frame(gene_id = "g1", S1 = -1, S2 = 2)
  metadata <- data.frame(Sample = c("S1", "S2"),
                         Condition = c("control", "treated"))
  expect_error(prepare_deseq2_inputs(counts, metadata), "non-negative")
})

cat("\nUnit tests:", passed, "passed;", length(failed), "failed.\n")
if (length(failed)) quit(status = 1L)
