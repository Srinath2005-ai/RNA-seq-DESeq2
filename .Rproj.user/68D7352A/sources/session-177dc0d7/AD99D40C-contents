if (!requireNamespace("BiocManager", quietly = TRUE))
  install.packages("BiocManager")

BiocManager::install("clusterProfiler")
BiocManager::install("org.Hs.eg.db")
library(clusterProfiler)
library(org.Hs.eg.db)
library(DESeq2)

results_dds <- read.csv(
  "results/deseq2_results.csv",
  row.names = 1
)

sig_genes <- subset(
  results_dds,
  padj < 0.05 &
    abs(log2FoldChange) > 1
)

gene_list <- rownames(sig_genes)
length(gene_list)

gene_conversion <- bitr(
  gene_list,
  fromType = "ENSEMBL",
  toType = "ENTREZID",
  OrgDb = org.Hs.eg.db
)
BiocManager::install("enrichplot")
library(clusterProfiler)

BiocManager::install(
  c(
    "clusterProfiler",
    "enrichplot",
    "DOSE",
    "GOSemSim",
    "org.Hs.eg.db"
  ),
  ask = FALSE,
  update = FALSE
)

gene_conversion <- bitr(
  gene_list,
  fromType = "ENSEMBL",
  toType = "ENTREZID",
  OrgDb = org.Hs.eg.db
)
head(gene_list, 10)
keys(org.Hs.eg.db, keytype = "ENSEMBL")[1:10]
packageVersion("org.Hs.eg.db")
head(counts[, 1:2], 20)
gene_list <- rownames(sig_genes)
gene_list <- sub("\\|.*", "", gene_list)
head(gene_list, 20)

gene_conversion <- bitr(
  gene_list,
  fromType = "ENSEMBL",
  toType = "ENTREZID",
  OrgDb = org.Hs.eg.db
)


results_dds <- read.csv(
  "results/deseq2_results.csv",
  row.names = 1
)

results_dds <- subset(results_dds, !is.na(padj))

sig_genes <- subset(
  results_dds,
  padj < 0.05 &
    abs(log2FoldChange) > 1
)

head(rownames(sig_genes), 20)

getwd()

list.files("results")

head(read.csv("results/deseq2_results.csv"))


results_dds <- read.csv(
  "results/deseq2_results.csv",
  row.names = 1
)

results_dds <- subset(results_dds, !is.na(padj))

cat("First rownames of results_dds:\n")
head(rownames(results_dds), 10)

sig_genes <- subset(
  results_dds,
  padj < 0.05 &
    abs(log2FoldChange) > 1
)

cat("First rownames of sig_genes:\n")
head(rownames(sig_genes), 10)
