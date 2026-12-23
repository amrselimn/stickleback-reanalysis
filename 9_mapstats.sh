#!/bin/bash
# New script, using the array layout of the LIFE4141 course script 1_fastp.sh
# (https://github.com/BioinformaticsMSc/LIFE4141_2627)
# script to use samtools to get mapping and coverage stats from the provided BAM files
#SBATCH --partition=defq
#SBATCH --job-name=mapstats
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --mem=8g
#SBATCH --time=1:00:00
#SBATCH --array=1-45 # Run 45 iterations of this script, one for each line in /share/BioinfMSc/life4141/names.txt
set -euo pipefail
# Load samtools
module load samtools-uoneasy/1.18-GCC-12.3.0

# Set the sample name for each iteration of this script using SLURM_ARRAY_TASK_ID to print the nth line in the names.txt file
SAMPLE=$(sed -n "${SLURM_ARRAY_TASK_ID}p" /share/BioinfMSc/life4141/names.txt)

# Define the input BAM file (provided, already mapped and duplicates removed)
BAM=/share/BioinfMSc/life4141/bam/${SAMPLE}.rmd.bam

# Set the name and path of the directory you want the output to be written to
OUTDIR=$HOME/life4141/mapstats

# make the output directory and any parent directories if they don't already exist
mkdir -p $OUTDIR

# flagstat = % reads mapped. coverage = mean depth and % of each chromosome covered
samtools flagstat "$BAM" > "$OUTDIR/${SAMPLE}.flagstat.txt"
samtools coverage "$BAM" > "$OUTDIR/${SAMPLE}.coverage.txt"

# write information about what the script did to the slurm output file
echo "Finished mapstats for $SAMPLE"
