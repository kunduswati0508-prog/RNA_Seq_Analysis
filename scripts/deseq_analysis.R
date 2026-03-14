library(DESeq2)
library(ggplot2)
library(pheatmap)

cts <- read.table("counts/gene_counts.txt",
                  header=TRUE,
                  row.names=1,
                  check.names=FALSE)

countdata <- cts[,6:9]
colnames(countdata) <- c("A1","A2","B1","B2")

condition <- factor(c("A","A","B","B"))

colData <- data.frame(row.names=colnames(countdata),
                      condition)

dds <- DESeqDataSetFromMatrix(countData=countdata,
                              colData=colData,
                              design=~condition)

dds <- DESeq(dds)
res <- results(dds)

write.csv(as.data.frame(res),
          "results/DESeq2_results.csv")

sig <- res[which(res$padj < 0.05),]

write.csv(as.data.frame(sig),
          "results/significant_genes.csv")

vsd <- vst(dds, blind=FALSE)

pca <- plotPCA(vsd, intgroup="condition", returnData=TRUE)

pca_plot <- ggplot(pca, aes(PC1, PC2, color=condition)) +
  geom_point(size=5) +
  theme_minimal()

ggsave("figures/PCA_plot.png", plot=pca_plot)

df <- as.data.frame(res)

df$significant <- df$padj < 0.05 & abs(df$log2FoldChange) > 1

volcano_plot <- ggplot(df, aes(log2FoldChange, -log10(padj), color=significant)) +
  geom_point(alpha=0.6)

ggsave("figures/Volcano_plot.png", plot=volcano_plot)

topGenes <- head(order(rowVars(assay(vsd)), decreasing=TRUE), 50)

mat <- assay(vsd)[topGenes, ]

png("figures/Heatmap.png")
pheatmap(mat)
dev.off()
