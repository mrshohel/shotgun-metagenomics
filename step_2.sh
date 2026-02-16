#!/bin/bash
# =============================================================
# STEP 2: HOST REMOVAL (Bowtie2)
# =============================================================

set -euo pipefail
THREADS=30

# -------------------- TOOLS --------------------
BOWTIE2="/home/lfgp/miniconda3/envs/rnaseq/bin/bowtie2"  # Correct path to Bowtie2 executable

# -------------------- DATABASES --------------------
BOWTIE2_HOST_INDEX="/media/lfgp/GEBT/mgenomics_DB/index/index"

READ1_SUFFIX="_rmHost.1.fq.gz"
READ2_SUFFIX="_rmHost.2.fq.gz"

echo "🚀 STARTING HOST REMOVAL (Bowtie2)"

find . -type f -name "*${READ1_SUFFIX}" | while read R1; do
    DIR=$(dirname "$R1")
    SAMPLE=$(basename "$R1" "$READ1_SUFFIX")
    R2="${DIR}/${SAMPLE}${READ2_SUFFIX}"

    echo "▶ SAMPLE: $SAMPLE"

    # -------------------- DIRECTORIES --------------------
    HOST_DIR="${DIR}/host_removed"
    mkdir -p "$HOST_DIR"

    # ====================================================
    # STEP 2: HOST REMOVAL (Bowtie2)
    # ====================================================
    NOHOST_PREFIX="${HOST_DIR}/${SAMPLE}_rmHost.fq.gz"
    NOHOST_R1="${HOST_DIR}/${SAMPLE}_rmHost.1.fq.gz"
    NOHOST_R2="${HOST_DIR}/${SAMPLE}_rmHost.2.fq.gz"

    # Run Bowtie2 to remove host reads
    $BOWTIE2 -x "$BOWTIE2_HOST_INDEX" \
        -1 "$R1" -2 "$R2" \
        --very-sensitive -p "$THREADS" \
        --un-conc-gz "$NOHOST_PREFIX" \
        -S /dev/null \
        2>&1 | tee "${HOST_DIR}/${SAMPLE}_bowtie2.log"

    echo "✅ COMPLETED HOST REMOVAL for $SAMPLE"
done

echo "🎉 HOST REMOVAL COMPLETED FOR ALL SAMPLES"

