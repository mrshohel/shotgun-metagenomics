#!/bin/bash
# =============================================================
# STEP 6: MetaSPAdes Assembly (Host-Removed Reads)
# =============================================================

set -euo pipefail
THREADS=30

ROOT_DIR="$PWD/downloads"

echo "🚀 STARTING MetaSPAdes ASSEMBLY"

for SAMPLE_DIR in "$ROOT_DIR"/*/; do
    [[ -d "$SAMPLE_DIR" ]] || continue

    SAMPLE=$(basename "$SAMPLE_DIR")
    HOST_DIR="${SAMPLE_DIR}/host_removed"

    READ1_ORIG="${HOST_DIR}/${SAMPLE}_rmHost.fq.1.gz"
    READ2_ORIG="${HOST_DIR}/${SAMPLE}_rmHost.fq.2.gz"

    if [[ ! -f "$READ1_ORIG" || ! -f "$READ2_ORIG" ]]; then
        echo "❌ Missing reads for $SAMPLE — skipping"
        continue
    fi

    OUTPUT_DIR="${SAMPLE_DIR}/spades"

    if [[ -d "$OUTPUT_DIR" ]]; then
        echo "⚠️  SPAdes already exists for $SAMPLE — skipping"
        continue
    fi

    echo "▶ SAMPLE: $SAMPLE"
    echo "🚀 Running MetaSPAdes with $THREADS threads"

    mkdir -p "$OUTPUT_DIR"

    # ---------- TEMP SYMLINKS (SPAdes-safe names) ----------
    TMP_R1="${HOST_DIR}/${SAMPLE}_1.fq.gz"
    TMP_R2="${HOST_DIR}/${SAMPLE}_2.fq.gz"

    ln -sf "$READ1_ORIG" "$TMP_R1"
    ln -sf "$READ2_ORIG" "$TMP_R2"

    /home/lfgp/miniconda3/envs/rnaseq/bin/spades.py \
        --meta \
        -1 "$TMP_R1" \
        -2 "$TMP_R2" \
        -o "$OUTPUT_DIR" \
        --threads "$THREADS"

    # ---------- CLEANUP ----------
    rm -f "$TMP_R1" "$TMP_R2"

    echo "✅ MetaSPAdes completed for $SAMPLE"
    echo "--------------------------------------------"

done

echo "🎉 MetaSPAdes ASSEMBLY COMPLETED FOR ALL SAMPLES"

