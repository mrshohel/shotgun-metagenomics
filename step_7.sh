#!/bin/bash
# =============================================================
# Step 7: ARG Detection (RGI / CARD)
# Uses MetaSPAdes contigs: spades/contigs.fasta
# =============================================================

set -euo pipefail

ROOT_DIR="$PWD/downloads"   # ✅ matches Step 6 logic
THREADS=30

echo "🚀 STARTING ARG DETECTION (RGI / CARD)"

for SAMPLE_DIR in "$ROOT_DIR"/*/; do
    [[ -d "$SAMPLE_DIR" ]] || continue

    SAMPLE=$(basename "$SAMPLE_DIR")

    # ✅ Correct SPAdes contig path
    CONTIG_FILE="${SAMPLE_DIR}/spades/contigs.fasta"

    if [[ ! -f "$CONTIG_FILE" ]]; then
        echo "❌ Missing contigs.fasta for $SAMPLE — skipping"
        continue
    fi

    OUTPUT_DIR="${SAMPLE_DIR}/ARG_results"

    # Clean old results if present
    if [[ -d "$OUTPUT_DIR" ]]; then
        echo "⚠️  Removing existing ARG_results for $SAMPLE"
        rm -rf "$OUTPUT_DIR"
    fi
    mkdir -p "$OUTPUT_DIR"

    echo "▶ SAMPLE: $SAMPLE"
    echo "🧬 Running RGI with $THREADS threads"

    rgi main \
        --input_sequence "$CONTIG_FILE" \
        --input_type contig \
        --alignment_tool DIAMOND \
        --clean \
        --num_threads "$THREADS" \
        --output_file "${OUTPUT_DIR}/${SAMPLE}_ARG"

    echo "✅ ARG detection completed for $SAMPLE"
    echo "--------------------------------------------"
done

echo "🎉 ARG DETECTION COMPLETED FOR ALL SAMPLES"

