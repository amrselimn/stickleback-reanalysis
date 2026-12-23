#!/bin/bash
# Adapted from the LIFE4141 course script 1_fastp.sh
# (https://github.com/BioinformaticsMSc/LIFE4141_2627)
# My changes: quality check only (no trimmed reads saved), JSON report added,
# less memory and more time
# script to use fastp to check the quality of paired Illumina sequencing reads
#SBATCH --partition=defq
#SBATCH --job-name=fastp
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --mem=8g
#SBATCH --time=3:00:00
#SBATCH --array=1-45 # Run 45 iterations of this script, one for each line in /share/BioinfMSc/life4141/names.txt
set -euo pipefail
# Load fastp software
module load fastp-uoneasy/0.23.4-GCC-12.3.0

# Set the sample name for each iteration of this script using SLURM_ARRAY_TASK_ID to print the nth line in the names.txt file
SAMPLE=$(sed -n "${SLURM_ARRAY_TASK_ID}p" /share/BioinfMSc/life4141/names.txt)

# Define the input fastq files
FILE1=/share/BioinfMSc/life4141/fastq/${SAMPLE}_R1.fq.gz
FILE2=/share/BioinfMSc/life4141/fastq/${SAMPLE}_R2.fq.gz

# Set the name and path of the directory you want the output to be written to
OUTDIR=$HOME/life4141/fastp_qc

# make the output directory and any parent directories if they don't already exist
mkdir -p $OUTDIR

# Run fastp on the paired fastq files. QC only: no trimmed reads written, outputs HTML + JSON reports
fastp \
  --in1 "$FILE1" \
  --in2 "$FILE2" \
  -l 50 \
  -h "$OUTDIR/${SAMPLE}.html" \
  -j "$OUTDIR/${SAMPLE}.json" \
  &> "$OUTDIR/${SAMPLE}.log"

# write information about what the script did to the slurm output file
echo "Finished fastp for $SAMPLE"
