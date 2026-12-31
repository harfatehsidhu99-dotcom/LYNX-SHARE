# Building LYNX-iPad.ipa

**The first IPA was built on 31 December 2026** (unsigned, 37 MB). It has not been tested on an iPad yet; the state is in [PROGRESS.json](PROGRESS.json).

An iPad app can only be built with Xcode on macOS. The development computer runs Windows, so GitHub's macOS runners do it.

## Files

| File | What it does |
|---|---|
| `.github/workflows/ipad-ipa.yml` | The pipeline |
| `ipad/cmake/ipad-arm64.cmake` | Target: arm64, iPadOS 16.0 or later |
| `ipad/config/Info-iPad.plist` | Landscape, iPad only, background audio, Files app, permission texts |
| `ipad/resources/` | App icon (made by `ipad/tools/make_icon.py` from upstream's) and launch screen |
| `ipad/scripts/build.sh` | Configures and compiles (`core`, `configure`, `objects` or `app`) |
| `ipad/scripts/compile-assets.sh` | Compiles the icon and the launch screen |
| `ipad/scripts/fetch-juce.sh` | Downloads JUCE 8.0.4 and checks its SHA-256 |
| `ipad/scripts/package-ipa.sh` | Makes the IPA and, with a certificate, signs it |
| `ipad/scripts/verify-ipa.sh` | Refuses an IPA that is not a real iPad build |

## One-time setup

1. On GitHub, open <https://github.com/Ka1-S/LYNX-SHARE> and press **Fork**. Keep the fork **public**: standard runners are
   free for public repositories, and macOS minutes are charged for private ones.
2. In the fork, open **Actions** and enable workflows. About twenty upstream workflows also start on a push; disable them
   there (each workflow's **…** menu) and keep **iPad IPA**.
3. In this folder, with `<you>` replaced by your GitHub name:

   ```powershell
   git remote add origin https://github.com/<you>/LYNX-SHARE.git
   ```

   ```powershell
   git push -u origin ipad-port
   ```

   Git opens a browser window to sign in the first time.
4. GitHub shows **Run workflow** only for workflows on the default branch: in the fork, set `ipad-port` as the default
   branch (Settings › General).

## Running it

- A push to `ipad-port` that changes the engine or the pipeline compiles the engine library, not the app.
- **Actions › iPad IPA › Run workflow** with the box ticked builds the app and the IPA.
- Each run's page lists its errors; the full logs are in its artifacts.

The app is built on GitHub's Intel Mac (4 cores, 14 GB) with four compilers at once. How long a first build takes there is
not known; upstream's took 4.5 to 5 hours on the arm64 Mac, and GitHub ends a job after 6. A run that stops or fails saves
what it has compiled: start it again in the same way and it goes on from there.

## Installing it on the iPad with Sideloadly (Windows)

Once per computer and iPad:

1. Install the **web versions** of iTunes and iCloud, which [sideloadly.io](https://sideloadly.io) links to. Uninstall
   them first if they came from the Microsoft Store. Then install Sideloadly from the same page.
2. Connect the iPad by USB, unlock it and tap **Trust** when it asks about the computer.

For each new IPA:

1. On GitHub, signed in, open **Actions**, the finished **iPad IPA** run, and at the bottom under **Artifacts** download
   **LYNX-iPad-unsigned**. Artifacts are deleted after 30 days.
2. Unpack the ZIP. It holds `LYNX-iPad.ipa` and `LYNX-iPad.txt`.
3. Drag `LYNX-iPad.ipa` into Sideloadly, enter your Apple ID and press **Start**. Sideloadly
   [says](https://sideloadly.io/faq) that the ID and password go to Apple only.

The first time, the iPad does not open the app until you have done both of these:

- **Trust the certificate:** Settings › General › VPN & Device Management › your Apple ID › Trust. The iPad has to be online.
- **Developer Mode** (iPadOS 16 and later): Settings › Privacy & Security › Developer Mode, at the bottom. Turn it on,
  restart, unlock the iPad and confirm. The switch shows up only after a first attempt to install an app this way; if
  Sideloadly stops because of it, turn it on and press **Start** again.

With a free Apple ID:

- The app opens for **7 days**. Then install the same IPA again, or let Sideloadly's automatic refresh do it while the
  iPad is connected.
- Three such apps fit on the iPad at a time, and Apple allows 10 new app IDs in 7 days.
- Always use the same Apple ID and install **over** the old app. Deleting the app deletes its projects: copy them out of
  Files › On My iPad › LYNX SHARE first.

## Unsigned and signed

| File | Signing | Use |
|---|---|---|
| `LYNX-iPad.ipa` | **Unsigned** | Open it in Sideloadly, which signs it with your Apple ID |
| `LYNX-iPad-signed.ipa` | Signed with your certificate and profile | Only when `SIGN_IDENTITY` and `PROVISIONING_PROFILE` are set |

The `.txt` beside each IPA says which it is, with its commit, SDK and SHA-256. The workflow makes the unsigned one and
needs no certificate or secret.

## Limits

- **Xcode below 27.** Apps built with the iOS 27 SDK must use the scene life cycle or they do not launch
  ([TN3187](https://developer.apple.com/documentation/technotes/tn3187-migrating-to-the-uikit-scene-based-life-cycle)).
  JUCE 8.0.4 does not, so the scripts refuse a newer SDK. Apps built with earlier SDKs still run on iPadOS 27.
- **Full screen.** `UIRequiresFullScreen` keeps LYNX in landscape and out of resizable windows. Apple has deprecated it since
  iPadOS 26 and stops honouring it for apps built with the iOS 27 SDK
  ([TN3192](https://developer.apple.com/documentation/technotes/tn3192-migrating-your-app-from-the-deprecated-uirequiresfullscreen-key)).
- **120 Hz.** The iPad Pro needs no Info.plist key for it
  ([Apple](https://developer.apple.com/documentation/quartzcore/optimizing-iphone-and-ipad-apps-to-support-promotion-displays)).
- **Not in the bundle, because only the App Store asks for it:** a privacy manifest and `ITSAppUsesNonExemptEncryption`.
- **Entitlements.** Finding AUv3 plugins may need `inter-app-audio`, and large projects may want
  `increased-memory-limit`. Whether a free Apple ID can have them is not known; Phase 32 tests it on the device.
