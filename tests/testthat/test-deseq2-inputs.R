testthat::test_that("DESeq2 input preparation aligns metadata and counts", {
  counts <- data.frame(
    gene_id = c("g1", "g2"),
    gene_symbol = c("A", "B"),
    S2 = c(8, 4),
    S1 = c(5, 9),
    check.names = FALSE
  )
  metadata <- data.frame(
    Sample = c("S1", "S2"),
    Condition = c("control", "treated")
  )
  prepared <- prepare_deseq2_inputs(counts, metadata)
  testthat::expect_identical(colnames(prepared$count_matrix), c("S1", "S2"))
  testthat::expect_identical(rownames(prepared$count_matrix), c("g1", "g2"))
  testthat::expect_identical(rownames(prepared$metadata), c("S1", "S2"))
  testthat::expect_type(prepared$count_matrix, "integer")
})

testthat::test_that("DESeq2 input preparation rejects TPM-like and malformed inputs", {
  metadata <- data.frame(
    Sample = c("S1", "S2"),
    Condition = c("control", "treated")
  )
  fractional <- data.frame(gene_id = "g1", S1 = 1.5, S2 = 2)
  testthat::expect_error(prepare_deseq2_inputs(fractional, metadata), "integer counts")
  negative <- data.frame(gene_id = "g1", S1 = -1, S2 = 2)
  testthat::expect_error(prepare_deseq2_inputs(negative, metadata), "non-negative")
  duplicate <- data.frame(gene_id = c("g1", "g1"), S1 = c(1, 2), S2 = c(2, 3))
  testthat::expect_error(prepare_deseq2_inputs(duplicate, metadata), "unique")
  missing <- data.frame(gene_id = "g1", S1 = 1)
  testthat::expect_error(prepare_deseq2_inputs(missing, metadata), "missing sample column")
})
