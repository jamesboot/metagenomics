#!/bin/bash

#SBATCH --job-name=krakenDB
#SBATCH --output=logs/krakenDB-%j.txt
#SBATCH --time=3-00:00:00
#SBATCH --cpus-per-task=4
#SBATCH --mem=128G
#SBATCH --partition=ncpu
#SBATCH --ntasks=1

# Load settings: see config.example.sh
CONFIG=${CONFIG:-./config.sh}
source "${CONFIG}" || exit 1
: "${KRAKEN_DB:?Set KRAKEN_DB in config.sh}"
OUTS=${KRAKEN_DB}

# Leave a finished database alone
if [ -s "${OUTS}/hash.k2d" ]; then
    echo "${OUTS} already holds a Kraken2 database. Choose another KRAKEN_DB to build a new one."
    exit 1
fi

# Load Anaconda module
ml Anaconda3/2023.09-0

# Create output folder
mkdir -p ${OUTS}

# Activate env
source activate kraken2 

# Build the standard database
kraken2-build --standard --threads ${SLURM_CPUS_PER_TASK} --db ${OUTS}