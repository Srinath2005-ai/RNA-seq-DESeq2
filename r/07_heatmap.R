library(DESeq2)
library(pheatmap)
install.packages("pheatmap")
library(pheatmap)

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

vsd <- vst(dds, blind = FALSE)

normalized_counts <- assay(vsd)

gene_variance <- apply(
  normalized_counts,
  1,
  var
)

top50 <- order(
  gene_variance,
  decreasing = TRUE
)[1:50]

heatmap_matrix <- normalized_counts[top50, ]

annotation <- data.frame(
  Condition = metadata$Condition
)

rownames(annotation) <- metadata$Sample

pheatmap(
  heatmap_matrix,
  annotation_col = annotation,
  scale = "row",
  clustering_distance_rows = "euclidean",
  clustering_distance_cols = "euclidean",
  clustering_method = "complete",
  show_rownames = FALSE,
  fontsize_col = 10,
  main = "Top 50 Variable Genes"
)

png(
  "figures/heatmap_top50.png",
  width = 900,
  height = 800
)

pheatmap(
  heatmap_matrix,
  annotation_col = annotation,
  scale = "row",
  clustering_distance_rows = "euclidean",
  clustering_distance_cols = "euclidean",
  clustering_method = "complete",
  show_rownames = FALSE,
  fontsize_col = 10,
  main = "Top 50 Variable Genes"
)

dev.off()
