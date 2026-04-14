# Load required libraries
library(readr)
library(ggplot2)

#(a) Read gene list and create unique_genelist
genelist <- read_csv("genelist.csv")
# If the column is named 'gene name' or similar, adjust as needed
unique_genelist <- unique(genelist[[1]])  # Use the first column if unsure of name

#(b) Read dataset and extract required columns
dataset <- read_tsv("dataset.txt")
subset_data <- dataset[, c("Symbol", "Fb0_SC_24N_1", "Fb0_CC_24N_1")]

#(c) Filter subset_data using unique_genelist
subset_data_and_genes <- subset_data[subset_data$Symbol %in% unique_genelist, ]

#(d) Calculate the ratio
subset_data_and_genes$ratio <- subset_data_and_genes$Fb0_CC_24N_1 / subset_data_and_genes$Fb0_SC_24N_1

#Remove rows with NA, Inf, or -Inf in ratio
subset_data_and_genes <- subset_data_and_genes[is.finite(subset_data_and_genes$ratio), ]

#(e) Identify top 10 upregulated genes and plot barplot
top10 <- subset_data_and_genes[order(-subset_data_and_genes$ratio), ][1:10, ]
barplot(top10$ratio, names.arg=top10$Symbol, las=2, main="Top 10 Upregulated Genes", ylab="Ratio")

#(f) Scatterplot: x = Fb0_SC_24N_1, y = ratio
plot(top10$Fb0_SC_24N_1, top10$ratio, xlab="Fb0_SC_24N_1 Expression", ylab="Ratio", main="Top 10 Genes: Expression vs Ratio", pch=19)
text(top10$Fb0_SC_24N_1, top10$ratio, labels=top10$Symbol, pos=3, cex=0.7)
