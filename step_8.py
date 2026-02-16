#!/usr/bin/env python3
import os
import glob
import pandas as pd

# ============================================================
# CONFIG
# ============================================================

ROOT_DIR = "downloads"

BRACKEN_PATTERN = f"{ROOT_DIR}/*/taxonomy/*_bracken_species.txt"
BRACKEN_OUTPUT = "combined_bracken_species.tsv"

ARG_PATTERN = f"{ROOT_DIR}/*/ARG_results/*_ARG.txt"
ARG_OUTPUT = "combined_ARG_by_family.tsv"

# ============================================================
# BRACKEN MERGE
# ============================================================

def merge_bracken():
    print("\n🔍 Searching for Bracken species files...")
    files = sorted(glob.glob(BRACKEN_PATTERN))

    if not files:
        print("⚠️ No Bracken files found. Skipping Bracken merge.")
        return

    print(f"📁 Found {len(files)} Bracken files")
    dfs = []

    for f in files:
        sample = os.path.basename(os.path.dirname(os.path.dirname(f)))
        df = pd.read_csv(f, sep="\t")

        if "fraction_total_reads" not in df.columns:
            print(f"⚠️ Missing fraction_total_reads in {f}")
            continue

        df = df[["name", "fraction_total_reads"]]
        df = df.rename(columns={"fraction_total_reads": sample})
        dfs.append(df)

        print(f"✅ Loaded Bracken: {sample}")

    if not dfs:
        print("❌ No valid Bracken files processed.")
        return

    merged = dfs[0]
    for df in dfs[1:]:
        merged = pd.merge(merged, df, on="name", how="outer")

    merged.fillna(0, inplace=True)
    merged.to_csv(BRACKEN_OUTPUT, sep="\t", index=False)

    print(f"\n🎉 Bracken merge completed → {BRACKEN_OUTPUT}")
    print(f"🧾 Taxa: {len(merged)} | Samples: {len(dfs)}")

# ============================================================
# ARG MERGE (FIXED FOR *_ARG.txt)
# ============================================================

def merge_arg():
    print("\n🔍 Searching for ARG files...")
    files = sorted(glob.glob(ARG_PATTERN))

    if not files:
        print("⚠️ No ARG files found. Skipping ARG merge.")
        return

    print(f"📁 Found {len(files)} ARG files")
    dfs = []

    for f in files:
        sample = os.path.basename(f).replace("_ARG.txt", "")
        df = pd.read_csv(f, sep="\t")

        if "AMR Gene Family" not in df.columns:
            print(f"⚠️ Missing AMR Gene Family column in {f}")
            continue

        collapsed = (
            df.groupby("AMR Gene Family")
              .size()
              .reset_index(name=sample)
        )

        dfs.append(collapsed)
        print(f"✅ Processed ARGs: {sample}")

    if not dfs:
        print("❌ No valid ARG files processed.")
        return

    merged = dfs[0]
    for df in dfs[1:]:
        merged = pd.merge(merged, df, on="AMR Gene Family", how="outer")

    merged.fillna(0, inplace=True)
    merged.iloc[:, 1:] = merged.iloc[:, 1:].astype(int)
    merged.to_csv(ARG_OUTPUT, sep="\t", index=False)

    print(f"\n🎉 ARG merge completed → {ARG_OUTPUT}")
    print(f"🧾 ARG families: {len(merged)} | Samples: {len(dfs)}")

# ============================================================
# MAIN
# ============================================================

def main():
    print("🚀 Starting combined taxonomy + ARG merge")
    print(f"📍 Working directory: {os.getcwd()}")

    merge_bracken()
    merge_arg()

    print("\n✅ All merges completed successfully")

if __name__ == "__main__":
    main()

