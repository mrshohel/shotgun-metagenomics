#!/bin/bash
# =============================================================
# STEP 4: BRACKEN - Species-Level Abundance Estimation
# =============================================================

set -euo pipefail
THREADS=30

# -------------------- DATABASE --------------------
KRAKEN_DB="/media/lfgp/GEBT/mgenomics_DB/databases/kraken2"

echo "🚀 STARTING BRACKEN SPECIES-LEVEL ABUNDANCE ESTIMATION"

find . -type f -name "*_kraken2.report" | while read -r REPORT; do

    TAX_DIR=$(dirname "$REPORT")                 # DPxxxx/taxonomy
    SAMPLE=$(basename "$REPORT" "_kraken2.report")

    echo "▶ SAMPLE: $SAMPLE"

    BRACKEN_OUT="${TAX_DIR}/${SAMPLE}_bracken_species.txt"

    /home/lfgp/miniconda3/envs/rnaseq/bin/bracken \
        -d "$KRAKEN_DB" \
        -i "$REPORT" \
        -o "$BRACKEN_OUT" \
        -r 150 \
        -l S

    echo "✅ COMPLETED Bracken for $SAMPLE"
done

echo "🎉 BRACKEN COMPLETED FOR ALL SAMPLES"

