#Load Biomarker Table
top_biomarkers <- read.csv(
  "results/top_biomarkers_by_pvalue.csv",
  row.names = 1
)
head(top_biomarkers)
#Select Important Columns
biomarker_report <- top_biomarkers[, c(
  "log2FoldChange",
  "padj"
)]
#Add Gene ID
biomarker_report$GeneID <- rownames(biomarker_report)
biomarker_report <-
  biomarker_report[, c(
    "GeneID",
    "log2FoldChange",
    "padj"
  )]
#Create Regulation Column
biomarker_report$Regulation <-
  ifelse(
    biomarker_report$log2FoldChange > 0,
    "Upregulated",
    "Downregulated"
  )
#View Report
head(biomarker_report, 20)
#Save Report
write.csv(
  biomarker_report,
  "results/biomarker_report.csv",
  row.names = FALSE
)
#Summary Statistics
table(
  biomarker_report$Regulation
)
#Check Strongest Biomarker
biomarker_report[1, ]
