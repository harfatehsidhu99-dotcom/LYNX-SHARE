#!/usr/bin/env bash
# Builds LYNX SHARE for iPad (arm64 device). macOS with Xcode only.
#   ipad/scripts/build.sh core        the JUCE-free engine library (lynx_core)
#   ipad/scripts/build.sh configure   sets the app target up and checks its Info.plist; compiles nothing of LYNX
#   ipad/scripts/build.sh objects <path>...     after configure: compiles only these source files or folders of the app
#                                 (an absolute path: outside the repository, such as JUCE's modules)
#   ipad/scripts/build.sh app         LYNX.app
# SIMULATOR=1: the same for this Mac's iPad simulator (ipad/scripts/simulator.sh), in folders of their own.
# Environment: BUILD_DIR (build-ipad), JUCE_DIR (a JUCE 8.0.4 tree; else CMake downloads it), JOBS (2), LOG_DIR (ipad-logs)
set -euo pipefail

stage="${1:?usage: build.sh core|configure|objects <path>...|app}"
shift
case "$stage" in
  core) app=OFF; target=lynx_core ;;
  configure) app=ON; target= ;;
  objects) app=ON; target= ;;
  app)  app=ON;  target=LYNX ;;
  *) echo "unknown stage: $stage" >&2; exit 2 ;;
esac

cd "$(dirname "$0")/../.."
build="${BUILD_DIR:-build-ipad}-app" # (one folder for all of the app's stages: the same paths, so the compiler cache fits)
[[ "$stage" != core ]] || build="${BUILD_DIR:-build-ipad}-core"
logs="${LOG_DIR:-ipad-logs}"
[[ -z "${SIMULATOR:-}" ]] || build="$build-simulator"
jobs="${JOBS:-2}"
mkdir -p "$logs"

if [[ "$stage" == objects ]]; then
  [[ -f "$build/build.ninja" ]] || { echo "error: run build.sh configure first" >&2; exit 1; }
  objects=()
  for path in "$@"; do
    path="${path#/}" # (how CMake names the objects of sources outside the repository)
    found=0
    while IFS= read -r object; do
      objects+=("$object")
      found=$((found + 1))
    done < <(ninja -C "$build" -t targets all | sed -nE "s#^(CMakeFiles/LYNX\.dir/${path%/}(/[^:]*)?\.o): .*#\1#p")
    echo "$path: $found objects"
    (( found > 0 )) || { echo "error: the app compiles nothing in $path" >&2; exit 1; }
  done
  (( ${#objects[@]} > 0 )) || { echo "usage: build.sh objects <path>..." >&2; exit 2; }
  ninja -C "$build" -k 0 -j "$jobs" "${objects[@]}" 2>&1 | tee "$logs/build-objects-${1//[^A-Za-z0-9]/-}.log"
  exit 0
fi

# JUCE 8.0.4 has no UIScene life cycle: an app linked against the iOS 27 SDK would not launch (Apple TN3187)
sdk="$(xcrun --sdk iphoneos --show-sdk-version)"
echo "Xcode: $(xcodebuild -version | tr '\n' ' ') iphoneos SDK: $sdk"
if (( ${sdk%%.*} >= 27 )); then
  echo "error: iOS SDK $sdk needs the UIScene life cycle, which this JUCE version lacks; select Xcode 16 or 26" >&2
  exit 1
fi

args=()
# (given before the -C file, whose cache values do not replace them)
[[ -z "${SIMULATOR:-}" ]] || args+=(-DCMAKE_OSX_SYSROOT=iphonesimulator "-DCMAKE_OSX_ARCHITECTURES=$(uname -m)")
args+=(-C ipad/cmake/ipad-arm64.cmake -S . -B "$build" -G Ninja -DLYNX_BUILD_APP="$app")
[[ -n "${JUCE_DIR:-}" ]] && args+=("-DFETCHCONTENT_SOURCE_DIR_JUCE=$JUCE_DIR")
if command -v ccache > /dev/null; then
  for lang in C CXX OBJC OBJCXX; do args+=("-DCMAKE_${lang}_COMPILER_LAUNCHER=ccache"); done
fi

cmake "${args[@]}" 2>&1 | tee "$logs/configure-$stage.log"

# A fix of cmake/LynxPatchJuce.cmake that no longer finds its place is only a warning to CMake (which breaks long lines)
if [[ "$stage" == configure ]] && tr -s '\n ' ' ' < "$logs/configure-$stage.log" | grep -oE "re-check fix '[^']*'"; then
  echo "error: these JUCE fixes were not applied" >&2
  exit 1
fi

if [[ "$stage" == configure ]]; then
  plist="$(find "$build" -path "*/LYNX/Info.plist" -print -quit)"
  [[ -n "$plist" ]] || { echo "error: JUCE wrote no Info.plist for the app" >&2; exit 1; }
  cp "$plist" "$logs/Info.plist"
  python3 ipad/scripts/ipad_plist.py merge "$logs/Info.plist" ipad/config/Info-iPad.plist
  python3 ipad/scripts/ipad_plist.py check "$logs/Info.plist"
  exit 0
fi

# Upstream measured 3.0 GB of compiler memory for Main.cpp: on a small Mac (GitHub's arm64 runners have 7 GB) it is compiled alone
if [[ "$stage" == app ]] && (( $(sysctl -n hw.memsize) < 10000000000 )); then
  cmake --build "$build" --target CMakeFiles/LYNX.dir/src/Main.cpp.o -- -j 1 2>&1 | tee "$logs/build-main.log" || true
fi

# -k 0: every file is tried, so one run lists every porting error
cmake --build "$build" --target "$target" -- -k 0 -j "$jobs" 2>&1 | tee "$logs/build-$stage.log"
