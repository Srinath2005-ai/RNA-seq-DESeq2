testthat::test_that("valid count matrices pass validation", {
  counts <- matrix(c(10, 20, 5, 8), nrow = 2,
                   dimnames = list(c("geneA", "geneB"), c("S1", "S2")))
  testthat::expect_invisible(validate_count_matrix(counts))
})

testthat::test_that("count matrix validation rejects invalid inputs", {
  testthat::expect_error(validate_count_matrix(list()), "matrix or data frame")
  no_ids <- matrix(1:4, nrow = 2)
  testthat::expect_error(validate_count_matrix(no_ids), "gene identifiers")
  duplicated <- matrix(1:4, nrow = 2,
                       dimnames = list(c("geneA", "geneA"), c("S1", "S2")))
  testthat::expect_error(validate_count_matrix(duplicated), "Gene identifiers must be unique")
  negative <- matrix(c(1, -1), nrow = 1,
                     dimnames = list("geneA", c("S1", "S2")))
  testthat::expect_error(validate_count_matrix(negative), "non-negative")
  missing <- matrix(c(1, NA_real_), nrow = 1,
                    dimnames = list("geneA", c("S1", "S2")))
  testthat::expect_error(validate_count_matrix(missing), "missing or non-finite")
  non_numeric <- data.frame(S1 = c("a", "b"), row.names = c("geneA", "geneB"))
  testthat::expect_error(validate_count_matrix(non_numeric), "must be numeric")
})

testthat::test_that("valid sample metadata matches count matrix samples", {
  metadata <- data.frame(sample_id = c("S1", "S2"),
                         condition = c("control", "treated"))
  testthat::expect_invisible(validate_sample_metadata(metadata, c("S1", "S2")))
})

testthat::test_that("sample metadata validation rejects mismatches and duplicates", {
  metadata <- data.frame(sample_id = c("S1", "S1"),
                         condition = c("control", "treated"))
  testthat::expect_error(validate_sample_metadata(metadata, c("S1", "S2")),
                         "must be unique")
  metadata <- data.frame(sample_id = c("S1", "S3"),
                         condition = c("control", "treated"))
  testthat::expect_error(validate_sample_metadata(metadata, c("S1", "S2")),
                         "missing metadata|unknown samples")
  metadata <- data.frame(sample_id = c("S1", "S2"),
                         group = c("control", "treated"))
  testthat::expect_error(validate_sample_metadata(metadata, c("S1", "S2")),
                         "condition")
})
