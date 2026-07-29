# 🧬 RNA-seq Differential Gene Expression Analysis using DESeq2

<p align="center">

![R](https://img.shields.io/badge/R-4.5+-276DC3?style=for-the-badge&logo=r)
![Bioconductor](https://img.shields.io/badge/Bioconductor-DESeq2-green?style=for-the-badge)
![Platform](https://img.shields.io/badge/Platform-Windows%20%7C%20WSL-blue?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Completed-success?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-yellow?style=for-the-badge)

</p>

---

# 📖 Project Overview

This repository presents a complete **RNA-seq Differential Gene Expression Analysis** workflow developed using **R** and **Bioconductor (DESeq2)**. The project demonstrates a reproducible transcriptomics pipeline starting from raw gene count data and continuing through downstream biological interpretation using functional enrichment and protein interaction analysis.

The workflow includes:

- Data Cleaning
- Metadata Preparation
- Differential Gene Expression Analysis
- Principal Component Analysis (PCA)
- Volcano Plot
- Heatmap Visualization
- Biomarker Identification
- Gene Ontology (GO) Enrichment
- KEGG Pathway Enrichment
- Gene Set Enrichment Analysis (GSEA)
- STRING Protein–Protein Interaction (PPI) Network Analysis

The objective of this project is to identify significantly differentially expressed genes, investigate enriched biological pathways, and understand molecular interactions through reproducible computational analysis.

---

# 🎯 Objectives

The primary objectives of this project are:

- Perform RNA-seq differential expression analysis using DESeq2.
- Identify significantly differentially expressed genes (DEGs).
- Visualize transcriptomic variation using PCA and heatmaps.
- Identify potential biomarker genes.
- Investigate enriched biological functions using Gene Ontology.
- Discover enriched signaling pathways using KEGG.
- Perform Gene Set Enrichment Analysis (GSEA).
- Construct Protein–Protein Interaction (PPI) networks using STRING.
- Build a reproducible end-to-end RNA-seq analysis workflow.

---

# 🌟 Project Highlights

✔ Complete RNA-seq downstream analysis

✔ Reproducible DESeq2 workflow

✔ Functional enrichment analysis

✔ Publication-quality visualizations

✔ Gene Set Enrichment Analysis (GSEA)

✔ Protein–Protein Interaction Network (STRING)

✔ GitHub-ready project structure

✔ Reproducible bioinformatics pipeline

---

# 🧬 Analysis Workflow

```text
                         RNA-seq Count Matrix
                                  │
                                  ▼
                         Data Cleaning & QC
                                  │
                                  ▼
                        Metadata Preparation
                                  │
                                  ▼
                   Differential Expression Analysis
                             (DESeq2)
                                  │
         ┌──────────────┬──────────────┬──────────────┐
         ▼              ▼              ▼              ▼
       PCA         Volcano Plot     Heatmap     Biomarkers
                                  │
                                  ▼
                          Gene ID Conversion
                                  │
          ┌──────────────┬──────────────┬──────────────┐
          ▼              ▼              ▼              ▼
      GO Analysis     KEGG         GSEA          STRING PPI
                                  │
                                  ▼
                    Biological Interpretation
                                  │
                                  ▼
                    Publication-ready Results
```

---

# 📊 Project Summary

| Analysis | Status |
|----------|--------|
| Data Cleaning | ✅ Completed |
| Metadata Preparation | ✅ Completed |
| DESeq2 Analysis | ✅ Completed |
| Differential Expression | ✅ Completed |
| PCA | ✅ Completed |
| Volcano Plot | ✅ Completed |
| Heatmap | ✅ Completed |
| Biomarker Identification | ✅ Completed |
| GO Enrichment | ✅ Completed |
| KEGG Enrichment | ✅ Completed |
| GSEA | ✅ Completed |
| STRING Analysis | ✅ Completed |

---

# 📁 Repository Structure

```text
RNA-seq-DESeq2/
│
├── config/
│
├── data/
│   ├── raw/
│   ├── processed/
│   └── metadata/
│
├── docs/
│
├── figures/
│
├── python/
│
├── r/
│
├── workflow/
│
├── results/
│   ├── differential_expression/
│   ├── biomarker_analysis/
│   ├── GO/
│   ├── KEGG/
│   ├── GSEA/
│   ├── STRING/
│   ├── volcano_plot/
│   ├── heatmap/
│   ├── PCA/
│   ├── Final_Report/
│   └── tables/
│
├── README.md
├── LICENSE
├── CHANGELOG.md
├── environment.yml
└── pipeline.nf
```

---

# 🧪 Dataset

| Item | Description |
|------|-------------|
| Data Type | RNA-seq Count Matrix |
| Species | Homo sapiens |
| Analysis Tool | DESeq2 |
| Programming Language | R |
| Downstream Analysis | GO, KEGG, GSEA, STRING |

---

# 💻 Software & Tools

| Category | Software |
|----------|----------|
| Programming Language | R |
| IDE | RStudio / VS Code |
| Operating System | Windows 11 + WSL |
| Package Manager | Bioconductor |
| Differential Expression | DESeq2 |
| Annotation | org.Hs.eg.db |
| Enrichment | clusterProfiler |
| Visualization | ggplot2 |
| Heatmap | pheatmap |
| GSEA | enrichplot |
| Protein Interaction | STRING Database |
| Version Control | Git |
| Repository Hosting | GitHub |

---

# 🚀 Features

- Differential Gene Expression Analysis
- Gene Expression Normalization
- PCA Visualization
- Volcano Plot
- Heatmap Visualization
- Biomarker Discovery
- GO Functional Enrichment
- KEGG Pathway Analysis
- Gene Set Enrichment Analysis
- STRING Protein Interaction Network
- Reproducible Workflow
- Publication-quality Figures
- GitHub-ready Documentation'



---

# ⚙️ Installation

Clone the repository:

```bash
git clone https://github.com/YOUR_GITHUB_USERNAME/RNA-seq-DESeq2.git
```

Move into the project directory:

```bash
cd RNA-seq-DESeq2
```

Create the Conda environment:

```bash
conda env create -f environment.yml
```

Activate the environment:

```bash
conda activate rnaseq
```

Launch R:

```bash
R
```

---

# 📦 Required R Packages

The following R packages were used throughout the analysis.

```r
install.packages(c(
"ggplot2",
"pheatmap",
"RColorBrewer",
"tidyverse",
"data.table",
"readr"
))

if (!requireNamespace("BiocManager", quietly = TRUE))
    install.packages("BiocManager")

BiocManager::install(c(
"DESeq2",
"clusterProfiler",
"org.Hs.eg.db",
"AnnotationDbi",
"enrichplot",
"DOSE"
))
```

---

# 🧰 Software Requirements

| Software | Version |
|----------|----------|
| Windows | 11 |
| R | 4.5+ |
| RStudio | Latest |
| Bioconductor | Latest |
| Git | Latest |
| GitHub | Latest |
| WSL | Ubuntu |
| VS Code | Latest |

---

# 📂 Input Files

The analysis requires the following input files.

| File | Description |
|------|-------------|
| Count Matrix | Raw RNA-seq gene count matrix |
| Metadata | Sample information and experimental conditions |

Example:

```text
data/
│
├── raw/
│     counts_matrix.csv
│
└── metadata/
      metadata.csv
```

---

# 🔄 Complete Analysis Pipeline

The project follows the workflow below.

```text
Raw Count Matrix
       │
       ▼
Quality Check
       │
       ▼
Data Cleaning
       │
       ▼
Metadata Preparation
       │
       ▼
Import into DESeq2
       │
       ▼
Normalization
       │
       ▼
Dispersion Estimation
       │
       ▼
Differential Expression Analysis
       │
       ▼
Visualization
│
├── PCA
├── Volcano Plot
├── Heatmap
│
▼
Biomarker Identification
       │
       ▼
Gene ID Mapping
       │
       ▼
Functional Enrichment
│
├── GO
├── KEGG
├── GSEA
└── STRING
```

---

# 🧹 Step 1 — Data Cleaning

The raw count matrix was inspected before downstream analysis.

Quality control included:

- Removal of missing values
- Verification of gene identifiers
- Formatting of count matrix
- Metadata validation
- Sample consistency checking

Output:

- Clean count matrix
- Valid metadata

---

# 📑 Step 2 — Metadata Preparation

Experimental groups were defined using a metadata table containing:

- Sample IDs
- Experimental Conditions
- Treatment Groups

The metadata was verified before creating the DESeq2 object.

---

# 📊 Step 3 — DESeq2 Analysis

Differential expression analysis was performed using the DESeq2 Bioconductor package.

Major steps included:

- Creation of DESeqDataSet
- Filtering low-count genes
- Size factor estimation
- Count normalization
- Dispersion estimation
- Negative Binomial model fitting
- Wald statistical test
- Log2 Fold Change estimation

Outputs generated:

- Normalized counts
- DESeq2 results table
- Significant Differentially Expressed Genes (DEGs)

---

# 📈 Step 4 — Principal Component Analysis (PCA)

Principal Component Analysis was performed to evaluate sample clustering and identify overall transcriptomic variation between experimental groups.

Purpose:

- Identify sample clustering
- Detect outliers
- Evaluate biological variation

Output:

```
results/PCA/
```

---

# 🌋 Step 5 — Volcano Plot

A volcano plot was generated to visualize significantly upregulated and downregulated genes.

Visualization parameters included:

- Log2 Fold Change
- Adjusted p-value
- Significant gene highlighting

Output:

```
results/volcano_plot/
```

---

# 🔥 Step 6 — Heatmap

Heatmaps were generated using normalized expression values for significant genes.

Purpose:

- Visualize expression patterns
- Compare samples
- Detect clustering

Output:

```
results/heatmap/
```

---

# 🧬 Step 7 — Biomarker Identification

Significant genes were filtered based on:

- Adjusted p-value
- Log2 Fold Change

Potential biomarkers were exported for downstream functional analysis.

Output:

```
results/biomarker_analysis/
```

---

# 🔁 Step 8 — Gene Identifier Conversion

Gene identifiers were converted to Entrez IDs using Bioconductor annotation packages.

Purpose:

- GO Analysis
- KEGG Analysis
- GSEA

Package used:

```
org.Hs.eg.db
```

---

# 📁 Generated Output Files

The pipeline generates multiple result files including:

```text
Normalized Counts

Differential Expression Results

Volcano Plot

Heatmap

PCA Plot

Biomarker Table

GO Results

KEGG Results

GSEA Results

STRING Analysis
```

---

# 📌 Pipeline Summary

| Step | Status |
|-------|--------|
| Data Cleaning | ✅ |
| Metadata Preparation | ✅ |
| DESeq2 Analysis | ✅ |
| PCA | ✅ |
| Volcano Plot | ✅ |
| Heatmap | ✅ |
| Biomarker Analysis | ✅ |
| Gene ID Mapping | ✅ |

---


# 📊 Functional Enrichment Analysis

After identifying significantly differentially expressed genes (DEGs), downstream functional enrichment analyses were performed to investigate the biological processes, molecular functions, cellular components, signaling pathways, and protein interaction networks associated with these genes.

The analysis included:

- Gene Ontology (GO) Enrichment
- KEGG Pathway Enrichment
- Gene Set Enrichment Analysis (GSEA)
- STRING Protein–Protein Interaction (PPI) Network Analysis

These analyses provide biological context to the identified DEGs and help reveal the molecular mechanisms underlying the observed transcriptomic changes.

---

# 🌱 Gene Ontology (GO) Enrichment Analysis

Gene Ontology enrichment analysis was performed using the **clusterProfiler** package to identify significantly overrepresented biological functions among the differentially expressed genes.

The analysis covered the three Gene Ontology categories:

- Biological Process (BP)
- Molecular Function (MF)
- Cellular Component (CC)

## Objectives

- Identify biological processes associated with DEGs.
- Investigate molecular functions of enriched genes.
- Determine cellular localization of significant proteins.

---

## GO Analysis Workflow

```text
Significant Genes
        │
        ▼
Gene ID Conversion
        │
        ▼
GO Enrichment
        │
        ├────────► Biological Process
        ├────────► Molecular Function
        └────────► Cellular Component
```

---

## GO Results

The Gene Ontology analysis identified multiple significantly enriched biological functions associated with the differentially expressed genes.

Generated outputs include:

- GO enrichment table
- GO Dotplot
- GO Barplot

Output directory:

```text
results/GO/
```

---

## GO Visualization

Replace the image paths below with your actual filenames.

```markdown
### GO Dotplot

![GO Dotplot](figures/GO_dotplot.png)

---

### GO Barplot

![GO Barplot](figures/GO_barplot.png)
```

---

# 🧬 KEGG Pathway Enrichment Analysis

Kyoto Encyclopedia of Genes and Genomes (KEGG) pathway enrichment analysis was performed to identify significantly enriched biological pathways associated with the differentially expressed genes.

The analysis was performed using the **clusterProfiler** package.

---

## Objectives

- Identify enriched signaling pathways.
- Understand pathway-level biological changes.
- Explore disease-related molecular mechanisms.

---

## KEGG Workflow

```text
Differentially Expressed Genes
             │
             ▼
      Entrez ID Conversion
             │
             ▼
      KEGG Enrichment Analysis
             │
             ▼
      Significant Pathways
```

---

## KEGG Results

KEGG enrichment analysis identified multiple significantly enriched pathways involved in biological regulation.

Generated outputs:

- KEGG enrichment table
- KEGG Dotplot
- KEGG Barplot

Output directory:

```text
results/KEGG/
```

---

## KEGG Visualization

```markdown
### KEGG Dotplot

![KEGG Dotplot](figures/KEGG_dotplot.png)

---

### KEGG Barplot

![KEGG Barplot](figures/KEGG_barplot.png)
```

---

# 📈 Gene Set Enrichment Analysis (GSEA)

Gene Set Enrichment Analysis (GSEA) was performed using a ranked list of genes generated from the DESeq2 differential expression results.

Unlike over-representation analysis, GSEA evaluates the entire ranked gene list, allowing detection of coordinated changes in predefined biological pathways.

---

## GSEA Statistics

| Metric | Value |
|---------|-------|
| Ranked Genes | **16,819** |
| Enriched Pathways | **167** |
| Analysis Method | KEGG GSEA |

---

## Top Enriched Pathways

Examples of enriched pathways identified during GSEA include:

| Pathway | Enrichment |
|----------|------------|
| Ribosome biogenesis in eukaryotes | Positive |
| Olfactory transduction | Positive |
| ECM-receptor interaction | Negative |
| Calcium signaling pathway | Negative |
| Synaptic vesicle cycle | Negative |
| Staphylococcus aureus infection | Negative |

The strongest positively enriched pathway was **Ribosome biogenesis in eukaryotes**, indicating increased expression of genes involved in ribosome assembly and protein synthesis.

---

## GSEA Outputs

Generated outputs:

- GSEA enrichment table
- GSEA Dotplot
- GSEA Enrichment Plot
- Ridge Plot

Output directory:

```text
results/GSEA/
```

---

## GSEA Visualizations

```markdown
### GSEA Dotplot

![GSEA Dotplot](figures/GSEA_dotplot.png)

---

### Enrichment Plot

![GSEA Plot](figures/GSEA_enrichment.png)

---

### Ridge Plot

![GSEA Ridgeplot](figures/GSEA_ridgeplot.png)
```

---

# 🔗 STRING Protein–Protein Interaction (PPI) Analysis

Protein–Protein Interaction analysis was performed using the **STRING Database**.

Significant gene symbols identified from the differential expression analysis were uploaded to STRING to evaluate functional interactions among proteins.

---

## STRING Statistics

| Metric | Value |
|---------|-------|
| Uploaded Significant Genes | **75** |
| Network Nodes | **35** |
| Network Edges | **7** |
| Expected Edges | **3** |
| Average Node Degree | **0.40** |
| Clustering Coefficient | **0.267** |
| PPI Enrichment p-value | **0.0281** |

The statistically significant PPI enrichment indicates that the observed protein interactions occur more frequently than expected by chance, suggesting coordinated biological functions among the identified genes.

---

## STRING Output

Output directory:

```text
results/STRING/
```

---

## STRING Visualization

```markdown
### Protein-Protein Interaction Network

![STRING Network](figures/STRING_network.png)
```

---

# 📋 Overall Results Summary

| Analysis | Result |
|----------|--------|
| Significant Differentially Expressed Genes | **75** |
| GO Enrichment | Completed |
| KEGG Pathway Analysis | Completed |
| Ranked Genes for GSEA | **16,819** |
| Enriched KEGG Pathways | **167** |
| STRING Network Nodes | **35** |
| STRING PPI Enrichment | **Significant (p = 0.0281)** |

---

# 🧠 Biological Interpretation

The differential gene expression analysis revealed significant transcriptomic differences between the experimental groups.

Functional enrichment analyses consistently identified biological processes and signaling pathways associated with cellular regulation, immune response, extracellular matrix organization, and protein synthesis.

Gene Set Enrichment Analysis highlighted **Ribosome biogenesis in eukaryotes** as the most strongly enriched pathway, suggesting increased translational activity within the analyzed samples.

Protein-Protein Interaction analysis using STRING demonstrated statistically significant functional connectivity among the differentially expressed genes (PPI enrichment **p = 0.0281**), supporting coordinated biological regulation rather than random gene expression changes.

Collectively, these findings provide biological insights into the molecular mechanisms represented within the RNA-seq dataset and demonstrate the effectiveness of integrating differential expression analysis with functional enrichment and network-based interpretation.

---

# 📸 Results Gallery

The following figures summarize the major analyses performed during this project.

> **Note:** Replace the image paths below with the actual filenames in your `figures/` directory.

---

## Workflow Overview

<p align="center">
<img src="figures/workflow.png" width="900">
</p>

---

## Principal Component Analysis (PCA)

<p align="center">
<img src="figures/PCA.png" width="700">
</p>

The PCA demonstrates the clustering of biological samples based on normalized gene expression, allowing visualization of sample similarity and potential batch effects.

---

## Volcano Plot

<p align="center">
<img src="figures/Volcano.png" width="700">
</p>

The volcano plot highlights significantly upregulated and downregulated genes using log₂ fold change and adjusted p-values.

---

## Heatmap

<p align="center">
<img src="figures/Heatmap.png" width="700">
</p>

The heatmap visualizes the expression patterns of significantly differentially expressed genes across all samples.

---

## Gene Ontology (GO)

<p align="center">
<img src="figures/GO_dotplot.png" width="700">
</p>

GO enrichment analysis identified significantly enriched Biological Processes, Molecular Functions, and Cellular Components associated with the differentially expressed genes.

---

## KEGG Pathway Analysis

<p align="center">
<img src="figures/KEGG_dotplot.png" width="700">
</p>

KEGG pathway analysis revealed enriched signaling pathways that may contribute to the observed biological differences.

---

## Gene Set Enrichment Analysis (GSEA)

### Dotplot

<p align="center">
<img src="figures/GSEA_dotplot.png" width="700">
</p>

### Enrichment Plot

<p align="center">
<img src="figures/GSEA_enrichment.png" width="700">
</p>

### Ridge Plot

<p align="center">
<img src="figures/GSEA_ridgeplot.png" width="700">
</p>

GSEA evaluates all ranked genes and identifies coordinated biological pathway changes across the transcriptome.

---

## STRING Protein–Protein Interaction Network

<p align="center">
<img src="figures/STRING_network.png" width="700">
</p>

STRING analysis demonstrates statistically significant protein interaction networks among the identified differentially expressed genes.

---

# 🔄 Reproducibility

This repository was developed to provide a reproducible RNA-seq analysis workflow.

All scripts, result files, and generated figures are organized into dedicated directories for easy navigation and reproducibility.

To reproduce the analysis:

1. Clone the repository.
2. Create the Conda environment.
3. Install the required R and Bioconductor packages.
4. Place the count matrix and metadata files in the appropriate directories.
5. Run the analysis scripts in the documented order.
6. Review the generated outputs in the `results/` directory.

---

# 💼 Skills Demonstrated

This project demonstrates practical experience with:

### Bioinformatics

- RNA-seq Analysis
- Transcriptomics
- Differential Gene Expression
- Biomarker Discovery
- Functional Annotation

### Statistical Analysis

- DESeq2
- Negative Binomial Modeling
- Multiple Testing Correction
- Principal Component Analysis

### Functional Genomics

- Gene Ontology (GO)
- KEGG Pathway Analysis
- Gene Set Enrichment Analysis (GSEA)
- Protein–Protein Interaction Networks (STRING)

### Data Visualization

- ggplot2
- pheatmap
- enrichplot
- Publication-quality figures

### Programming

- R
- Bioconductor
- Linux (WSL)
- Git
- GitHub

---

# 🚀 Future Improvements

Potential future enhancements include:

- Nextflow workflow automation
- Snakemake implementation
- Interactive Shiny dashboard
- Cytoscape network visualization
- Weighted Gene Co-expression Network Analysis (WGCNA)
- Functional annotation using Reactome
- Multi-omics integration
- Survival analysis (if clinical metadata are available)
- Machine Learning–based biomarker prediction
- Docker containerization for reproducibility
- Continuous Integration (GitHub Actions)

---

# 📚 References

1. Love MI, Huber W, Anders S. (2014). *Moderated estimation of fold change and dispersion for RNA-seq data with DESeq2.* Genome Biology, 15(12), 550.

2. Yu G, Wang LG, Han Y, He QY. *clusterProfiler: An R package for comparing biological themes among gene clusters.* OMICS.

3. Subramanian A, Tamayo P, Mootha VK, et al. *Gene Set Enrichment Analysis: A knowledge-based approach for interpreting genome-wide expression profiles.* PNAS.

4. Szklarczyk D, Gable AL, Nastou KC, et al. *The STRING database in 2023: protein–protein association networks and functional enrichment analyses.*

5. Bioconductor Project – https://bioconductor.org/

6. KEGG: Kyoto Encyclopedia of Genes and Genomes – https://www.kegg.jp/

7. Gene Ontology Consortium – https://geneontology.org/

8. STRING Database – https://string-db.org/

---

# 🙏 Acknowledgements

I would like to express my sincere gratitude to everyone who contributed to my learning and successful completion of this project.

Special thanks to:

- **Rapture Biotech** for providing valuable bioinformatics training and guidance.
- **Annie Jessica Toppo Ma'am** for teaching Bioinformatics concepts and practical applications.
- **Aparna Sahu Ma'am** for guidance in Nanobiotechnology.
- **Anagha Ma'am** for support during the training program.
- The Director of Rapture Biotech for inspiring continuous learning and professional development.
- The developers and maintainers of **Bioconductor**, **DESeq2**, **clusterProfiler**, and **STRING** for creating powerful open-source bioinformatics tools.

---

# 👨‍💻 Author

## Srinath Jainwar

**B.Sc. Biotechnology**

Bioinformatics Enthusiast | RNA-seq Analysis | Functional Genomics

### Connect with Me

- GitHub: https://github.com/YOUR_USERNAME
- LinkedIn: https://linkedin.com/in/YOUR_PROFILE
- Email: YOUR_EMAIL@example.com

---

# 📄 License

This project is licensed under the **MIT License**.

Feel free to use, modify, and distribute this repository with appropriate attribution.

---

# 📖 Citation

If you find this repository useful for learning or research, please consider citing it:

```text
Jainwar S.
RNA-seq Differential Gene Expression Analysis using DESeq2.
GitHub Repository.
2026.
```

---

# ⭐ Support

If you found this project useful:

- ⭐ Star this repository
- 🍴 Fork the repository
- 📢 Share it with others
- 💡 Open an issue for suggestions or improvements
- 🤝 Contribute to the project through pull requests

Your support helps improve the project and encourages further development.

---

<p align="center">

## Thank You for Visiting!

### Happy Coding & Happy Learning! 🧬💻

</p>
