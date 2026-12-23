#!/bin/bash
# Adapted from the LIFE4141 course script 7_phylogeny.sh
# (https://github.com/BioinformaticsMSc/LIFE4141_2627)
# My changes: uses stick.100b, Python module added, 10 bootstraps, longer time limit

# script to generate a phylogeny from stick.100b

#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --job-name=phylogeny
#SBATCH --cpus-per-task=8
#SBATCH --mem=20G
#SBATCH --time=72:00:00

# load software
module load raxml-ng-uoneasy/1.2.0-GCC-12.3.0
module load python-uoneasy/3.12.3-GCCcore-13.3.0

# Set your input VCF file
INPUT=/share/BioinfMSc/life4141/vcf/stick.100b.vcf.gz

# set a directory for the output files of this analysis
OUTDIR=$HOME/life4141/phylogeny

# make the output directory and parents if they don't already exist
mkdir -p $OUTDIR

# move to the output directory
cd $OUTDIR

# The first step is to convert the vcf to phylip format using python script
python /share/BioinfMSc/vcf2phylip.py \
-i $INPUT \
-o $(basename ${INPUT%.*.*}).phy

# Use raxml to make a bootstrapped phylogeny
# This may take some time to run even with small datasets
# GTR is model of evolution assumed
# 10 bootstraps instead of 100 to reduce the running time
raxml-ng \
--all \
--msa $(basename ${INPUT%.*.*}).min4.phy \
--threads 8 \
--force perf_threads \
--model GTR \
--prefix $(basename ${INPUT%.*.*}) \
--bs-trees 10

# the output tree is in Newick format, I opened it in FigTree
