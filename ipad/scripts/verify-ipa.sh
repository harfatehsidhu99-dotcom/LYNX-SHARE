#!/usr/bin/env bash
# Checks that an IPA is a real iPad device build: layout, Info.plist, and every Mach-O file is arm64 for iOS.
# It does not prove that the app starts: only a device does. macOS with Xcode only.
#   ipad/scripts/verify-ipa.sh <file.ipa>
set -euo pipefail

ipa="${1:?usage: verify-ipa.sh <file.ipa>}"
here="$(cd "$(dirname "$0")" && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
unzip -q "$ipa" -d "$work"

fail=0
bad() { echo "error: $*"; fail=1; }

app="$(find "$work/Payload" -maxdepth 1 -name '*.app' -print -quit)"
[[ -n "$app" ]] || { echo "error: no Payload/*.app in $ipa"; exit 1; }

python3 "$here/ipad_plist.py" check "$app/Info.plist" || fail=1
exe="$(plutil -extract CFBundleExecutable raw "$app/Info.plist")"
[[ -x "$app/$exe" ]] || bad "no executable $exe in the bundle"
board="$(plutil -extract UILaunchStoryboardName raw "$app/Info.plist")"
[[ -d "$app/$board.storyboardc" ]] || bad "the launch screen $board is not compiled"
[[ -f "$app/Assets.car" ]] || bad "the icon is not compiled"
grep -q CFBundlePrimaryIcon "$app/Info.plist" || bad "Info.plist names no icon"
raw="$(find "$app" -name '*.storyboard' -o -name '*.xcassets')"
[[ -z "$raw" ]] || bad "not compiled: $raw"
case "$(basename "$ipa")" in # (an unsigned file never looks signed, nor the other way round)
  *-signed.ipa) codesign --verify --strict "$app" || bad "the signature is not valid" ;;
  *) [[ ! -e "$app/_CodeSignature" && ! -e "$app/embedded.mobileprovision" ]] || bad "the unsigned IPA holds a signature" ;;
esac
[[ -f "$app/licenses/LICENSE" ]] || bad "the licence texts are missing"

count=0
while IFS= read -r -d '' f; do
  file -b "$f" | grep -q 'Mach-O' || continue
  count=$((count + 1))
  rel="${f#"$app"/}"
  archs="$(lipo -archs "$f" | tr -d ' ')"
  [[ "$archs" == arm64 ]] || bad "$rel is '$archs', not arm64"
  platform="$(xcrun vtool -show-build "$f" | awk '$1 == "platform" {print $2}')"
  [[ "$platform" == IOS ]] || bad "$rel is built for '$platform', not IOS"
  # Programs an app may not start (ROADMAP.md, phase 3). Only a warning: the app installs and opens with such code in it
  starts="$(nm -u "$f" 2> /dev/null | grep -oE '(^|[[:space:]])_(fork|vfork|exec[a-z]+|posix_spawnp?|popen|system)$' | tr -d ' \t' | tr '\n' ' ' || true)"
  [[ -z "$starts" ]] || echo "warning: $rel can start programs: $starts"
  # A library outside the system and the bundle would stop the launch
  while IFS= read -r lib; do
    case "$lib" in
      /System/Library/*|/usr/lib/*|@rpath/*|@executable_path/*|@loader_path/*) ;;
      *) bad "$rel links $lib, which an iPad does not have" ;;
    esac
  done < <(otool -L "$f" | tail -n +2 | awk '{print $1}')
done < <(find "$app" -type f -print0)
(( count > 0 )) || bad "no Mach-O file in the bundle"

echo "main thread's stack: $(otool -l "$app/$exe" | awk '$1 == "stacksize" {print $2}') bytes" # (risk R9: 33554432)
echo "$(basename "$ipa"): $count Mach-O file(s), $(du -h "$ipa" | cut -f1 | tr -d ' \t')"
if (( fail )); then echo "IPA check: FAILED"; exit 1; fi
echo "IPA check: OK"
