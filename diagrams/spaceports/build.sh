#!/usr/bin/env bash
# Rebuild the article SVGs. Figures use a transparent page and plain text fills,
# matching the distance-to-the-moon diagrams. Dark mode inverts them in the page.
set -euo pipefail
root="$(cd "$(dirname "$0")/../.." && pwd)"
out="$root/content/images/posts/general/spaceports"
mkdir -p "$out"

typst compile "$root/diagrams/spaceports/latitude.typ" "$out/latitude.svg"
typst compile "$root/diagrams/spaceports/launch-profiles.typ" "$out/launch-profiles.svg"
