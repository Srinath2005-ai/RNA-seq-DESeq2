library(DESeq2)
vsd <- vst(dds, blind = FALSE)
class(vsd)

plotPCA(
  vsd,
  intgroup = "Condition"
)

png(
  "figures/PCA_plot.png",
  width = 800,
  height = 600
)

plotPCA(
  vsd,
  intgroup = "Condition"
)

dev.off()

normalized_counts <- assay(vsd)

dim(normalized_counts)

head(normalized_counts)

file.info("figures/PCA_plot.png")
file.info("figures/heatmap_top50.png")

p <- plotPCA(vsd, intgroup = "Condition")

ggsave(
  filename = "figures/PCA_plot.png",
  plot = p,
  width = 8,
  height = 6,
  dpi = 300
)
dev.off()
