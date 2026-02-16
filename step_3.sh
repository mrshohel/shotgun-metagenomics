#!/bin/bash
# =============================================================
# STEP 3: Kraken2 Taxonomy Classification
# =============================================================

set -euo pipefail
THREADS=30

KRAKEN_DB="/media/lfgp/GEBT/mgenomics_DB/databases/kraken2"

READ1_SUFFIX="_rmHost.fq.1.gz"
READ2_SUFFIX="_rmHost.fq.2.gz"

echo "🚀 STARTING Kraken2 TAXONOMY CLASSIFICATION"

find . -type f -name "*${READ1_SUFFIX}" | while read -r R1; do

    HOST_DIR=$(dirname "$R1")              # DPxxxx/host_removed
    SAMPLE_DIR=$(dirname "$HOST_DIR")      # DPxxxx
    SAMPLE=$(basename "$R1" "$READ1_SUFFIX")

    R2="${HOST_DIR}/${SAMPLE}${READ2_SUFFIX}"

    if [[ ! -f "$R2" ]]; then
        echo "❌ Missing pair for $SAMPLE — skipping"
        continue
    fi

    echo "▶ SAMPLE: $SAMPLE"

    # -------------------- OUTPUT DIR (FIXED) --------------------
    TAX_DIR="${SAMPLE_DIR}/taxonomy"
    mkdir -p "$TAX_DIR"

    KRAKEN_OUT="${TAX_DIR}/${SAMPLE}_kraken2.out"
    KRAKEN_REP="${TAX_DIR}/${SAMPLE}_kraken2.report"

    /home/lfgp/miniconda3/envs/rnaseq/bin/kraken2 \
        --db "$KRAKEN_DB" \
        --paired "$R1" "$R2" \
        --threads "$THREADS" \
        --use-names \
        --report "$KRAKEN_REP" \
        --output "$KRAKEN_OUT"

    echo "✅ COMPLETED Kraken2 for $SAMPLE"
done

echo "🎉 Kraken2 COMPLETED FOR ALL SAMPLES"

