#Load DESeq2 Results
results_dds <- read.csv(
  "results/deseq2_results.csv",
  row.names = 1
)
#Remove Missing Values
results_dds <- subset(
  results_dds,
  !is.na(padj)
)
#Select Significant Genes
sig_genes <- subset(
  results_dds,
  padj < 0.05 &
    abs(log2FoldChange) > 1
)
nrow(sig_genes)
#Rank by Adjusted P-value
top_pvalue <- sig_genes[
  order(sig_genes$padj),
]
head(top_pvalue, 10)
#Rank by Fold Change
top_foldchange <- sig_genes[
  order(
    abs(sig_genes$log2FoldChange),
    decreasing = TRUE
  ),
]
head(top_foldchange, 10)
#Save the Results
write.csv(
  top_pvalue,
  "results/top_biomarkers_by_pvalue.csv"
)

write.csv(
  top_foldchange,
  "results/top_biomarkers_by_foldchange.csv"
)
#Create Top 10 Biomarker Tables
top10_pvalue <- head(top_pvalue, 10)
top10_foldchange <- head(top_foldchange, 10)
top10_pvalue

top10_foldchange
#Save Top 10 Biomarkers
write.csv(
  top10_pvalue,
  "results/top10_biomarkers_pvalue.csv"
)

write.csv(
  top10_foldchange,
  "results/top10_biomarkers_foldchange.csv"
)
