# shotgun-metagenomics
Automated shotgun metagenomics pipeline for host read removal, taxonomic classification, abundance estimation, and interactive visualization using Bowtie2, Kraken2, Bracken, and Krona with statistical summary logging.


# 🧬 Shotgun Metagenomics Analysis Pipeline

(Bowtie2 · Kraken2 · Bracken · Krona)

A reproducible, automated workflow for shotgun metagenomic sequencing analysis integrating host read removal, taxonomic classification, abundance estimation, and interactive visualization.

---

## 📖 Overview

This pipeline processes paired-end shotgun metagenomic sequencing data using established bioinformatics tools. It performs host depletion, microbial taxonomic profiling, abundance correction, and visualization while generating per-sample statistical summaries.

The workflow is suitable for clinical, environmental, and microbiome-based metagenomics studies.

---

## 🔬 Workflow

1. 🧹 **Host Read Removal**

   * Bowtie2 alignment against host genome
   * Removal of host-aligned reads
   * Logging of total reads and alignment rate

2. 🧪 **Taxonomic Classification**

   * Kraken2 classification using reference database
   * Generation of classification report and output
   * Logging of classified and unclassified reads

3. 📊 **Krona Visualization (Kraken2)**

   * Interactive hierarchical taxonomy visualization

4. 🧮 **Abundance Estimation**

   * Bracken species-level abundance correction

5. 🌐 **Krona Visualization (Bracken)**

   * Interactive abundance-based taxonomy visualization

6. 📄 **Per-Sample Statistical Summary**

   * Total reads
   * Host alignment rate
   * Classified/unclassified read counts
   * Output file tracking

---

## ⚙️ Requirements

* 🧬 Bowtie2
* 🧪 Kraken2
* 🧮 Bracken
* 🌐 Krona Tools
* 🐧 Linux/Unix environment
* Reference databases (host genome index + Kraken2 database)

---

## 📁 Input

* Paired-end FASTQ files (`*_rmHost.1.fq.gz` and `*_rmHost.2.fq.gz`)
* Host genome Bowtie2 index
* Kraken2 reference database

---

## 📊 Output (Per Sample)

* 🧹 Host alignment log (`*_bowtie2.log`)
* 🧪 Kraken2 report and classification output
* 🧮 Bracken abundance file
* 🌐 Krona HTML reports
* 📄 Summary statistics file (`*_summary.txt`)

All outputs are generated automatically within each sample directory.

---
