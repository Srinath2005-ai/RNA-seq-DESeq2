install.packages("BiocManager")
BiocManager::install("DESeq2")
library(DESeq2)

# Load cleaned raw counts
counts <- read.csv(
  "data/processed/raw_counts_clean.csv",
  check.names = FALSE
)

# Load metadata
metadata <- read.csv(
  "config/deseq2_metadata.csv",
  stringsAsFactors = FALSE
)

count_matrix <- counts[, 3:12]
rownames(count_matrix) <- counts$gene_id
count_matrix <- as.matrix(count_matrix)
class(count_matrix)
rownames(metadata) <- metadata$Sample
head(metadata)

dds <- DESeqDataSetFromMatrix(
  countData = count_matrix,
  colData = metadata,
  design = ~ Condition
)
dev.off()
