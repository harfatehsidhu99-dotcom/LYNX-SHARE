# Building LYNX-iPad.ipa

**State after Phase 0: the pipeline is written but has never run, and no IPA exists.** The source does not compile for
iPadOS yet; that is Phases 1 to 9. The first runs are expected to fail and to list what has to be ported.

An iPad app can only be built with Xcode on macOS. The development computer runs Windows, so GitHub's macOS runners do it.

## Files

| File | What it does |
|---|---|
| `.github/workflows/ipad-ipa.yml` | The pipeline |
| `ipad/cmake/ipad-arm64.cmake` | Target: arm64, iPadOS 16.0 or later |
| `ipad/config/Info-iPad.plist` | Landscape, iPad only, background audio, Files app, permission texts |
| `ipad/scripts/build.sh` | Configures and compiles (`core`, `configure`, `objects` or `app`) |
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

- A push to `ipad-port` that changes the engine or the pipeline compiles the engine library.
- **Actions › iPad IPA › Run workflow** with the box ticked also builds the app and the IPA.
- Each run's page lists its compiler errors; the full logs are in its artifacts.

Upstream's cold macOS build of the same code took 4.5 to 5 hours on this runner, and GitHub ends a job after 6. The iPad
build has no link-time optimisation, and it saves its compiler cache even when it fails, so a second run continues where
the first stopped.

## Unsigned and signed

| File | Signing | Use |
|---|---|---|
| `LYNX-iPad.ipa` | **Unsigned** | Open it in Sideloadly, which signs it with your Apple ID |
| `LYNX-iPad-signed.ipa` | Signed with your certificate and profile | Only when `SIGN_IDENTITY` and `PROVISIONING_PROFILE` are set |

The `.txt` beside each IPA says which it is, with its commit, SDK and SHA-256. The workflow makes the unsigned one and
needs no certificate or secret.

Sideloadly's [FAQ](https://sideloadly.io/faq): an app signed with a free Apple ID works for 7 days and then has to be signed
again, and a free account holds 3 such apps. A paid developer account lasts a year.

## Limits

- **Xcode below 27.** Apps built with the iOS 27 SDK must use the scene life cycle or they do not launch
  ([TN3187](https://developer.apple.com/documentation/technotes/tn3187-migrating-to-the-uikit-scene-based-life-cycle)).
  JUCE 8.0.4 does not, so the scripts refuse a newer SDK. Apps built with earlier SDKs still run on iPadOS 27.
- **Entitlements.** Finding AUv3 plugins may need `inter-app-audio`, and large projects may want
  `increased-memory-limit`. Whether a free Apple ID can have them is not known; Phase 32 tests it on the device.
