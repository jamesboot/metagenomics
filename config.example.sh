# Settings for the metagenomics scripts.
# Copy this file to config.sh in your project folder, fill it in, and submit the scripts from there.

# Project, and where outputs go
PROJDIR=/path/to/project
OUTDIR=${PROJDIR}/outputs

# Samplesheets: sample,R1,R2 with no header
SAMPLESHEET=${PROJDIR}/samplesheet.csv             # raw reads, for trimgalore.sh and kraken_array.sh
TRIM_SAMPLESHEET=${PROJDIR}/trim_samplesheet.csv   # written by trimgalore.sh, read by bwt2_pe_host_depl.sh

# samplesheet.sh from github.com/jamesboot/utilities
SAMPLESHEET_TOOL=/path/to/utilities/bash/samplesheet.sh

# Host genome to remove: the start of the bowtie2 index file names
HOST_INDEX=/path/to/bowtie2/index_prefix

# Kraken2 database: made by kraken_db.sh, read by kraken_array.sh
KRAKEN_DB=/path/to/kraken2_db

# MetaPhlAn joins two sequencing runs: same samples, in the same order
RUN1_SHEET=${PROJDIR}/samplesheet_run1.csv
RUN2_SHEET=${PROJDIR}/samplesheet_run2.csv
METAPHLAN_DB=${PROJDIR}/metaphlan_db
METAPHLAN_OUT=${PROJDIR}   # holds fastq_merge_outs, trimgalore_outs and metaphlan_outs
