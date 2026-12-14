#!/bin/bash
#SBATCH -J seqkit_stats
#SBATCH -o seqkit_stats.%j.out
#SBATCH -e seqkit_stats.%j.err
#SBATCH -p vm-small
#SBATCH -N 1
#SBATCH -n 1
#SBATCH -t 04:00:00

ml tacc-apptainer
ml biocontainers
ml seqkit

echo "$(date) Starting seqkit stats"
echo -e "file\tformat\ttype\tnum_seqs\tsum_len\tmin_len\tavg_len\tmax_len" > fastq_backup_stats.tsv

cd /scratch/09196/reneem/5FU/fastq_files_1177
for f in *.fastq.gz; do
    echo "$(date) Processing $f" >&2
    seqkit stats -T "$f" | tail -n +2 >> fastq_backup_stats.tsv
done

echo "$(date) Done" >&2


