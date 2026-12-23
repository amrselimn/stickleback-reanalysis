#!/bin/bash
# Adapted from the LIFE4141 course script 8_fst.scan.sh
# (https://github.com/BioinformaticsMSc/LIFE4141_2627)
# My changes: uses stick.100b, longer time limit

# script to run an FST scan on stick.100b

#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --job-name=fst_scan
#SBATCH --cpus-per-task=1
#SBATCH --mem=1G
#SBATCH --time=01:00:00

# load initial software
module load vcftools-uoneasy/0.1.16-GCC-12.3.0

# set the output directory for your fst scan
OUTDIR=$HOME/life4141/fst_scan

# make the output directory and any necessary parent directories
mkdir -p $OUTDIR

# set the path to and name of your VCF file
VCF=/share/BioinfMSc/life4141/vcf/stick.100b.vcf.gz

# set the path to and name of your bam_list.txt file
BAM_LIST=/share/BioinfMSc/life4141/bam_list.txt

# make lists of all individuals in each population for input to vcftools
# (Fst is calculated between populations)
# we do this by making a list of populations and looping over them
# (the populations are obse, obsm, scad and cist and these form part of the individual names in /share/BioinfMSc/life4141/names.txt)
populations=(obse obsm scad cist)
for population in ${populations[@]}
do
grep -i "$population" $BAM_LIST > $OUTDIR/$population.txt
done

# Set up a for loop to calculate pairwise Fst for each unique pair in our list of populations
for ((i = 0; i < ${#populations[@]}; i++)); do
  for ((j = i + 1; j < ${#populations[@]}; j++)); do
    p1=${populations[i]}
    p2=${populations[j]}

# Estimate Fst in windows across the genome
# Best practice to keep only sites with less than 20% of the data missing
# MAF as before - both MAF and missing should have no impact because already filtered on this basis
# 5000 bp windows, the same size used by Dean et al. (2024)
# --fst-window-step should be the same as --fst-window-size so that windows will not overlap.
    vcftools \
      --gzvcf $VCF \
      --max-missing 0.8 \
      --maf 0.05 \
      --weir-fst-pop $OUTDIR/$p1.txt \
      --weir-fst-pop $OUTDIR/$p2.txt \
      --fst-window-size 5000 \
      --fst-window-step 5000 \
      --out $OUTDIR/${p1}_${p2}
  done
done
