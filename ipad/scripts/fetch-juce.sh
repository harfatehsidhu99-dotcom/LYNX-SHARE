#!/usr/bin/env bash
# Downloads upstream's JUCE version and checks its SHA-256.
#   ipad/scripts/fetch-juce.sh <folder>
set -euo pipefail
version=8.0.4
sha256=0effe9823a6fd8a4f98e5c08be7d308350e417b2d15dcf34011e778fefbbf005
out="${1:?usage: fetch-juce.sh <folder>}"
archive="$(mktemp)"
trap 'rm -f "$archive"' EXIT
curl -fsSL --retry 3 -o "$archive" "https://github.com/juce-framework/JUCE/archive/refs/tags/$version.tar.gz"
echo "$sha256  $archive" | shasum -a 256 -c -
mkdir -p "$out"
tar xzf "$archive" -C "$out" --strip-components 1
