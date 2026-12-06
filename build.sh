#!/usr/bin/env bash
# Rebuild the BattleScribe data from Warlord's army list PDFs.
# Usage: ./build.sh [--public]    (put the K47_Army-List_*.pdf files in source/ first)
#   --public  leave Warlord's rules text out of the data (names, stats, points and options only)
set -euo pipefail
cd "$(dirname "$0")"
for pdf in source/K47_Army-List_*.pdf; do
  pdftotext -layout "$pdf" "${pdf%.pdf}.txt" 2>/dev/null
done
python3 -I tools/parse_lists.py source/units.json source/K47_Army-List_*.txt
mkdir -p data
python3 -I tools/generate.py source/units.json data "$@"
python3 -I tools/check_refs.py data
python3 -I tools/simulate.py
