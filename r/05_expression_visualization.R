library(DESeq2)
library(ggplot2)
normalized_counts <- assay(vsd)
head(rownames(normalized_counts))
gene <- rownames(normalized_counts)[100]
expression_values <- normalized_counts[gene, ]

plot_data <- data.frame(
  Sample = colnames(normalized_counts),
  Expression = as.numeric(expression_values),
  Condition = metadata$Condition
)
head(plot_data)

ggplot(
  plot_data,
  aes(
    x = Condition,
    y = Expression,
    fill = Condition
  )
) +
  geom_boxplot() +
  geom_jitter(width = 0.15, size = 2) +
  theme_minimal() +
  labs(
    title = paste("Expression of", gene),
    x = "Condition",
    y = "Normalized Expression"
  )

ggsave(
  "figures/gene_expression_boxplot.png",
  width = 7,
  height = 5,
  dpi = 300
)

dev.off()
