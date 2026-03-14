#!/bin/bash

# RNA-seq analysis pipeline

# Quality control
fastqc raw/*.fq -o qc
multiqc qc -o qc

# Build genome index
cd index
subread-buildindex -o yeast_index GCF_000146045.2_R64_genomic.fna
cd ..

# Align reads
subread-align -t 1 -T 4 -i index/yeast_index -r raw/conA_rep1.fq -o bam/conA_rep1.bam
subread-align -t 1 -T 4 -i index/yeast_index -r raw/conA_rep2.fq -o bam/conA_rep2.bam
subread-align -t 1 -T 4 -i index/yeast_index -r raw/conB_rep1.fq -o bam/conB_rep1.bam
subread-align -t 1 -T 4 -i index/yeast_index -r raw/conB_rep2.fq -o bam/conB_rep2.bam

# Sort BAM files
for f in bam/*.bam
do
  base=$(basename "$f" .bam)
  samtools sort -@ 4 -o bam/${base}.sorted.bam $f
  samtools index bam/${base}.sorted.bam
done

# Gene quantification
featureCounts \
-T 4 \
-t exon \
-g gene_id \
-a index/GCF_000146045.2_R64_genomic.gtf \
-o counts/gene_counts.txt \
bam/conA_rep1.sorted.bam \
bam/conA_rep2.sorted.bam \
bam/conB_rep1.sorted.bam \
bam/conB_rep2.sorted.bam
