# shotgun-metagenomics
Automated shotgun metagenomics pipeline for host read removal, taxonomic classification, abundance estimation, and interactive visualization using Bowtie2, Kraken2, Bracken, and Krona with statistical summary logging.

This repository contains a fully automated bash pipeline for shotgun metagenomics analysis that performs:

Host read removal using Bowtie2

Taxonomic classification using Kraken2

Species-level abundance estimation using Bracken

Interactive visualization with Krona

Per-sample statistical summary logging

🔬 Workflow Overview

Step 1: Host Depletion

Aligns paired-end reads against host genome using Bowtie2

Removes host-aligned reads

Logs total reads and host alignment rate

Step 2: Taxonomic Classification

Classifies non-host reads using Kraken2

Generates classification report and output

Logs classified and unclassified read counts

Step 3: Visualization (Kraken2)

Generates interactive Krona HTML report

Step 4: Abundance Estimation

Runs Bracken for species-level abundance correction

Step 5: Visualization (Bracken)

Generates Krona visualization based on Bracken output

📊 Outputs Generated Per Sample

Host alignment log

Kraken2 report and classification output

Bracken abundance file

Krona interactive HTML reports

Statistical summary file (*_summary.txt)

⚙️ Tools Used

Bowtie2

Kraken2

Bracken

Krona Tools

Bash scripting

🚀 Features

Multi-threaded processing

Automatic sample detection

Per-sample logging

Statistical summary extraction

Ready for large-scale metagenomics projects
