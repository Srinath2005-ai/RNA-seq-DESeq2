# ==========================================
# Module 9 - Metadata Validation
# ==========================================

expression <- read.table(
  "data/raw/GSE267442_all-TPM.txt",
  header = TRUE,
  sep = "\t",
  stringsAsFactors = FALSE,
  check.names = FALSE
)

metadata <- read.csv(
  "config/sample_metadata.csv",
  stringsAsFactors = FALSE
)
