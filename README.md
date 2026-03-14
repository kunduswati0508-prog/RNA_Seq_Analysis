# RNA-seq Differential Expression Analysis (Yeast)

This repository contains a complete RNA-seq analysis pipeline for identifying differentially expressed genes using Saccharomyces cerevisiae RNA-seq data.

## Pipeline Overview

RNA-seq reads  
↓  
Quality Control (FastQC, MultiQC)  
↓  
Genome Alignment (Subread)  
↓  
BAM Processing (samtools)  
↓  
Gene Quantification (featureCounts)  
↓  
Differential Expression Analysis (DESeq2)  
↓  
Visualization (PCA, Volcano Plot, Heatmap)

## Tools Used

- FastQC
- MultiQC
- Subread
- Samtools
- FeatureCounts
- R / DESeq2
- ggplot2
- pheatmap

## Outputs

- Differential expression table
- Significant genes list
- PCA plot
- Volcano plot
- Heatmap

## Author

Swati – MSc Bioinformatics
