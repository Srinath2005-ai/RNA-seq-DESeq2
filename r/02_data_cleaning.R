# ==========================================
# Module 8 - Data Cleaning
# ==========================================

# Load the expression matrix
expression <- read.table(
  "data/raw/GSE267442_all-TPM.txt",
  header = TRUE,
  sep = "\t",
  stringsAsFactors = FALSE,
  check.names = FALSE
)

# Check the structure
str(expression)

# Check object type
class(expression)

# Check dimensions
dim(expression)

# View first six rows
head(expression)

# View column names
colnames(expression)

# Count missing values
sum(is.na(expression))

# Count duplicate Gene IDs
sum(duplicated(expression$ID))

# Summary statistics
summary(expression)
