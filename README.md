# Stickleback re-analysis (LIFE4141)

Scripts for my LIFE4141 report, which re-analyses 45 three-spined sticklebacks from North Uist (Dean et al., 2024, https://doi.org/10.1111/mec.17275).

The scripts are adapted from the course ones: https://github.com/BioinformaticsMSc/LIFE4141_2627. The top of each file says what I changed. The file numbers partly follow the course numbering, so the order to run them is below.

| Order | Script | What it does |
|---|---|---|
| 1 | `1_fastp.sh` | Read quality with fastp |
| 2 | `9_mapstats.sh` | Mapped reads and coverage with samtools |
| 3 | `12_filter_90b.sh` | Makes stick.90b (90% call rate) from the unfiltered VCF |
| 4 | `6_plink_PCA_prep.sh` | LD pruning and PCA of stick.100b |
| 5 | `11_pca_90b.sh` | LD pruning and PCA of stick.90b |
| 6 | `7_phylogeny.sh` | Maximum-likelihood tree with RAxML-NG |
| 7 | `8_fst.scan.sh` | Fst in 5 kb windows for each pair of populations |
| 8 | `PC_plot.R`, `PC_plot_90b.R` | PCA plots (Figure 2) |
| 9 | `Fst_plot.R` | Fst plots (Figure 4) |

The `.sh` files were run with SLURM on Ada, the University of Nottingham cluster. The `.R` files were run in RStudio.

The relatedness check (PI_HAT) was typed directly in the plink output folder
