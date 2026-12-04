#!/bin/bash

# Directories
RAW_ROOT="/mnt/c/Users/renee/Other_projects_data/DXR_data/chromhmm_bams"
FLAT_BAM_DIR="/mnt/c/Users/renee/Other_projects_data/DXR_data/chromhmm_bams_flat"
CELLFILE="/mnt/c/Users/renee/Other_projects_data/DXR_data/cellmarkfile.txt"

# 1. Make flat directory
#mkdir -p "$FLAT_BAM_DIR"

# 2. Link all BAMs (symlinks so we don’t duplicate data)
#find "$RAW_ROOT" -type f -name "*.bam" | while read bam; do
 #   ln -sf "$bam" "$FLAT_BAM_DIR/$(basename "$bam")"
#done

### I had to rebuild cellmark file by "hand"
#
##Empthy the output file
#
> "$CELLFILE"

find "$RAW_ROOT" -type f -name "*.bam" | while IFS= read -r bam; do
    # Resolve symlink target
    #target=$(readlink "$bam")
    
    # If relative, prepend symlink dir
    #if [[ "$target" != /* ]]; then
     #   target="$(dirname "$bam")/$target"
    #fi

    # Get the base name for parsing
    base=$(basename "$bam" .bam)

    # Split based on your naming convention
    #MCW_CT_ROA_093_Ind2_DOX_144R_H3K27ac_final.bam

    ind=$(echo "$base" | awk -F'_' '{print $5}')
    trt=$(echo "$base" | awk -F'_' '{print $6}')
    time=$(echo "$base" | awk -F'_' '{print $7}')
    histone=$(echo "$base" | awk -F'_' '{print $8}')

    cell="${ind}_${trt}_${time}"

    printf "%s\t%s\t%s\n" "$cell" "$histone" "$bam" >> "$CELLFILE"
done
head "$CELLFILE"
echo "✅ Created $CELLFILE"
