#!/usr/bin/env bash
# Render the site. christianporras_cv.pdf is the CV that actually gets
# published — if it's present, it's used as-is (Quarto copies it into
# docs/ automatically because cv.qmd links to it). cv-full.qmd is only
# built as a fallback when christianporras_cv.pdf is missing.
set -euo pipefail
cd "$(dirname "$0")"

if [ ! -f christianporras_cv.pdf ]; then
  echo "christianporras_cv.pdf not found — building it from cv-full.qmd"
  quarto render cv-full.qmd
  mv -f docs/cv-full.pdf christianporras_cv.pdf
fi

quarto render
