#!/usr/bin/env python3
"""The iPad app's Info.plist: `merge` applies ipad/config/Info-iPad.plist, `check` verifies the result.

    ipad_plist.py merge <Info.plist> <fragment.plist> [KEY=VALUE ...]
    ipad_plist.py check <Info.plist>

Standard library only; runs on macOS, Linux and Windows.
"""
import plistlib
import sys

LANDSCAPE = {"UIInterfaceOrientationLandscapeLeft", "UIInterfaceOrientationLandscapeRight"}
USAGE_TEXTS = ("NSMicrophoneUsageDescription", "NSBluetoothAlwaysUsageDescription", "NSLocalNetworkUsageDescription")
# Keys of the macOS bundle that mean nothing, or something else, on iPadOS
MAC_ONLY = ("LSMinimumSystemVersion", "NSHighResolutionCapable", "CFBundleIconFile", "NSPrincipalClass", "NSMainNibFile")


def load(path):
    with open(path, "rb") as f:
        return plistlib.load(f)


def merge(info, fragment, extra):
    out = {k: v for k, v in info.items() if k not in MAC_ONLY}
    out.pop("UISupportedInterfaceOrientations~ipad", None)
    out.update(fragment)
    out.update(extra)
    return out


def problems(info):
    found = []

    def want(ok, text):
        if not ok:
            found.append(text)

    for key in ("CFBundleIdentifier", "CFBundleExecutable", "CFBundleShortVersionString", "CFBundleVersion"):
        value = info.get(key, "")
        want(bool(value) and "$" not in str(value), f"{key} is missing or not expanded: {value!r}")
    want(info.get("CFBundlePackageType") == "APPL", "CFBundlePackageType is not APPL")
    want(info.get("UIDeviceFamily") == [2], "UIDeviceFamily must be [2] (iPad only)")
    want(info.get("CFBundleSupportedPlatforms") == ["iPhoneOS"], "CFBundleSupportedPlatforms must be [iPhoneOS]")
    want("arm64" in info.get("UIRequiredDeviceCapabilities", []), "UIRequiredDeviceCapabilities lacks arm64")
    want(bool(info.get("MinimumOSVersion")), "MinimumOSVersion is missing")
    for key in ("UISupportedInterfaceOrientations", "UISupportedInterfaceOrientations~ipad"):
        if key in info or not key.endswith("~ipad"):
            want(set(info.get(key, [])) == LANDSCAPE, f"{key} must be the two landscape orientations")
    want(info.get("UIRequiresFullScreen") is True, "UIRequiresFullScreen is not true")
    want(bool(info.get("UILaunchStoryboardName")), "UILaunchStoryboardName is missing (the app would run letterboxed)")
    for key in USAGE_TEXTS:
        want(bool(info.get(key)), f"{key} is missing (iPadOS ends the app at first use)")
    for key in MAC_ONLY:
        want(key not in info, f"macOS key {key} is still there")
    return found


def main(argv):
    if len(argv) >= 3 and argv[0] == "merge":
        extra = dict(item.split("=", 1) for item in argv[3:])
        result = merge(load(argv[1]), load(argv[2]), extra)
        with open(argv[1], "wb") as f:
            plistlib.dump(result, f)
        return 0
    if len(argv) == 2 and argv[0] == "check":
        found = problems(load(argv[1]))
        for text in found:
            print(f"error: {text}")
        print("Info.plist: " + ("FAILED" if found else "OK"))
        return 1 if found else 0
    print(__doc__, file=sys.stderr)
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
