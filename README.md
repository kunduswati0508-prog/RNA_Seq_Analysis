# RNA-Seq Differential Expression Analysis (Saccharomyces cerevisiae)

## Overview

This repository contains a complete RNA-seq analysis pipeline used to identify **differentially expressed genes (DEGs)** between two experimental conditions.

The workflow includes quality control, genome alignment, gene quantification, statistical testing, and visualization.

---

## RNA-seq Workflow

```
RNA-seq FASTQ reads
        ↓
Quality Control (FastQC, MultiQC)
        ↓
Genome Indexing (Subread)
        ↓
Read Alignment (Subread-align)
        ↓
BAM Processing (Samtools)
        ↓
Gene Quantification (featureCounts)
        ↓
Differential Expression Analysis (DESeq2)
        ↓
Visualization (PCA, Volcano Plot, Heatmap)
```

---

## Tools Used

| Tool          | Purpose                          |
| ------------- | -------------------------------- |
| FastQC        | Sequencing quality control       |
| MultiQC       | QC report aggregation            |
| Subread       | Genome alignment                 |
| Samtools      | BAM processing                   |
| featureCounts | Gene expression quantification   |
| DESeq2        | Differential expression analysis |
| ggplot2       | Data visualization               |
| pheatmap      | Heatmap visualization            |

---

## Key Outputs

### PCA Plot – Sample Clustering

Replicates from the same condition should cluster together.

![PCA Plot](figures/PCA_plot.png)

---

### Volcano Plot – Differential Expression

Shows statistical significance vs fold-change of genes.

Red points represent **significant genes**.

![Volcano Plot](figures/Volcano_plot.png)

---

### Heatmap – Expression Patterns

Top variable genes across samples.

![Heatmap](figures/Heatmap.png)

---

## Repository Structure

```
RNA_Seq_Analysis
│
├── scripts
│   ├── rnaseq_pipeline.sh
│   └── deseq_analysis.R
│
├── counts
│   └── gene_counts.txt
│
├── results
│   ├── DESeq2_results.csv
│   └── significant_genes.csv
│
├── figures
│   ├── PCA_plot.png
│   ├── Volcano_plot.png
│   └── Heatmap.png
│
├── README.md
└── .gitignore
```

---

## Author

**Swati Kundu**
MSc Bioinformatics

This project demonstrates a reproducible RNA-seq pipeline for transcriptomic analysis and differential gene expression studies.

