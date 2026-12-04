#!/bin/bash


# Directory containing binarized BAM input
BIN_INPUT=/mnt/c/Users/renee/Other_projects_data/DXR_data/Chrom_MM1

# Directory to store model outputs
MODEL_DIR=/mnt/c/Users/renee/Other_projects_data/DXR_data/ChromHMM_models

# Number of states
STATES=7

# Reference genome size file
CHROM_SIZES=/mnt/c/Users/renee/Other_projects_data/DXR_data/final_data/hg38.chrom.sizes

JAVA_MEM="12G"                # Java memory allocation

CHROMHMM_JAR="/mnt/c/Users/renee/ChromHMM/ChromHMM/ChromHMM.jar"  # Path to ChromHMM.jar

# Create directories if they don't exist
mkdir -p "$MODEL_DIR"
SEG_DIR="$MODEL_DIR/segments_${STATES}"
mkdir -p "$SEG_DIR"

echo "=== Step 1: Learn Model ==="
java -Djava.awt.headless=true -mx$JAVA_MEM -jar $CHROMHMM_JAR LearnModel \
  "$BIN_INPUT" \
  "$MODEL_DIR" \
  $STATES \
  hg38 \
  2>&1 | tee "$MODEL_DIR/learnmodel_${STATES}.log"

echo "=== Step 2: Make Segmentation (BED output) ==="
java -Djava.awt.headless=true -mx$JAVA_MEM -jar $CHROMHMM_JAR MakeSegmentation \
  "$MODEL_DIR/model_${STATES}.txt" \
  "$BIN_INPUT" \
  "$SEG_DIR" \
  2>&1 | tee "$SEG_DIR/makeSegmentation_${STATES}.log"

echo "=== Step 3: Create Browser Files ==="
WEB_DIR=$MODEL_DIR/webpage_${STATES}
mkdir -p $WEB_DIR

java -Djava.awt.headless=true -mx12G -jar $CHROMHMM_JAR MakeBrowserFiles \
  $MODEL_DIR/model_${STATES}.txt \
  $BIN_INPUT \
  $WEB_DIR

echo "=== Workflow Complete ==="
echo "Model files: $MODEL_DIR/model_${STATES}.txt"
echo "BED segments: $SEG_DIR/"


