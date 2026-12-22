#!/bin/bash

#SBATCH --job-name=metaphlan
#SBATCH --time=3-00:00:00
#SBATCH --cpus-per-task=4
#SBATCH --mem=128G
#SBATCH --partition=ncpu
#SBATCH --ntasks=1

# Load Anaconda module
ml Anaconda3/2023.09-0

# Specify output folder
# Load settings: see config.example.sh
CONFIG=${CONFIG:-./config.sh}
source "${CONFIG}" || exit 1
: "${METAPHLAN_DB:?Set METAPHLAN_DB in config.sh}"
OUTS=${METAPHLAN_DB}
mkdir -p ${OUTS}

# Activate env
source activate metaphlan

# Run metaphlan
metaphlan --install --bowtie2db ${OUTS}