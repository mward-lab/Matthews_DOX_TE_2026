#!/bin/bash

BINARIZED_DIR="/mnt/c/Users/renee/Other_projects_data/DXR_data/Chrom_split_MM1"
CHROMSIZES="/mnt/c/Users/renee/Other_projects_data/DXR_data/final_data/hg38.chrom.sizes"   # replace with your chrom.sizes
CHROMHMM_JAR="/mnt/c/Users/renee/ChromHMM/ChromHMM/ChromHMM.jar"     # replace with your ChromHMM jar
CELLFILE="/mnt/c/Users/renee/Other_projects_data/DXR_data/final_data/merged_bams/chromhmm_input.txt"
CHROMHMM_JAR="/mnt/c/Users/renee/ChromHMM/ChromHMM/ChromHMM.jar"

mkdir -p "$BINARIZED_DIR"

java -mx14G -jar "$CHROMHMM_JAR" BinarizeBam -b 200 -splitrows -j 5000 "$CHROMSIZES" "" "$CELLFILE" "$BINARIZED_DIR"

