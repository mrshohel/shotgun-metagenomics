#!/bin/bash

# Loop through all *.1.fq.gz files
for file in *.1.fq.gz; do
  # Extract the base name before ".1.fq.gz"
  base="${file%.1.fq.gz}"

  # Extract the sample ID (remove everything after the first underscore)
  sample_id="${base%%_*}"

  # Create a folder named after the sample ID
  mkdir -p "$sample_id"

  # Move both paired files into that folder
  mv "${base}.1.fq.gz" "$sample_id/" 2>/dev/null
  mv "${base}.2.fq.gz" "$sample_id/" 2>/dev/null
done
