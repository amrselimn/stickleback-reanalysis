# Adapted from the LIFE4141 course script Fst_plot.R
# (https://github.com/BioinformaticsMSc/LIFE4141_2627)
# My changes: plots Obse vs Obsm on chrI and chrIV, inversion marked on chrI

rm(list=ls())
setwd("~/Desktop/life4141")
# Ensure you have moved the vcftools fst output from HPC to working directory

# Load libraries
library(ggplot2)
library(dplyr)

# Import the data (assuming tab-delimited file with header)
fst_data <- read.table("obse_obsm.windowed.weir.fst", header = TRUE)

# Chromosome I (Figure 4a)
chrI_data <- fst_data %>% filter(CHROM == "chrI")

# The pink band is the inversion reported by Dean et al. (2024) at 26.1-26.4 Mb
ggplot(chrI_data, aes(x = BIN_START, y = MEAN_FST)) +
  annotate("rect", xmin = 26.1e6, xmax = 26.4e6, ymin = -Inf, ymax = Inf,
           fill = "red", alpha = 0.2) +
  geom_point(alpha = 0.6, color = "#0072B2") +
  labs(title = "Fst across chrI: Obse vs Obsm",
       x = "Position",
       y = "Mean Fst") +
  theme_minimal()

# Chromosome IV (Figure 4b)
chrIV_data <- fst_data %>% filter(CHROM == "chrIV")

ggplot(chrIV_data, aes(x = BIN_START, y = MEAN_FST)) +
  geom_point(alpha = 0.6, color = "#0072B2") +
  labs(title = "Fst across chrIV: Obse vs Obsm",
       x = "Position",
       y = "Mean Fst") +
  theme_minimal()
