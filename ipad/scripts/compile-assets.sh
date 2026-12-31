#!/usr/bin/env bash
# Compiles the app icon and the launch screen in ipad/resources, which the Ninja generator does not. macOS with Xcode only.
#   ipad/scripts/compile-assets.sh <folder>    writes Assets.car, AppIcon*.png, LaunchScreen.storyboardc and icons.plist
# Xcode's two tools want a simulator runtime that fits their Xcode, which a machine may lack: then the next Xcode is tried.
set -euo pipefail
out="${1:?usage: compile-assets.sh <folder>}"
resources="$(cd "$(dirname "$0")/../resources" && pwd)"
mkdir -p "$out"
out="$(cd "$out" && pwd)" # (the tools work in another folder: absolute paths only)

compile() {
  local options=(--target-device ipad --minimum-deployment-target 16.0 --output-format human-readable-text --errors --warnings)
  xcrun actool "${options[@]}" --platform iphoneos --app-icon AppIcon --output-partial-info-plist "$out/icons.plist" \
    --compile "$out" "$resources/Images.xcassets" &&
  xcrun ibtool "${options[@]}" --compile "$out/LaunchScreen.storyboardc" "$resources/LaunchScreen.storyboard" &&
  [[ -f "$out/Assets.car" && -f "$out/icons.plist" && -d "$out/LaunchScreen.storyboardc" ]]
}

for developer in "$(xcode-select -p)" /Applications/Xcode*.app/Contents/Developer; do
  export DEVELOPER_DIR="$developer"
  if compile; then
    echo "icon and launch screen compiled with $developer"
    exit 0
  fi
  echo "warning: $developer could not compile the icon and the launch screen" >&2
done
echo "error: no Xcode on this machine compiled the icon and the launch screen; its simulator runtimes:" >&2
xcrun simctl list runtimes >&2 || true
exit 1
