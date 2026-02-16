#!/bin/bash
# =============================================================
# FASTQC (Step 1) ONLY
# =============================================================

set -euo pipefail
THREADS=30

# -------------------- TOOLS --------------------
FASTQC=fastqc

READ1_SUFFIX="_rmHost.1.fq.gz"
READ2_SUFFIX="_rmHost.2.fq.gz"

echo "🚀 STARTING FASTQC"

find . -type f -name "*${READ1_SUFFIX}" | while read R1; do
    DIR=$(dirname "$R1")
    SAMPLE=$(basename "$R1" "$READ1_SUFFIX")
    R2="${DIR}/${SAMPLE}${READ2_SUFFIX}"

    echo "▶ SAMPLE: $SAMPLE"

    # -------------------- DIRECTORIES --------------------
    FASTQC_DIR="${DIR}/fastqc"
    mkdir -p "$FASTQC_DIR"

    # ====================================================
    # STEP 1: FASTQC
    # ====================================================
    $FASTQC -t "$THREADS" -o "$FASTQC_DIR" "$R1" "$R2"

    echo "✅ COMPLETED FASTQC for $SAMPLE"
done

echo "🎉 FASTQC COMPLETED FOR ALL SAMPLES"
