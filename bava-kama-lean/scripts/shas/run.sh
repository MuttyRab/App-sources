#!/usr/bin/env bash
# Regenerate the Shas audit from Sefaria data in data/ (see scripts/fetch.sh for the Tanakh,
# scripts/shas/fetch.py for the rest), then build each Lean module on its own.
set -euo pipefail
cd "$(dirname "$0")/../.."
mkdir -p out data/shas
python3 -B -I scripts/shas/fetch.py data/shas scripts/shas/tractates.json
python3 -B -I scripts/shas/shas_refs.py data/shas out/refs.jsonl
python3 -B -I scripts/shas/triage.py out/refs.jsonl out/faults.json
python3 -B -I scripts/shas/shas_gen.py out/refs.jsonl BavaKama/Shas 1500 data/shas
python3 -B -I scripts/shas/mishnah3.py data/shas out/mishnah3.json
python3 -B -I scripts/shas/ledger.py data/shas
scripts/shas/build.sh
