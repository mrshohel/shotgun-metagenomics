#!/usr/bin/env python3
# ============================================================
# Build taxonomy-based Newick tree from Bracken species
# Compatible with Python 3.11 (no ete3 web plugin)
# ============================================================

from ete3.ncbi_taxonomy.ncbiquery import NCBITaxa
import glob
import sys

BRACKEN_PATTERN = "*/taxonomy/*_bracken_species.txt"
OUTPUT_TREE = "taxonomy_tree.nwk"

# ------------------------------------------------------------
# Step 1: Collect species names
# ------------------------------------------------------------
species = set()

for f in glob.glob(BRACKEN_PATTERN):
    with open(f) as fh:
        next(fh)  # skip header
        for line in fh:
            name = line.strip().split("\t")[0]
            if name and name.lower() not in {"unclassified", "root"}:
                species.add(name)

print(f"🧾 Total unique species: {len(species)}")

if not species:
    print("❌ No species found. Exiting.")
    sys.exit(1)

# ------------------------------------------------------------
# Step 2: Load NCBI taxonomy
# ------------------------------------------------------------
ncbi = NCBITaxa()

# ------------------------------------------------------------
# Step 3: Resolve species names → taxids
# ------------------------------------------------------------
name2taxid = ncbi.get_name_translator(list(species))

taxids = set()
for ids in name2taxid.values():
    taxids.update(ids)

print(f"🧬 Resolved taxids: {len(taxids)}")

if not taxids:
    print("❌ No taxids resolved. Exiting.")
    sys.exit(1)

# ------------------------------------------------------------
# Step 4: Build taxonomy topology
# ------------------------------------------------------------
tree = ncbi.get_topology(list(taxids), intermediate_nodes=True)

# ------------------------------------------------------------
# Step 5: Write Newick tree
# ------------------------------------------------------------
tree.write(outfile=OUTPUT_TREE)

print(f"🎉 Taxonomy tree written to: {OUTPUT_TREE}")

