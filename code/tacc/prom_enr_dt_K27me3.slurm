#!/bin/bash

#SBATCH -J enr_gene
#SBATCH -o enr_gene.%j
#SBATCH -p vm-small
#SBATCH -N 1
#SBATCH -n 1
#SBATCH -t 2:00:00

module load tacc-singularity
module load biocontainers



cd /scratch/09196/reneem/ChromHMM_DXR/Big_wig

CONTAINER="/scratch/09196/reneem/ChromHMM_DXR/deeptools_3.5.5.sif"

INFO_FILE="/scratch/09196/reneem/ChromHMM_DXR/DXR_recovery_sample_info.tsv"
#BAM_DIR="/scratch/09196/reneem/ChromHMM_DXR/bams_filtered"
OUT_DIR="/scratch/09196/reneem/ChromHMM_DXR/H3K27me3_RNA_organogensis_promotor_5kb"
GENES_BED="/scratch/09196/reneem/ChromHMM_DXR/hg38_organogenesis_GO-0048513_promotors.bed"



mkdir -p ${OUT_DIR}


mapfile -t BW_K27me3 < <(find ./H3K27me3 -type f -name "*.bw" | sort )


echo "Found ${#BW_K27me3[@]} H3K27me3 bigWig files"
printf '%s\n' "${BW_K27me3[@]}"

if [[ ${#BW_K27me3[@]} -eq 0 ]]; then
    echo "ERROR: No H3K27me3 bigWig files found."
    exit 1
fi

if [[ ! -f "$GENES_BED" ]]; then
    echo "ERROR: Gene BED file not found: $GENES_BED"
    exit 1
fi


singularity exec "$CONTAINER" computeMatrix reference-point --referencePoint TSS -S "${BW_K27me3[@]}" --R "$GENES_BED" --beforeRegionStartLength 5000 --afterRegionStartLength 5000 --regionBodyLength 5000 --binSize 50 --skipZeros --missingDataAsZero --numberOfProcessors 8 --outFileName "${OUT_DIR}/H3K27me3_organogenesis_promotor_5kb.gz" --outFileSortedRegions "${OUT_DIR}/H3K27me3_organogenis_promotor_5kb.bed"

echo "computeMatrix finished: $(date)"
