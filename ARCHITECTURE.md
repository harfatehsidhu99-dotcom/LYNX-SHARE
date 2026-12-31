# iPad port architecture

How upstream LYNX SHARE is built, what iPadOS changes, and what stands in the way. Upstream's own notes:
[docs/ARCHITECTURE.md](docs/ARCHITECTURE.md), [docs/PLATFORMS.md](docs/PLATFORMS.md).

Base: `Ka1-S/LYNX-SHARE`, branch `main`, commit `03aabe0b1` (26 December 2026), version 0.1.35.1.

## Upstream in short

| Part | What it is | iPad outlook |
|---|---|---|
| `src/core`, `src/flp` | Song model, sequencer, mixing, instruments, effects, file formats. C++20 without JUCE | Mostly unchanged. SSE code already runs on ARM through `sse2neon` |
| `src/engine` | Devices, project files, export, plugin hosting, online sessions (JUCE) | Platform parts change |
| `src/ui` | The whole interface, drawn with JUCE | Kept; input and windows change |
| `src/platform` | Paths, crash handling, clipboard, native views | iPad versions needed |
| `third_party` | Vendored libraries, built from source | ONNX Runtime is the exception: a prebuilt library |
| JUCE 8.0.4 | Downloaded by CMake, then changed by the 89 fixes in `cmake/LynxPatchJuce.cmake` | Supports iOS |

There is no iOS code upstream. Two things help a lot:

- **Touch exists already.** `src/ui/TouchInput.h` has long press, two-finger pan and pinch. It is off by default, covers the
  Playlist, the Piano Roll and the Simple layout's knobs, and pan and pinch work in the Simple layout only. The port
  extends it. `src/ui/TouchKeyboard.h` is a multi-touch piano with velocity, scales and chord pads that plays the
  selected channel through the engine: the base for the new keyboard.
- **No blocking dialogs.** No `runModalLoop` or `browseForFile` is used; iOS does not allow either.

## Rules for the port

1. **Change upstream files as little as possible**, so that new upstream versions can be merged. iPad code goes into `ipad/`
   and into `*Ipad.mm` files beside the ones they replace.
2. **`JUCE_IOS` is not `JUCE_MAC`.** Upstream's Apple code is mostly behind `JUCE_MAC`, which is off on iPadOS: such a block
   silently falls through to the Linux or generic branch. But `__APPLE__` is on for both, so macOS-only code behind it
   does get compiled. Every such block is looked at in Phases 1 to 6.
3. **A feature that cannot work says so in the app** and is listed in [FEATURE_COMPATIBILITY.md](FEATURE_COMPATIBILITY.md).

## What has to be replaced

| Desktop part | Where | On the iPad | Phase |
|---|---|---|---:|
| Home folder paths | `src/platform/Paths.cpp`, `AppContainer.h` | App sandbox: Application Support, Caches, Documents. iPadOS may move the app's container: `localFile` follows stored paths of LYNX's own files | 2 |
| "Show in folder", 36 calls: JUCE's `revealToUser` does nothing on iPadOS | `src/ui`, `src/engine` | Like `openWithSystem`, which opens the Files app for LYNX's Documents (`shareddocuments://`, to be tested on the iPad) | 28 |
| AppKit code | `HelperDockMac.mm`, `OsKeysMac.mm`, `OsClipboardFilesMac.mm`, `EditorCloseMac.mm`, `ReduceMotionMac.mm`, `MotionOverlayMac.mm`, `NativeEmbed.cpp` | UIKit versions, or nothing where the idea does not exist | 6 |
| `libproc.h` (not in the iOS SDK) | `src/platform/OwnChild.h` | Left out with the child processes | 2 |
| Plugin scan, sandbox, thumbnails, indexer in child processes | `PluginHost.cpp`, `PluginSandbox.cpp`, `PluginThumbs.cpp` | `platform/ProgramStarts.h` says that no program can be started. Scan and indexer: background threads. Thumbnails: one editor at a time on the message thread. Sandbox: off, a project's choice is kept | 3 |
| New window, restart, updater | `MainComponent.cpp`, `RestartApp.h`, `Updater.cpp` | The project opens in place of the present one; LYNX closes and asks to be opened again; the updater is hidden | 3 |
| "Separate process for crash-prone plugins" (LYNX extras) still shows its switch, which does nothing | `WorkflowExtras.cpp` | Say so, as Settings > Plugin processes does | 34 |
| `curl` program and libcurl opened at run time | `CrashReporter.cpp`, `Updater.cpp`, `LiveLink.cpp` | URLSession | 7 |
| `ffmpeg` program | `VideoMedia.cpp` | AVFoundation, as macOS already does for reading | 43 |
| ONNX Runtime opened by path | `src/ui/OnnxRuntime.h` | An iOS build embedded in the app | 43 |
| JSFX code generator | `third_party/ysfx/.../eel2` | EEL2's interpreter, `EEL_TARGET_PORTABLE`: switched on in Phase 1 (the generator compiles for iPadOS but would crash at the first script), tested in Phase 7 | 1, 7 |
| Session counter, crash reports, update check: they go to upstream's servers, and `SessionCounter.h` would call an iPad "macos" | `SessionCounter.h`, `CrashReporter.cpp`, `Updater.cpp` | Nothing is sent to upstream from the port | 7 |
| Real-time threads, audio workgroup | `AudioEngine.cpp` | The macOS code nearly as it is; Mach calls to be checked on the device | 22 |
| 25 classes of separate desktop window | `src/ui/*` | They stay floating: JUCE gives each its own `UIWindow` of any size. iOS has no native title bar, which upstream asks for (`setUsingNativeTitleBar (true)`, 77 mentions), so LYNX draws one to move and close them by touch | 11 |

## Blockers and risks

**Set by iPadOS, cannot be solved:**

| # | Blocker | Effect |
|---:|---|---|
| B1 | No plugin files from outside the app | Desktop VST, VST3 and CLAP files never load. See [PLUGIN_COMPATIBILITY.md](PLUGIN_COMPATIBILITY.md) |
| B2 | No starting of other programs | No third-party downloader, in-app updater or second LYNX window |
| B3 | No generated machine code | JSFX is slower than on the desktop |

**Open, with a plan:**

| # | Risk | Plan |
|---:|---|---|
| R1 | **GitHub may have no free Mac.** The first run waited 15 minutes and was given up without starting (31 December 2026) | Start the run again; nothing in the code to fix |
| R2 | **No device in reach.** Touch, sound, latency and speed can only be checked by the user on the iPad | "Device" checks in [ROADMAP.md](ROADMAP.md) |
| R3 | Build time: 4.5 to 5 hours cold for upstream on the same runner, 6 hours allowed | Cache kept from failed runs; self-test code out of the iPad build (Phase 8) |
| R4 | Compiler memory: `Main.cpp` takes 3 GB on a 7 GB runner | Compiled alone; Phase 8 makes it much smaller |
| R5 | JUCE 8.0.4 lacks the scene life cycle that the iOS 27 SDK requires | Xcode 16 or 26 is pinned |
| R6 | Free Apple ID: 7 days, 3 apps, unknown entitlements, extensions uncertain | Tested on the device in Phases 10, 32 and 35 |
| R7 | Ableton Link needs Apple's multicast entitlement, granted on request | Built, but probably without a connection in a sideloaded app |
| R8 | 8 GB of memory shared with iPadOS, and no swap to rely on | Memory warnings unload samples and undo data (Phase 47) |
| R9 | Upstream sets a 32 MB main-thread stack at link time, mostly for its self-test | Checked in Phase 9; large objects move to the heap if needed |
| R10 | Upstream changes daily | Merged only between phases, by choice |
