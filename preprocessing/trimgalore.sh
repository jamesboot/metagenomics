#!/bin/bash

# Script for running trimgalore on paired-end sequencing data
# using SLURM job scheduler with array jobs for multiple samples    
# Array size should be N lines in samplesheet.csv

#SBATCH --job-name=trimgalore
#SBATCH --time=3-00:00:00
#SBATCH --output=logs/trimgalore-%j.txt
#SBATCH --cpus-per-task=4
#SBATCH --mem=128G
#SBATCH --partition=ncpu
#SBATCH --array=1-5

# Specify input file
# Load settings: see config.example.sh
CONFIG=${CONFIG:-./config.sh}
source "${CONFIG}" || exit 1
: "${OUTDIR:?Set OUTDIR in config.sh}"
: "${SAMPLESHEET:?Set SAMPLESHEET in config.sh}"
: "${TRIM_SAMPLESHEET:?Set TRIM_SAMPLESHEET in config.sh}"
: "${SAMPLESHEET_TOOL:?Set SAMPLESHEET_TOOL in config.sh}"
INPUT=${SAMPLESHEET}

# Specify output folders
OUTS=${OUTDIR}/trim
mkdir -p ${OUTS}

# Specify the parameters file containing sample names 
SAMPLE=$(sed -n "${SLURM_ARRAY_TASK_ID}p" ${INPUT} | cut -d ',' -f 1)
R1=$(sed -n "${SLURM_ARRAY_TASK_ID}p" ${INPUT} | cut -d ',' -f 2)
R2=$(sed -n "${SLURM_ARRAY_TASK_ID}p" ${INPUT} | cut -d ',' -f 3)

# Log
echo "Processing sheet:" ${INPUT}
echo "Sample:" ${SAMPLE} 
echo "R1_1:" ${R1}
echo "R2_1:" ${R2}

# Load trimgalore
ml TrimGalore/0.6.0

# Run trimgalore
trim_galore \
    --paired \
    --fastqc \
    --fastqc_args "--outdir ${OUTS}" \
    --output_dir ${OUTS} \
    --gzip \
    ${R1} ${R2}

# Create a samplesheet for bowtie2 alignment
bash ${SAMPLESHEET_TOOL} \
    -d ${OUTS} \
    -n \
    -o ${TRIM_SAMPLESHEET} \
    -1 _1.fq.gz \
    -2 _2.fq.gz