#!/usr/bin/env bash
# Selects the newest installed Xcode older than 27 (JUCE 8.0.4 has no UIScene life cycle, see build.sh). CI only: uses sudo.
set -euo pipefail
best=""
while IFS= read -r app; do
  version="$(/usr/libexec/PlistBuddy -c 'Print CFBundleShortVersionString' "$app/Contents/Info.plist" 2> /dev/null || true)"
  [[ -n "$version" ]] && (( ${version%%.*} < 27 )) && best="$app"
done < <(find /Applications -maxdepth 1 -name 'Xcode*.app' ! -iname '*beta*' | sort -V)
[[ -n "$best" ]] || { echo "error: no Xcode below 27 on this machine" >&2; exit 1; }
sudo xcode-select -s "$best/Contents/Developer"
xcodebuild -version
