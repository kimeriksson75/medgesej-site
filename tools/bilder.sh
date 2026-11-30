#!/bin/sh
# Gör mindre varianter och WebP av fotona, för <picture> med srcset på sajten.
# Kör efter att ett foto i site/bilder/ har bytts: tools/bilder.sh foto-gata foto-volvo
# Kräver cwebp (brew install webp). sips finns i macOS.
set -e
cd "$(dirname "$0")/../site/bilder"
for f in "${@:-foto-gata foto-volvo}"; do
  for name in $f; do
    cwebp -quiet -q 78 "$name.jpg" -o "$name.webp"
    for w in 800 1200; do
      cwebp -quiet -q 78 -resize "$w" 0 "$name.jpg" -o "$name-$w.webp"
      sips -s format jpeg -s formatOptions 80 --resampleWidth "$w" "$name.jpg" --out "$name-$w.jpg" >/dev/null
    done
  done
done
