# ==========================================
# Module 10 - Prepare Raw Count Dataset
# ==========================================data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABgAAAASCAYAAABB7B6eAAABDklEQVR4Xp2UMaoCMRRFFcHCxsrO0tba/i/ADfwV/A2ICFYW7kAY/CSZOGYgnVjbW9taugFbG8f3OpO5A3lzIFh4Dg4ON53VelPp3NWOsW7R+SLVq1FVVbchfhtz/JV6EO99vyF+Ket+pB4ky/ywIX5qXUylHmRfFGMUm9w9+DupB/k/HCY4Lu9K+ZHUgyhbzlBM55pl54HUgxhTzlGscneil92TehBljn9xyMfYctfGq0HSMo748BO38QJ4PCS9UcSjk3oBPBqSXijisUm9AB6L5tGAiEcm9QJ4JDwWFMVDS/EC+FdJuqEovipSvAD+v0i6oCi+7FK8AH7T2roCRfF1neLVIGmLIvpctvFiPtxv6UGYMompAAAAAElFTkSuQmCC

counts <- read.csv(
  "data/raw_counts/GSE336901_Fig3_FFPE_raw_counts_matrix_GEO.csv",
  check.names = FALSE
)

dim(counts)

head(counts)

str(counts)

colnames(counts)

colnames(counts) <- c(
  "gene_id",
  "gene_symbol",
  "Resistant_1",
  "Resistant_2",
  "Resistant_3",
  "Resistant_4",
  "Resistant_5",
  "Sensitive_1",
  "Sensitive_2",
  "Sensitive_3",
  "Sensitive_4",
  "Sensitive_5"
)

colnames(counts)

write.csv(
  counts,
  "data/processed/raw_counts_clean.csv",
  row.names = FALSE
)
