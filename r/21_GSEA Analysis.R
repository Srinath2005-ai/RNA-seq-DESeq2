########## Module 24 #####

# Create a data frame from DESeq2 results
gsea_data <- results_dds

# Add gene IDs as a column
gsea_data$gene_id <- rownames(gsea_data)

# Split at "|"
split_ids <- strsplit(gsea_data$gene_id, "\\|")

# Extract gene symbols
gsea_data$SYMBOL <- sapply(split_ids, function(x) {
  if (length(x) >= 2) x[2] else NA
})

# Keep only rows with valid symbols
gsea_data <- subset(gsea_data, !is.na(SYMBOL))

# Remove duplicated symbols
gsea_data <- gsea_data[!duplicated(gsea_data$SYMBOL), ]

# Check
head(gsea_data)
dim(gsea_data)

#Convert all gene symbols to Entrez IDs
library(clusterProfiler)
library(org.Hs.eg.db)
gene_map <- bitr(
  gsea_data$SYMBOL,
  fromType = "SYMBOL",
  toType = "ENTREZID",
  OrgDb = org.Hs.eg.db
)
#Merge the Mapping
gsea_data <- merge(
  gsea_data,
  gene_map,
  by = "SYMBOL"
)
head(gsea_data)
#Remove duplicate Entrez IDs
gsea_data <- gsea_data[!duplicated(gsea_data$ENTREZID),]

#Create the ranked gene list
gene_list <- gsea_data$log2FoldChange
names(gene_list) <- gsea_data$ENTREZID

gene_list <- sort(gene_list, decreasing = TRUE)

length(gene_list)

head(gene_list)

tail(gene_list)

#Run GSEA KEGG 
gsea_kegg <- gseKEGG(
  geneList = gene_list,
  organism = "hsa",
  pvalueCutoff = 0.05,
  verbose = FALSE
)
head(as.data.frame(gsea_kegg))

summary(gsea_kegg)
#Create the GSEA folder
dir.create("results/GSEA", showWarnings = FALSE)
list.files("results")
#save the result
write.csv(
  as.data.frame(gsea_kegg),
  "results/GSEA/GSEA_KEGG_results.csv",
  row.names = FALSE
)
dim(as.data.frame(gsea_kegg))

head(as.data.frame(gsea_kegg))

#Create GSEA Dot Plot
library(enrichplot)

png(
  "results/GSEA/GSEA_KEGG_dotplot.png",
  width = 2400,
  height = 1800,
  res = 300
)

dotplot(gsea_kegg, showCategory = 20)

dev.off()
#Enrichment plot for the top pathway
png(
  "results/GSEA/GSEA_Ribosome_Biogenesis.png",
  width = 2400,
  height = 1800,
  res = 300
)

gseaplot2(
  gsea_kegg,
  geneSetID = 1,
  title = gsea_kegg@result$Description[1]
)

dev.off()
#Ridge Plot
png(
  "results/GSEA/GSEA_Ridgeplot.png",
  width = 2400,
  height = 1800,
  res = 300
)

ridgeplot(gsea_kegg)

dev.off()
#Enrichment Map
png(
  "results/GSEA/GSEA_Enrichment_Map.png",
  width = 2400,
  height = 1800,
  res = 300
)

emapplot(pairwise_termsim(gsea_kegg))

dev.off()
save.image("RNAseq_GSEA_Completed.RData")
