#!/bin/bash
# Adapted from the LIFE4141 course script 6_plink_PCA_prep.sh
# (https://github.com/BioinformaticsMSc/LIFE4141_2627)
# My changes: uses my stick.90b file and its own output folder,
# more memory, comments corrected

# script to prepare input files for plink and perform a PCA

#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --cpus-per-task=1
#SBATCH --job-name=pcaprep
#SBATCH --mem=4g
#SBATCH --time=00:30:00

# load software
# the module is called 2.00a3.7, but the plink command in it runs PLINK 1.9
module load plink-uoneasy/2.00a3.7-foss-2023a

# An assumption of PCA is that the data is independent, this is not the case for genomic data
# The first step is to prune variants that are in linkage
# This will make series of new files so best to make a new directory and run within that
mkdir -p $HOME/life4141/plink_90b

# move to the directory you created
cd $HOME/life4141/plink_90b

# Set the vcf to use
VCF=$HOME/life4141/vcf/stick.90b.vcf.gz

# Perform linkage pruning - i.e. identify prune sites
# Like many softwares plink was developed for use on human genomes, so we have to edit the expectation
# --double-id duplicates the ID of samples, plink typically expects pedigree data, not necessary for us
# --allow-extra-chr plink expects human chromosomes!
# --set-missing-var-ids - so plink does not look for annotated ID names for SNPs
# --indep-pairwise uses windows of 50 SNPs, moved 10 SNPs at a time, and prunes SNPs with r-squared above 0.1
# NOTE: plink reads chrX (chromosome 10) as the human X, so it is left out of the PCA

# Identify sites to prune 
plink \
--vcf $VCF \
--double-id \
--allow-extra-chr \
--set-missing-var-ids @:# \
--indep-pairwise 50 10 0.1 \
--out stick

# Prune and create PCA
# --extract only use those positions for pca
plink \
--vcf $VCF \
--double-id \
--allow-extra-chr \
--set-missing-var-ids @:# \
--extract stick.prune.in \
--make-bed \
--pca \
--out stick
