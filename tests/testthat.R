source(file.path("R", "input_validation.R"))
source(file.path("R", "prepare_deseq2_inputs.R"))
testthat::test_dir(file.path("tests", "testthat"))
