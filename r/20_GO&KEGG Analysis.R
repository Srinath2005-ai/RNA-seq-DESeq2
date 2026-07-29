
#####  Module 21 ######

gene_ids <- rownames(sig_genes)


split_ids <- strsplit(gene_ids, "\\|")


gene_symbols <- sapply(split_ids, function(x) {
  if (length(x) >= 2) x[2] else NA
})

gene_symbols <- unique(na.omit(gene_symbols))

length(gene_symbols)
head(gene_symbols, 20)
#Convert to Entrez ID
library(clusterProfiler)
library(org.Hs.eg.db)

gene_conversion <- bitr(
  gene_symbols,
  fromType = "SYMBOL",
  toType = "ENTREZID",
  OrgDb = org.Hs.eg.db
)
head(gene_conversion, 20)
nrow(gene_conversion)
#Saving the map
write.csv(
  gene_conversion,
  "results/gene_symbol_to_entrez.csv",
  row.names = FALSE
  
)
#Create Go Folder
dir.create(
  "results/GO",
  showWarnings = FALSE,
  recursive = TRUE
)
#Run GO Biological Process
go_bp <- enrichGO(
  gene = gene_conversion$ENTREZID,
  OrgDb = org.Hs.eg.db,
  keyType = "ENTREZID",
  ont = "BP",
  pAdjustMethod = "BH",
  pvalueCutoff = 0.05,
  qvalueCutoff = 0.2,
  readable = TRUE
)
head(go_bp)
#save result
write.csv(
  as.data.frame(go_bp),
  "results/GO/GO_BP_results.csv",
  row.names = FALSE
)
#GO Dotplot
dotplot(
  go_bp,
  showCategory = 15,
  title = "GO Biological Process"
)
#Save dotplot
png(
  "results/GO/GO_BP_dotplot.png",
  width = 1800,
  height = 1400,
  res = 200
)

dotplot(
  go_bp,
  showCategory = 15,
  title = "GO Biological Process"
)

dev.off()
#GO Barplot
barplot(
  go_bp,
  showCategory = 15,
  title = "GO Biological Process"
)
#save Barplot
png(
  "results/GO/GO_BP_barplot.png",
  width = 1800,
  height = 1400,
  res = 200
)

barplot(
  go_bp,
  showCategory = 15,
  title = "GO Biological Process"
)

dev.off()


##### Module 22 #####

library(clusterProfiler)
library(org.Hs.eg.db)
#create the KEGG results folder

dir.create(
  "results/KEGG",
  showWarnings = FALSE,
  recursive = TRUE
)
#Run KEGG enrichment
kegg_results <- enrichKEGG(
  gene = gene_conversion$ENTREZID,
  organism = "hsa",
  pvalueCutoff = 0.05
)
#view the results
head(kegg_results)
#if needed table 
head(as.data.frame(kegg_results), 10)

#Save the KEGG results
write.csv(
  as.data.frame(kegg_results),
  "results/KEGG/KEGG_results.csv",
  row.names = FALSE
)

#KEGG Dotplot
dotplot(
  kegg_results,
  showCategory = 15,
  title = "KEGG Pathway Enrichment"
)

#save the Dotplot
png(
  "results/KEGG/KEGG_dotplot.png",
  width = 1000,
  height = 1400,
  res = 200
)

dotplot(
  kegg_results,
  showCategory = 15,
  title = "KEGG Pathway Enrichment"
)

dev.off()

#KEGG Barplot
barplot(
  kegg_results,
  shwoCategory = 15,
  title = "KEGG Pathway Enrichment"
)
#Save the barplot
png(
  "results/KEGG/KEGG_barplot.png",
  width = 1800,
  height = 1400,
  res = 200
)

barplot(
  kegg_results,
  showCategory = 15,
  title = "KEGG Pathway Enrichment"
)

dev.off()

head(as.data.frame(kegg_results), 10)


##### Module 23 #####
#create a report folder
dir.create(
  "results/Final_Report",
  showWarnings = FALSE,
  recursive = TRUE
)

#Create a summary table

project_summary <- data.frame(
  
  Analysis = c(
    "Differential Expression",
    "GO Biological Process",
    "KEGG Pathway"
  ),
Result = c(
  paste(nrow(sig_genes), "Significant genes"),
  nrow(as.data.frame(go_bp)),
  nrow(as.data.frame(kegg_results))
)

)

project_summary

#Save the Summary
write.csv(
  project_summary,
  "results/Final_Report/project_summary.csv",
  row.names = FALSE
)

#Save the conclusion
conclusion <- "

The RNA-seq differential expression analysis identified significant molecular differences between Resistant and Sensitive samples. Functional enrichment analysis highlighted ribosome-related biological pathways, suggesting altered protein synthesis and translational regulation. These results provide candidate biomarkers for future experimental validation.

"

writeLines(
  conclusion,
  "results/Final_Report/conclusion.txt"
)

###### Module 23 #####

#create a final report folder
dir.create(
  "results/Final_Report",
  recursive = TRUE,
  showWarnings = FALSE
)

#Create a project summary

project_summary <- data.frame(
  
  Analysis = c(
    "RNA-seq Samples",
    "Differentially Expressed Genes",
    "GO Enrichment",
    "KEGG Pathway Analysis"
  ),
  
  Result = c(
    "10 Samples",
    paste(nrow(sig_genes), "Significant Genes"),
    paste(nrow(as.data.frame(go_bp)), "GO Terms"),
    paste(nrow(as.data.frame(kegg_results)), "KEGG Pathways")
  )
  
)

project_summary
#Save the summary
write.csv(
  project_summary,
  "results/Final_Report/project_summary.csv",
  row.names = FALSE
)
#create a key findings tables
key_findings <- data.frame(
  
  Finding = c(
    "Differential Expression",
    "GO Analysis",
    "KEGG Analysis",
    "Potential Biomarkers"
  ),
  
  Interpretation = c(
    "Significant genes identified",
    "Functional biological processes enriched",
    "Ribosome pathways significantly enriched",
    "Candidate genes identified for future validation"
  )
  
)

key_findings
#Save key Findings
write.csv(
  key_findings,
  "results/Final_Report/key_findings.csv",
  row.names = FALSE
)
head(results_dds)
