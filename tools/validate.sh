#!/usr/bin/env bash
# Validate the data files: BattleScribe 2.03 schema, unique ids and resolvable references, and sample build costs.
# Usage: tools/validate.sh   (run from anywhere; needs xmllint, curl and Python 3)
set -euo pipefail
cd "$(dirname "$0")/.."
XSD_URL="https://raw.githubusercontent.com/WarHub/wham/286a8a6cf9a20d82907630026c9d14aecb111dcd/src/dataformat/xml/schema/v2_03/Catalogue.xsd"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
curl -sfL "$XSD_URL" -o "$tmp/Catalogue.xsd"
# The schema file declares both root elements in the catalogue namespace, so check the .gst under that namespace.
sed 's#gameSystemSchema#catalogueSchema#' Konflikt_47_2e.gst > "$tmp/gst.xml"
xmllint --noout --schema "$tmp/Catalogue.xsd" "$tmp/gst.xml" ./*.cat
python3 -I tools/check_refs.py .
python3 -I tools/simulate.py
