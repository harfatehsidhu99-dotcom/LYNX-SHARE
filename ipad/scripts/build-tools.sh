#!/usr/bin/env bash
# CI only: ninja, and ccache as its authors' own macOS binary. Homebrew has no ready-made ccache for the Intel runner and
# builds LLVM and Rust for it, which takes hours.
#   ipad/scripts/build-tools.sh <folder>     (the folder is put on the PATH of the later steps)
set -euo pipefail
version=4.14.4
sha256=de1429cbcd37d761c5b01153aa99f6f7df7b9a6796d0bd6661bea72782954c72
out="${1:?usage: build-tools.sh <folder>}"
command -v ninja > /dev/null || brew install ninja
if ! command -v ccache > /dev/null; then
  mkdir -p "$out"
  curl -fsSL --retry 3 -o "$out/ccache.tar.gz" "https://github.com/ccache/ccache/releases/download/v$version/ccache-$version-darwin.tar.gz"
  echo "$sha256  $out/ccache.tar.gz" | shasum -a 256 -c -
  tar xzf "$out/ccache.tar.gz" -C "$out" --strip-components 1
  echo "$out" >> "$GITHUB_PATH"
  export PATH="$out:$PATH"
fi
echo "ninja $(ninja --version), $(ccache --version | head -1)"
