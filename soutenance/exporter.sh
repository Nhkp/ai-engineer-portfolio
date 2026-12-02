#!/usr/bin/env bash
set -euo pipefail

slides_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
browser=${CHROMIUM:-chromium}
command -v "$browser" >/dev/null
command -v pdfinfo >/dev/null

export_dir=$(mktemp -d "$slides_dir/export.XXXXXX")
trap 'rm -rf -- "$export_dir"' EXIT

for document in carte-mentale presentation; do
    expected=1
    if [[ $document == presentation ]]; then expected=12; fi
    "$browser" --headless --no-pdf-header-footer \
        --user-data-dir="$export_dir/profil" \
        --print-to-pdf="$export_dir/$document.pdf" "file://$slides_dir/$document.html"
    pages=$(LC_ALL=C pdfinfo "$export_dir/$document.pdf" | awk '/^Pages:/ { print $2 }')
    if [[ $pages != "$expected" ]]; then
        printf '%s.pdf — %s page(s) au lieu de %s\n' "$document" "$pages" "$expected" >&2
        exit 1
    fi
    printf '%s.pdf — %s page(s)\n' "$document" "$pages"
done

if [[ ${1:-} != --check ]]; then
    mv -- "$export_dir"/{carte-mentale,presentation}.pdf "$slides_dir/"
fi
