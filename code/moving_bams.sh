#!/bin/bash


RAW_DIR="/mnt/c/Users/renee/Other_projects_data/DXR_data/final_data"
TARGET_ROOT="/mnt/c/Users/renee/Other_projects_data/DXR_data/chromhmm_bams"


mkdir -p "/mnt/c/Users/renee/Other_projects_data/DXR_data/chromhmm_bams"
#Find all BAMS and move them into organized structure
#
#

echo "Organizing BAM files"

find "$RAW_DIR" -type f -name "*.bam" | while read bam; do
	base=$(basename "$bam")
	IFS='_' read -r f1 f2 f3 f4 ind trt time histone rest <<< "$base"
	dest_dir="$TARGET_ROOT/$histone/$trt/$time"
	mkdir -p "$dest_dir"
	cp "$bam" "$dest_dir/$base"

done
