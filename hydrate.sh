#!/usr/bin/env bash
# Usage: ./hydrate.sh DOI GITHUB_URL
set -euo pipefail
DOI="${1:-10.5281/zenodo.REPLACE_ME}"
URL="${2:-https://github.com/ChristopherHalls/threshold-hypothesis}"
sed -i.bak "s|10\.5281/zenodo\.XXXXXXX|${DOI}|g" m1_full.tex
sed -i.bak "s|https://github.com/ChristopherHalls/threshold-hypothesis|${URL}|g" m1_full.tex
echo "Updated DOI -> ${DOI}"
echo "Updated GitHub URL -> ${URL}"
