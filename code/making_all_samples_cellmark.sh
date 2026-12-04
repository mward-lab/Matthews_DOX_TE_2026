#!/bin/bash

TARGET_ROOT="/mnt/c/Users/renee/Other_projects_data/DXR_data/chromhmm_bams"
CELLFILE="/mnt/c/Users/renee/Other_projects_data/DXR_data/cellmarkfile.txt"

> "$CELLFILE"  # empty the file

find "$TARGET_ROOT" -type f -name "*.bam" | while read bam; do
    base=$(basename "$bam" .bam)

    # extract replicate ID (e.g. Ind3), treatment (DOX/VEH), and time (24R/24T/144R)
    ind=$(echo "$base" | grep -o "Ind[0-9]\+")
    trt=$(echo "$base" | awk -F'_' '{print $6}')   # DOX or VEH
    time=$(echo "$base" | awk -F'_' '{print $7}')  # 24R, 24T, 144R
    histone=$(echo "$base" | awk -F'_' '{print $8}' | sed 's/_final//')

    # cell name = replicate + condition
    cell="${ind}_${trt}_${time}"

    echo -e "${cell}\t${histone}\t${bam}" >> "$CELLFILE"
done

echo "✅ cellmarkfile.txt written to $CELLFILE"

