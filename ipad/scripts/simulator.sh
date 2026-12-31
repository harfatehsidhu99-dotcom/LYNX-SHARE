#!/usr/bin/env bash
# Runs LYNX in an iPad Pro 11-inch simulator and keeps what can be seen of it: screenshots, LYNX's sound report and logs.
# macOS with Xcode only, after `SIMULATOR=1 ipad/scripts/build.sh app`.
#   ipad/scripts/simulator.sh <LYNX.app> <folder for the results>
# A simulator is not an iPad: no real audio hardware, no speed to measure. It shows the layout and whether the engine makes sound.
set -euo pipefail
src="${1:?usage: simulator.sh <LYNX.app> <folder>}"
out="${2:?usage: simulator.sh <LYNX.app> <folder>}"
here="$(cd "$(dirname "$0")" && pwd)"
root="$here/../.."
mkdir -p "$out"
out="$(cd "$out" && pwd)"
work="$(mktemp -d)"
app="$work/LYNX.app"
ditto "$src" "$app"
python3 "$here/ipad_plist.py" merge "$app/Info.plist" "$root/ipad/config/Info-iPad.plist" DTPlatformName=iphonesimulator CFBundleVersion=1
/usr/libexec/PlistBuddy -c 'Set :CFBundleSupportedPlatforms:0 iPhoneSimulator' "$app/Info.plist"
rm -rf "$app/Images.xcassets" "$app/LaunchScreen.storyboard"
xcrun ibtool --target-device ipad --minimum-deployment-target 16.0 --compile "$app/LaunchScreen.storyboardc" "$root/ipad/resources/LaunchScreen.storyboard"
codesign --force --sign - "$app"

id=dev.lynxipad.port
udid="$(xcrun simctl list devices available | grep -E 'iPad Pro.*11-inch' | tail -1 | grep -oE '[0-9A-F]{8}(-[0-9A-F]{4}){3}-[0-9A-F]{12}' || true)"
[[ -n "$udid" ]] || { echo "error: no 11-inch iPad Pro simulator here:"; xcrun simctl list devices available; exit 1; }
xcrun simctl list devices available | grep "$udid"
xcrun simctl boot "$udid"
trap 'xcrun simctl shutdown "$udid" > /dev/null 2>&1 || true' EXIT
xcrun simctl bootstatus "$udid" -b > /dev/null
xcrun simctl install "$udid" "$app"
shot() { xcrun simctl io "$udid" screenshot "$out/$1.png" > /dev/null 2>&1 && echo "screenshot $1"; }

export SIMCTL_CHILD_LYNX_SOUND_SELFTEST=1
xcrun simctl launch "$udid" "$id"
sleep 12
shot 1-first-start
xcrun simctl terminate "$udid" "$id" || true
data="$(xcrun simctl get_app_container "$udid" "$id" data)"
touch "$data/Library/Application Support/LYNX/setup-done.txt" # (the welcome questions count as answered)
xcrun simctl launch "$udid" "$id"
sleep 25
shot 2-main-window
running="$(xcrun simctl spawn "$udid" launchctl list | grep -c "$id" || true)"
echo "LYNX still runs after 25 s: $([[ "$running" != 0 ]] && echo yes || echo NO)" | tee "$out/state.txt"
cp "$data/Documents/LYNX/Sound report.txt" "$out/" 2> /dev/null || echo "there is no sound report" | tee -a "$out/state.txt"
mkdir -p "$out/settings"
find "$data/Library/Application Support/LYNX" -maxdepth 1 -type f \( -name '*.txt' -o -name '*.log' \) -size -300k -exec cp {} "$out/settings/" \;
find ~/Library/Logs/DiagnosticReports -name 'LYNX*' -newer "$work" -exec cp {} "$out/" \; 2> /dev/null || true
xcrun simctl spawn "$udid" log show --last 3m --style compact --predicate 'process == "LYNX"' 2> /dev/null | grep -iE 'audio|AVAud|error|fault' | tail -200 > "$out/system-log.txt" || true
echo "--- sound report"; cat "$out/Sound report.txt" 2> /dev/null || true
