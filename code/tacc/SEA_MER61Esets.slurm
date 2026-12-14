#!/bin/bash

#SBATCH -J SEA
#SBATCH -o SEAtrans.%j
#SBATCH -p normal
#SBATCH -N 1
#SBATCH -n 1
#SBATCH -t 03:30:00

echo $(date) "Starting process"
module load tacc-apptainer


FASTA_DIR=/scratch/09196/reneem/memesuite/fa_files
OUT_DIR=/scratch/09196/reneem/memesuite/SEA_MER61E_new_active_output
MOTIF_DIR=/scratch/09196/reneem/memesuite/motif_databases/JASPAR
MOTIFS=JASPAR2024_CORE_vertebrates_non-redundant_v2.meme

cd /scratch/09196/reneem/memesuite

mkdir -p $OUT_DIR


apptainer exec --bind $FASTA_DIR:/home/fasta --bind $OUT_DIR:/home/sea --bind $MOTIF_DIR:/home/motifs /scratch/09196/reneem/memesuite/memesuite_latest.sif sea \
	--oc /home/sea --n /home/fasta/MER61E_not_trans_DOX_200bp.fa --p /home/fasta/MER61E_newactive_DOX_200bp.fa --m /home/motifs/"$MOTIFS"

echo $(date) " done"
