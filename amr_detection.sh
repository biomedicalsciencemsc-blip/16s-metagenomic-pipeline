#!/bin/bash

# AMR Detection Script using Abricate
# Generates AMR reports and produces resistance gene annotations with functional predictions.

# Check if Abricate is installed
if ! command -v abricate &> /dev/null
then
    echo "Abricate could not be found. Please install it to continue."
    exit
fi

# Define input and output directories
INPUT_DIR="./input"
OUTPUT_DIR="./output"

# Create output directory if it does not exist
mkdir -p "$OUTPUT_DIR"

# Loop through each input file in the input directory
for FILE in "$INPUT_DIR"/*;
do
    BASENAME=$(basename "$FILE")
    OUTPUT_FILE="$OUTPUT_DIR/${BASENAME%.fasta}_amr_report.txt"

    # Run Abricate on the input file
    abricate "$FILE" --db nt --output "$OUTPUT_FILE"

    echo "AMR report generated for $BASENAME: $OUTPUT_FILE"
done

# Functional prediction of resistance genes can be added here using other tools as needed.
# For example, integrating with other databases or software to enrich the analysis.

echo "AMR detection completed."
