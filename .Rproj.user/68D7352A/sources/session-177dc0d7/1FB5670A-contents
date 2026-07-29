library(DESeq2)

counts <- read.csv(
  "data/processed/raw_counts_clean.csv",
  check.names = FALSE
)

metadata <- read.csv(
  "config/deseq2_metadata.csv",
  stringsAsFactors = FALSE
)
count_matrix <- counts[,3:12]
rownames(count_matrix) <- counts$gene_id
count_matrix <- as.matrix(count_matrix)

rownames(metadata) <- metadata$Sample
metadata$Condition <- factor(metadata$Condition)

dds <- DESeqDataSetFromMatrix(
  countData = count_matrix,
  colData = metadata,
  design = ~ Condition
)
dds <- DESeq(dds)
results_dds <- results(dds)
head(results_dds)
summary(results_dds)


write.csv(
  as.data.frame(results_dds),
  "results/deseq2_results.csv"
)
dev.off()
