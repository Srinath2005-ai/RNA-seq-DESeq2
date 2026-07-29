########################################################
# Module 14 : Volcano Plot
########################################################

# Load package
library(ggplot2)

# Load DESeq2 results
results_dds <- read.csv(
  "results/deseq2_results.csv",
  row.names = 1
)

# Remove genes with missing adjusted p-values
results_dds <- subset(results_dds, !is.na(padj))

# Create significance column
results_dds$Significance <- "Not Significant"

results_dds$Significance[
  results_dds$padj < 0.05 &
    results_dds$log2FoldChange > 1
] <- "Upregulated"

results_dds$Significance[
  results_dds$padj < 0.05 &
    results_dds$log2FoldChange < -1
] <- "Downregulated"

# Convert to factor for consistent legend order
results_dds$Significance <- factor(
  results_dds$Significance,
  levels = c(
    "Upregulated",
    "Downregulated",
    "Not Significant"
  )
)

# Create volcano plot
volcano_plot <- ggplot(
  results_dds,
  aes(
    x = log2FoldChange,
    y = -log10(padj),
    color = Significance
  )
) +
  geom_point(alpha = 0.7, size = 2) +
  theme_minimal(base_size = 14) +
  labs(
    title = "Volcano Plot",
    x = "Log2 Fold Change",
    y = "-Log10 Adjusted P-value"
  )

# Display in RStudio
print(volcano_plot)

# Save plot
ggsave(
  filename = "figures/volcano.png",
  plot = volcano_plot,
  width = 8,
  height = 6,
  dpi = 300
)

cat("Volcano plot saved successfully!\n")
