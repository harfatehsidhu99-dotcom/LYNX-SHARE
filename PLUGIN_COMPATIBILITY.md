# Plugin compatibility

Nothing here has run on an iPad yet. "Expected" rows come from source code, licences and Apple's rules as read in Phase 0;
the status changes only after a build log or a device test.

## Formats

| Format | On the iPad | Why |
|---|---|---|
| AUv3 | **Natively supported (expected)** | JUCE 8.0.4 hosts Audio Units on iOS (`juce_AudioUnitPluginFormat.mm`) and loads them in their own process |
| JSFX | **Partially compatible (expected)** | Scripts run on EEL2's interpreter (`EEL_TARGET_PORTABLE`); its code generator needs executable memory, which apps do not get. Slower than on the desktop |
| CLAP | **Partially compatible (expected)** | Only when compiled into the app. A `.clap` file from outside cannot be loaded |
| AUv2 | **Unsupported** as a third-party format | iPadOS has only Apple's own version 2 units and AUv3 extensions |
| VST3 | **Unsupported** as a binary | JUCE compiles its VST3 host out on iOS; plugin files cannot be loaded. Open-source VST3s can be ported from source |
| VST2 | **Unsupported** | As VST3. Steinberg also no longer gives licences for VST2 |
| LV2, ARA 2 | **Unsupported** | JUCE compiles both out on iOS |

## Why desktop plugin files do not run

An M1 Mac and an M1 iPad have the same processor. That is not enough:

| Kind of plugin | Processor | What stops it | Verdict |
|---|---|---|---|
| ARM64 macOS | same | Built for the macOS platform, which the iPadOS loader refuses; code must be signed as part of the app; drawn with AppKit, which iPadOS lacks | **Unsupported** |
| Intel macOS | different | All of the above, and Rosetta does not exist on iPadOS | **Unsupported** |
| Windows VST | different | Windows itself would have to be emulated along with x86 code. Without generated code only a slow interpreter is possible, far from real-time audio | **Unsupported** |
| Desktop CLAP | same or different | The CLAP interface is portable, the file is not | **Unsupported** as a file, portable from source |

Working around code signing, sandboxing or a plugin's copy protection is out of scope for this project.

## What works instead

1. **AUv3 versions.** Many makers sell or give away an iPad version of the same plugin.
2. **Ports from source**, below.
3. **LYNX's stand-ins.** `src/core/PluginSubstitutes.cpp` already replaces missing third-party plugins with LYNX's own
   effects and carries their settings over. It is portable code.
4. **A PC that plays the plugin.** In an online session a host can share a plugin (`src/core/RemotePlugins.h`): the PC
   renders the part with its own VST and sends the audio to the guest. Up to 32 plugins with 1,024 parameters each. The
   part arrives rendered: it is not for playing live, and the plugin's own window is not shown.

## Open-source candidates

LYNX SHARE is AGPL-3.0. GPL-3.0 and GPL-2.0-or-later code may be combined with it, and so may MIT, ISC and BSD code.

| Project | Licence | iPad evidence found | Planned route | Phase | Status |
|---|---|---|---|---:|---|
| [Airwindows Consolidated](https://github.com/baconpaul/airwin2rack) | MIT | None for iOS; it offers a static library made for embedding | Library linked into LYNX | 36 | Not started |
| [Dragonfly Reverb](https://github.com/michaelwillis/dragonfly-reverb) | GPL-3.0-or-later | None | Its DSP linked into LYNX; the interface is OpenGL | 36 | Not started |
| [Surge XT](https://github.com/surge-synthesizer/surge) | GPL-3.0 | An [unofficial iOS port](https://github.com/vicwomg/surge-ios-android) with IPA releases, updated in November 2026 | That port's changes, as an AUv3 extension | 37 | Not started |
| [Dexed](https://github.com/asb2m10/dexed) | GPL-3.0 | None | AUv3 extension (JUCE) | 38 | Not started |
| [CHOW Tape Model](https://github.com/jatinchowdhury18/AnalogTapeModel) | GPL-3.0 (iOS version also MPL-2.0) | On the App Store, builds AUv3 | AUv3 extension, or the App Store version | 38 | Not started |
| [BYOD](https://github.com/Chowdhury-DSP/BYOD) | GPL-3.0 | On the App Store | As above | 38 | Not started |
| [ZynAddSubFX](https://github.com/zynaddsubfx/zynaddsubfx) | GPL-2.0-or-later | None | Its engine linked into LYNX; the desktop interface needs a replacement | 39 | Not started |
| [Helm](https://github.com/mtytel/helm) | GPL-3.0-or-later | None; archived since 2022, old JUCE | AUv3 extension after updating JUCE | 39 | Not started |
| [DISTRHO DPF](https://github.com/DISTRHO/DPF) plugins | ISC (framework); each plugin its own | None | Checked one by one | 39 | Not started |

Each project's bundled dependencies and sample content are checked again before its code comes in; the table covers the
main licence only.

### Two ways to bring a port in

- **Linked into LYNX** (Airwindows, DPF-style DSP): one process, one signature, no extension.
- **AUv3 extension inside the app** (Surge, Dexed, ChowDSP, Helm): these carry their own version of JUCE, and two versions
  in one program clash. [clap-wrapper](https://github.com/free-audio/clap-wrapper) (MIT) builds AUv3 for iOS from a CLAP.
  Extensions must be signed too, and a free Apple ID has few App IDs. Whether Sideloadly keeps them is tested in Phase 35,
  before any of these ports starts.
