#!/bin/bash

#SBATCH -J enrichment
#SBATCH -o enrichment.%j
#SBATCH -p vm-small
#SBATCH -N 1
#SBATCH -n 1
#SBATCH -t 4:00:00

module load tacc-singularity
module load biocontainers



cd /scratch/09196/reneem/ChromHMM_DXR/Big_wig

CONTAINER="/scratch/09196/reneem/ChromHMM_DXR/deeptools_3.5.5.sif"

INFO_FILE="/scratch/09196/reneem/ChromHMM_DXR/DXR_recovery_sample_info.tsv"
#BAM_DIR="/scratch/09196/reneem/ChromHMM_DXR/bams_filtered"
OUT_DIR="/scratch/09196/reneem/ChromHMM_DXR/H3K27me3_TSS_enrichment_noex"
GENES_BED="/scratch/09196/reneem/ChromHMM_DXR/hg38_Mikkelsen_bivalent_gene_bodies.bed"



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


singularity exec "$CONTAINER" computeMatrix reference-point --referencePoint TSS --scoreFileName "${BW_K27me3[@]}" --regionsFileName "$GENES_BED" --beforeRegionStartLength 3000 --afterRegionStartLength 3000 --binSize 25 --skipZeros --missingDataAsZero --numberOfProcessors 8 --outFileName "${OUT_DIR}/H3K27me3_TSS_bv_matrix.gz" --outFileSortedRegions "${OUT_DIR}/H3K27me3_TSS_bv_regions.bed"

echo "computeMatrix finished: $(date)"
