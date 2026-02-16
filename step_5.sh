#!/bin/bash
# =============================================================
# STEP 5: KRONA - Taxonomy Visualization
# =============================================================

set -euo pipefail

echo "🚀 STARTING KRONA TAXONOMY VISUALIZATION"

find . -type f -name "*_kraken2.report" | while read -r KRAKEN_REP; do

    TAX_DIR=$(dirname "$KRAKEN_REP")                 # DPxxxx/taxonomy
    SAMPLE=$(basename "$KRAKEN_REP" "_kraken2.report")

    BRACKEN_OUT="${TAX_DIR}/${SAMPLE}_bracken_species.txt"

    echo "▶ SAMPLE: $SAMPLE"

    # -------------------- KRONA FROM KRAKEN2 --------------------
    /home/lfgp/miniconda3/envs/rnaseq/bin/ktImportTaxonomy \
        "$KRAKEN_REP" \
        -o "${TAX_DIR}/${SAMPLE}_kraken_krona.html"

    # -------------------- KRONA FROM BRACKEN --------------------
    if [[ -f "$BRACKEN_OUT" ]]; then
        /home/lfgp/miniconda3/envs/rnaseq/bin/ktImportText \
            "$BRACKEN_OUT" \
            -o "${TAX_DIR}/${SAMPLE}_bracken_krona.html"
    else
        echo "⚠️  Bracken output missing for $SAMPLE — skipping Bracken Krona"
    fi

    echo "✅ COMPLETED Krona for $SAMPLE"
done

echo "🎉 KRONA COMPLETED FOR ALL SAMPLES"

