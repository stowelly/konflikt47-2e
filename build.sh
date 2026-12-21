#!/usr/bin/env bash
# Rebuild the BattleScribe data from Warlord's army list PDFs.
# Usage: ./build.sh [--public]    (put the K47_Army-List_*.pdf files, the Konflikt47_Quick_Reference_*.pdf and
#                                  the free rulebook PDF saved as Konflikt_47_Core_Rulebook_2025.pdf in source/ first; needs pdftotext and PyMuPDF)
#   --public  leave Warlord's rules text out of the data (names, stats, points, options and page references only)
set -euo pipefail
cd "$(dirname "$0")"
for pdf in source/K47_Army-List_*.pdf; do
  pdftotext -layout "$pdf" "${pdf%.pdf}.txt" 2>/dev/null
done
python3 -I tools/parse_lists.py source/units.json source/K47_Army-List_*.txt
for qr in source/Konflikt47_Quick_Reference_*.pdf; do
  pdftotext -layout "$qr" "${qr%.pdf}.txt" 2>/dev/null
  python3 -I tools/parse_weapons.py "${qr%.pdf}.txt" source/weapons.json > /dev/null
done
for rb in source/Konflikt_47_Core_Rulebook*.pdf; do
  [ -e "$rb" ] && python3 -I tools/parse_rulebook.py "$rb" source/rulebook.json
done
python3 -I tools/generate.py source/units.json . "$@"
tools/validate.sh
