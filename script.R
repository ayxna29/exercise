
library(readr)
library(ggplot2)

#A
genelist <- read_csv("genelist.csv")

unique_genelist <- unique(genelist[[1]]) 

#B
dataset <- read_tsv("dataset.txt")
subset_data <- dataset[, c("Symbol", "Fb0_SC_24N_1", "Fb0_CC_24N_1")]

#C
subset_data_and_genes <- subset_data[subset_data$Symbol %in% unique_genelist, ]
#D
subset_data_and_genes$ratio <- subset_data_and_genes$Fb0_CC_24N_1 / subset_data_and_genes$Fb0_SC_24N_1


subset_data_and_genes <- subset_data_and_genes[is.finite(subset_data_and_genes$ratio), ]

#E
top10 <- subset_data_and_genes[order(-subset_data_and_genes$ratio), ][1:10, ]
barplot(top10$ratio, names.arg=top10$Symbol, las=2, main="Top 10 Upregulated Genes", ylab="Ratio")

#F
plot(top10$Fb0_SC_24N_1, top10$ratio, xlab="Fb0_SC_24N_1 Expression", ylab="Ratio", main="Top 10 Genes: Expression vs Ratio", pch=19)
text(top10$Fb0_SC_24N_1, top10$ratio, labels=top10$Symbol, pos=3, cex=0.7)
