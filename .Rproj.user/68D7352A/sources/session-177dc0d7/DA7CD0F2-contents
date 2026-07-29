# ===============================
# Module 7 - Load RNA-seq Dataset
# ===============================

# Load expression matrix
expression <- read.table(
  "data/raw/GSE267442_all-TPM.txt",
  header = TRUE,
  sep = "\t",
  stringsAsFactors = FALSE,
  check.names = FALSE
)

# Load sample metadata
metadata <- read.csv(
  "config/sample_metadata.csv",
  stringsAsFactors = FALSE
)
