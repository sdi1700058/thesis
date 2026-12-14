#!/usr/bin/env bash
# Build the three PDFs (thesis, related work drafts, outline) into build/,
# copy them to pdf/ with a preview image for the README, and pack thesis.zip
# for Overleaf.
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"
# On Sherlock, xelatex needs the fontconfig library of this module.
module load system fontconfig/2.12.4 texlive/2019 >/dev/null 2>&1 || true
unset FONTCONFIG_FILE

for f in Arial "Arial Bold" "Arial Italic" "Arial Bold Italic"; do
  [ -f "dependencies/arial/fonts/$f.ttf" ] || { echo "missing: dependencies/arial/fonts/$f.ttf"; exit 1; }
done

mkdir -p build pdf
for doc in thesis abstract introduction methodology related-work outline; do
  latexmk -interaction=nonstopmode -halt-on-error "$doc.tex" >"build/$doc-latexmk.log" 2>&1 \
    || { tail -30 "build/$doc-latexmk.log"; exit 1; }
  command grep -E "Warning: Citation|undefined" "build/$doc.log" | sort -u || true
  cp "build/$doc.pdf" "pdf/$doc.pdf"
  echo "built: pdf/$doc.pdf"
done

# Preview of the first page of the thesis and of the Related Work chapter.
pdftoppm=$(command -v pdftoppm || echo /share/software/user/open/poppler/0.47.0/bin/pdftoppm)
pdftotext=$(command -v pdftotext || echo /share/software/user/open/poppler/0.47.0/bin/pdftotext)
if [ -x "$pdftoppm" ] && [ -x "$pdftotext" ]; then
  "$pdftoppm" -r 60 -png -singlefile -f 1 -l 1 pdf/thesis.pdf pdf/preview-cover
  n=$("$pdftotext" -layout pdf/thesis.pdf - | awk 'BEGIN{RS="\f"} /RELATED WORK/ && !/CONTENTS/ && !n {n=NR} END{print n}')
  [ -n "$n" ] && "$pdftoppm" -r 60 -png -singlefile -f "$n" -l "$n" pdf/thesis.pdf pdf/preview-related-work
fi

rm -f build/thesis.zip
zip -q -r -X build/thesis.zip thesis.tex abstract.tex introduction.tex methodology.tex related-work.tex outline.tex refs.bib \
  dithesis.cls latexmkrc emblems dependencies LICENSE-dithesis
echo "packed: build/thesis.zip"
