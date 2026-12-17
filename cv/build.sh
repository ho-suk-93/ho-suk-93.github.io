#!/bin/sh
# Rebuild assets/cv/CV.pdf from _data/cv.yml.
#
#   sh cv/build.sh
#
# Needs curl and either the Typst CLI (https://typst.app, e.g. `brew install typst`)
# or the Typst Python package (`pip install typst`). Fonts are downloaded once
# into cv/fonts/ (git-ignored) so the PDF looks the same on every machine.
set -eu
cd "$(dirname "$0")/.."

FONTS=cv/fonts
mkdir -p "$FONTS"

fetch() { # url file
  [ -s "$FONTS/$2" ] || { echo "downloading $2"; curl -fsSL -o "$FONTS/$2" "$1"; }
}

GF=https://raw.githubusercontent.com/google/fonts/main/ofl
PLEX=https://raw.githubusercontent.com/IBM/plex/%40ibm/plex-sans%401.1.0/packages/plex-sans/fonts/complete/ttf

for w in Medium SemiBold; do
  fetch "$GF/barlowsemicondensed/BarlowSemiCondensed-$w.ttf" "BarlowSemiCondensed-$w.ttf"
done
for w in Regular Italic Medium SemiBold Bold; do
  fetch "$PLEX/IBMPlexSans-$w.ttf" "IBMPlexSans-$w.ttf"
done
for w in Regular Medium SemiBold; do
  fetch "$GF/ibmplexsanskr/IBMPlexSansKR-$w.ttf" "IBMPlexSansKR-$w.ttf"
done

OUT=assets/cv/CV.pdf
mkdir -p "$(dirname "$OUT")"
if command -v typst >/dev/null 2>&1; then
  typst compile --root . --font-path "$FONTS" --ignore-system-fonts cv/cv.typ "$OUT"
else
  python3 -c "import typst; typst.compile('cv/cv.typ', output='$OUT', root='.', font_paths=['$FONTS'], ignore_system_fonts=True)"
fi
echo "wrote $OUT"
