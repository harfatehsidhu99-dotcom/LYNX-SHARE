#!/usr/bin/env bash
# LYNX.app -> LYNX-iPad.ipa. macOS with Xcode only.
#   ipad/scripts/package-ipa.sh <LYNX.app> [out folder: dist] [label: dev]
#
# Unsigned (default):  LYNX-iPad.ipa, for Sideloadly, which signs it with your Apple ID.
# Signed:              LYNX-iPad-signed.ipa, when SIGN_IDENTITY and PROVISIONING_PROFILE (a .mobileprovision) are set.
# Each IPA has a .txt beside it that says which it is, with its commit, SDK and SHA-256.
# XCASSETS: JUCE's generated Images.xcassets (found in the build folder when not set).
set -euo pipefail

src="${1:?usage: package-ipa.sh <LYNX.app> [out] [label]}"
out="${2:-dist}"
label="${3:-dev}"
here="$(cd "$(dirname "$0")" && pwd)"
root="$(cd "$here/../.." && pwd)"
[[ -d "$src" ]] || { echo "error: no app bundle at $src" >&2; exit 1; }

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
mkdir -p "$out" "$work/Payload"
app="$work/Payload/LYNX.app"
ditto "$src" "$app"

sdk="$(xcrun --sdk iphoneos --show-sdk-version)"
build="$(git -C "$root" rev-list --count HEAD)"
python3 "$here/ipad_plist.py" merge "$app/Info.plist" "$root/ipad/config/Info-iPad.plist" \
  "CFBundleVersion=$build" DTPlatformName=iphoneos "DTSDKName=iphoneos$sdk"

# The Ninja generator copies the storyboard and leaves the icons alone; Xcode's tools compile both here
while IFS= read -r -d '' board; do
  xcrun ibtool --compile "$app/$(basename "$board" .storyboard).storyboardc" --target-device ipad \
    --minimum-deployment-target 16.0 "$board"
  rm "$board"
done < <(find "$app" -name '*.storyboard' -print0)

assets="${XCASSETS:-$(find "$(dirname "$src")/../.." -type d -name Images.xcassets -print -quit)}"
if [[ -n "$assets" ]]; then
  xcrun actool --compile "$app" --platform iphoneos --target-device ipad --minimum-deployment-target 16.0 \
    --app-icon AppIcon --output-partial-info-plist "$work/icons.plist" "$assets" > /dev/null
  python3 "$here/ipad_plist.py" merge "$app/Info.plist" "$work/icons.plist"
else
  echo "warning: no Images.xcassets found: the app has no icon" >&2
fi

mkdir -p "$app/licenses"
cp "$root/LICENSE" "$root/THIRD_PARTY.md" "$root/THIRD_PARTY_NOTICES.md" "$app/licenses/"

if [[ -n "${SIGN_IDENTITY:-}" && -n "${PROVISIONING_PROFILE:-}" ]]; then
  name=LYNX-iPad-signed; state="signed with a provisioning profile"
  cp "$PROVISIONING_PROFILE" "$app/embedded.mobileprovision"
  security cms -D -i "$PROVISIONING_PROFILE" > "$work/profile.plist"
  plutil -extract Entitlements xml1 -o "$work/entitlements.plist" "$work/profile.plist"
  codesign --force --sign "$SIGN_IDENTITY" --entitlements "$work/entitlements.plist" "$app"
  codesign --verify --strict "$app"
else
  name=LYNX-iPad; state="UNSIGNED: sign it with Sideloadly before it can be installed"
  rm -rf "$app/_CodeSignature" "$app/embedded.mobileprovision"
fi

ipa="$(cd "$out" && pwd)/$name.ipa"
rm -f "$ipa"
(cd "$work" && zip -qry "$ipa" Payload)
"$here/verify-ipa.sh" "$ipa"

{
  echo "file:    $name.ipa"
  echo "signing: $state"
  echo "label:   $label"
  echo "commit:  $(git -C "$root" rev-parse HEAD)"
  echo "sdk:     iphoneos $sdk"
  echo "sha256:  $(shasum -a 256 "$ipa" | cut -d' ' -f1)"
} | tee "$out/$name.txt"
