#!/bin/bash

# ----------------------------
# User-defined paths
#BIN_DIR=/mnt/c/Users/renee/Other_projects_data/DXR_data/chromhmm_binarized_all  # per-individual binarized files
OUT_ROOT=/mnt/c/Users/renee/Other_projects_data/DXR_data/chromhmm_models_AB
BIN_DIR=/mnt/c/Users/renee/Other_projects_data/DXR_data/Chrom_split_MM1  # per-trt time binarized files
CHROMHMM_JAR=/mnt/c/Users/renee/ChromHMM/ChromHMM/ChromHMM.jar
CHROMSIZE=hg38
BIN_SIZE=200
N_REGIONS=300   # number of 1-Mb regions used for likelihood estimation
# ----------------------------

mkdir -p "$OUT_ROOT"

# Detect number of marks from one binarized file
first_binary=$(ls "$BIN_DIR"/*_binary.txt | head -n1)
M=$(awk 'NR==2{print NF}' "$first_binary")  # second line in binary file lists mark names
echo "Detected $M marks"

# Compute number of bins for n
n=$(awk -v b=$BIN_SIZE -v r=$N_REGIONS 'BEGIN{print r*(1e6/b)}')
echo "Using n=$n bins for likelihood estimation"

# Prepare output table
AIC_BIC_FILE="$OUT_ROOT/aic_bic_table_300_test.tsv"
echo -e "states\tlnL\tk\tAIC\tBIC" > "$AIC_BIC_FILE"

# Loop over state numbers
for S in {4..16}; do
    OUTDIR="$OUT_ROOT/model_${S}"
    mkdir -p "$OUTDIR"

    echo "Running LearnModel for $S states..."
    java -mx14G -jar "$CHROMHMM_JAR" LearnModel -splitrows -n $N_REGIONS -s 123 -p 8 -nobed -noenrich -noimage "$BIN_DIR" "$OUTDIR" $S "$CHROMSIZE" > "$OUTDIR/learn_stdout.log" 2>&1

    # Extract final log likelihood (adjust grep if your version prints differently)
    #raw=$(grep -i "Estimated log likelihood" "$OUTDIR/learn_stdout.log" | tail -n1)
    #lnL=$(echo "$raw" | sed -E 's/.*([+-]?[0-9]+(\.[0-9]+)?([eE][+-]?[0-9]+)?).*/\1/')
    # lnL=$(grep -Ei "Log Likelihood" "$OUTDIR/learn_stdout.log"	| grep -Eo '[-]?[0-9]+(\.[0-9]+)?([eE][-+]?[0-9]+)?' | tail -n1)	
    ## extracting the last number from column 2 after skipping the header:
    lnL=$(awk '/^[[:space:]]*[0-9]+/{val=$2} END{print val}' "$OUTDIR/learn_stdout.log")
    echo "Extracted lnL = $lnL"

# Number of free parameters: k = S*M + S^2 -1
    k=$(awk -v S=$S -v M=$M 'BEGIN{print S*M + S*S - 1}')

    # Compute AIC and BIC
    AIC=$(awk -v k=$k -v lnL=$lnL 'BEGIN{print 2*k - 2*lnL}')
    BIC=$(awk -v k=$k -v lnL=$lnL -v n=$n 'BEGIN{print log(n)*k - 2*lnL}')

    # Append to table
    echo -e "${S}\t${lnL}\t${k}\t${AIC}\t${BIC}" >> "$AIC_BIC_FILE"
done

echo "Done! AIC/BIC table written to $AIC_BIC_FILE"

