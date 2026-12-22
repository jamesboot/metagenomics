# metagenomics

Scripts for classifying metagenomic reads with Kraken2 or MetaPhlAn. They run on SLURM.

## Set up

1. Copy the settings file into your project folder, fill it in, and make a folder for the logs:

   ```bash
   cp /path/to/metagenomics/config.example.sh /path/to/project/config.sh
   mkdir -p /path/to/project/logs
   ```

2. Make a samplesheet with `samplesheet.sh` from [`utilities`](https://github.com/jamesboot/utilities): sample, R1 and R2, with no header.
3. Submit every script from the project folder, so it finds `config.sh`.

To use a settings file somewhere else, add `--export=ALL,CONFIG=/path/to/config.sh`. A script stops with a message if a setting is missing.

Module names and the conda environments (`kraken2`, `metaphlan`) are the Crick's, so check them before running elsewhere.

## Kraken2

| Step | Script | What it does | Output |
|---|---|---|---|
| 1 | `preprocessing/trimgalore.sh` (array) | Trims reads and writes a new samplesheet | `trim/` |
| 2 | `preprocessing/bwt2_pe_host_depl.sh` (array) | Removes host reads with bowtie2 | `bowtie2/` |
| 3 | `kraken/kraken_db.sh` | Builds the standard database. Only needed once | `KRAKEN_DB` |
| 4 | `kraken/kraken_array.sh` (array) | Classifies the remaining reads | `kraken/` |
| 5 | `kraken/kraken_Vis.R` | Plots domains, or genus diversity, and checks the controls | in the results folder |

Outputs go in `OUTDIR`. Before step 2, check that the trimmed samplesheet lists every sample: each trimming job rewrites it as it finishes.

## MetaPhlAn

| Step | Script | What it does | Output |
|---|---|---|---|
| 1 | `metaphlan/metaphlan_index.sh` | Downloads the database. Only needed once | `METAPHLAN_DB` |
| 2 | `metaphlan/metaphlan_array.sh` (array) | Joins two sequencing runs, trims, then profiles | `metaphlan_outs/` |
| 3 | `metaphlan/metaphlan_Vis.R` | Plots classified reads and diversity, and checks the controls | in the results folder |

This route trims its own reads and doesn't remove host reads.

## Running them

Set the array to the number of samples. Add your address if you want emails:

```bash
sbatch --array=1-$(wc -l < samplesheet.csv) --mail-type=END --mail-user=you@example.com /path/to/metagenomics/kraken/kraken_array.sh
```

For the plots, set `controlSampleNames` at the top of the script to your mock community samples, then give it the results folder:

```bash
Rscript /path/to/metagenomics/kraken/kraken_Vis.R outputs/kraken
```
