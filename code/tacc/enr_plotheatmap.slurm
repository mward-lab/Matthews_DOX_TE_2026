#!/bin/bash

#SBATCH -J heatmap
#SBATCH -o heat_gene.%j
#SBATCH -p vm-small
#SBATCH -N 1
#SBATCH -n 1
#SBATCH -t 1:00:00

module load tacc-singularity
module load biocontainers



cd /scratch/09196/reneem/ChromHMM_DXR/Big_wig

CONTAINER="/scratch/09196/reneem/ChromHMM_DXR/deeptools_3.5.5.sif"

INFO_FILE="/scratch/09196/reneem/ChromHMM_DXR/DXR_recovery_sample_info.tsv"
#BAM_DIR="/scratch/09196/reneem/ChromHMM_DXR/bams_filtered"
OUT_DIR="/scratch/09196/reneem/ChromHMM_DXR/H3K36me3_gene_enrichment_5kb"
GENES_BED="/scratch/09196/reneem/ChromHMM_DXR/Big_wig/hg38_genes.bed"



mkdir -p ${OUT_DIR}


#mapfile -t BW_K36me3 < <(find ./H3K36me3 -type f -name "*.bw" | sort )


#echo "Found ${#BW_K36me3[@]} H336me3 bigWig files"
#printf '%s\n' "${BW_K36me3[@]}"

#if [[ ${#BW_K36me3[@]} -eq 0 ]]; then
#    echo "ERROR: No H3K36me3 bigWig files found."
#    exit 1
#fi

#if [[ ! -f "$GENES_BED" ]]; then
#    echo "ERROR: Gene BED file not found: $GENES_BED"
#    exit 1
#fi


singularity exec "$CONTAINER" plotHeatmap --matrixFile "${OUT_DIR}/H3K36me3_genebody_matrix_5kb.gz" --outFileName "${OUT_DIR}/H3K36me3_genebody_sorted_heatmap_5kb.png" --sortRegions descend --sortUsing mean --outFileSortedRegions "${OUT_DIR}/H3K36me3_genes_ranked_all_samples.bed"

echo "computeMatrix finished: $(date)"
