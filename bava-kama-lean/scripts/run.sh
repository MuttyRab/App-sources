#!/usr/bin/env bash
# Regenerate the reference layer and the Mishnah comparison, then rebuild.
# A new fault in the data breaks `Refs.faults` (or a per-perek theorem) and fails the build.
set -euo pipefail
mkdir -p out
python3 -I scripts/refs.py out/refs.json
python3 -I scripts/gen_lean.py out/refs.json BavaKama/Refs
python3 -I scripts/mishnah_cmp.py out/mishnah_diff.json
python3 -I scripts/mishnah_classify.py out/mishnah_diff.json > /dev/null
python3 -I scripts/mishnah_triage.py out/mishnah_diff.json audit/mishnah_diff.tsv
lake build
