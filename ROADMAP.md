# iPad port roadmap

50 phases. Work goes on without a stop (the user's decision of 31 December 2026) up to the ones that need the user: those marked **Device**. A phase is done when its "Done when" is met, not when its code is written.
Upstream's own roadmap is [docs/ROADMAP.md](docs/ROADMAP.md). State is kept in [PROGRESS.json](PROGRESS.json).

"CI" is the workflow [ipad-ipa.yml](.github/workflows/ipad-ipa.yml). "Device" is the target iPad: nothing in this project
can run on it without the user, so those checks need their help.

## 1–10: Foundation and the first IPA

| # | Phase | Done when |
|---:|---|---|
| 1 | iPad branch in the root CMakeLists.txt (`LYNX_IPAD`): desktop-only sources out, frameworks and bundle settings in | `lynx_core` builds for arm64 iPadOS on CI |
| 2 | Platform layer: sandbox paths, `libproc`, folder watching, file types | `src/platform` builds for iPadOS |
| 3 | Child processes: every caller found in Phase 0 has an in-process path or a clear message | No process start is left in the iPad build |
| 4 | JUCE 8.0.4 for iPadOS and the 89 fixes in `LynxPatchJuce.cmake` | All JUCE modules build with the patches |
| 5 | `src/engine` compiles | The engine's objects build on CI |
| 6 | `src/ui` compiles; iPad versions of the AppKit `.mm` files | The interface's objects build on CI |
| 7 | JSFX with EEL2's interpreter; libcurl replaced by URLSession | JSFX builds without generated code |
| 8 | The first link. Self-test code (284 included check files) out of the iPad build, which also shortens `Main.cpp` | `LYNX` links for iPadOS |
| 9 | Bundle: Info.plist, icons, launch screen, landscape, start-up without desktop assumptions | `verify-ipa.sh` passes on CI |
| 10 | First IPA through Sideloadly | **Device:** the app opens and shows LYNX's main window |

## 11–20: The original interface under touch

| # | Phase | Done when |
|---:|---|---|
| 11 | Windows: the 25 classes of floating window get a drawn title bar for moving and closing by touch, and stay on screen | Every editor opens, moves and closes |
| 12 | Layout at 1194 × 834 points in the three layouts, safe areas, interface scale | Side-by-side pictures with the desktop show the same design |
| 13 | Touch base: upstream's Touch mode on by default, larger invisible hit areas, sensitivity setting | One gesture set used by every editor |
| 14 | Tap, double tap and long press everywhere; menus and dialogs | Every context menu opens by long press |
| 15 | Knobs and sliders: vertical drag, fine mode, double tap to reset, numeric entry | Every control type can be set exactly |
| 16 | Channel Rack and step sequencer; drag and drop from the Browser | A beat can be made by touch alone |
| 17 | Piano Roll: create, move, resize, long-press options, two-axis pinch | Notes can be edited by touch alone |
| 18 | Piano Roll: multi-select, velocity, quantise, copy and paste, undo and redo; Tracker | The Piano Roll list of the brief is complete |
| 19 | Playlist: place, resize, duplicate, trim, automation, navigation, multi-select; clip grid | The Playlist list of the brief is complete |
| 20 | Mixer: multi-touch faders, knobs, reset, routing, value entry. Second IPA | The Mixer list of the brief is complete |

## 21–30: Audio, keyboard, MIDI, recording and files

| # | Phase | Done when |
|---:|---|---|
| 21 | AVAudioSession: buffer size, sample rate, route shown in Settings | **Device:** sound through the speakers at the chosen buffer |
| 22 | Real-time threads and audio workgroup; interruptions, route changes, background audio | **Device:** playback returns after a call and an unplugged interface |
| 23 | Recording: microphone, USB interfaces, latency compensation, takes | **Device:** a take lines up with the metronome |
| 24 | Core MIDI: USB, Bluetooth pairing, MPE, MIDI Out, clock | **Device:** an external keyboard plays the selected channel |
| 25 | Piano keyboard dock, collapsible, in every workspace, on upstream's `TouchKeyboard` | It plays the selected channel through the engine, several notes at once |
| 26 | Keyboard expression: size, octave, velocity, sustain, pitch bend, modulation, scale highlight and lock, chords, arpeggiator | Every control changes what the engine plays |
| 27 | Keyboard recording into the selected pattern; metronome and count-in | Recorded notes match what was played |
| 28 | Files app, iCloud Drive, sample folders, recent projects | Folders stay reachable after a restart |
| 29 | Import and export of every format in the checklist | Desktop example projects open; exports open on the desktop |
| 30 | Autosave on suspend, backups, crash recovery. Third IPA | A killed app offers the work back |

## 31–40: LYNX Plugin Bridge

| # | Phase | Done when |
|---:|---|---|
| 31 | One registry for AUv3, built-in CLAPs, JSFX and native engines; categories | The plugin manager lists all four |
| 32 | AUv3 discovery and loading, instruments and effects | **Device:** a free AUv3 from the App Store plays |
| 33 | AUv3 windows, presets, state in the project | A project reopens with the plugin's sound |
| 34 | MIDI and sidechain routing, automation, latency compensation, recovery from a crashed plugin | A crashed plugin goes silent and LYNX goes on |
| 35 | CLAPs compiled into the app | One test CLAP plays without `dlopen` |
| 36 | Airwindows (static library) and Dragonfly Reverb | Both are in the effect list |
| 37 | Surge XT | It plays and saves its state |
| 38 | Dexed and ChowDSP | They play and save their state |
| 39 | ZynAddSubFX, Helm and other DISTRHO plugins, as far as the size and memory measured so far allow | Each one is ported or has its reason in the matrix |
| 40 | Desktop plugins: stand-ins for their projects, plugins shared from a PC session, final matrix. Fourth IPA | Every plugin named in a desktop project gets a clear result |

## 41–50: Parity, speed and release

| # | Phase | Done when |
|---:|---|---|
| 41 | All 58 instruments and 157 effects compared with desktop renders | Every row of the checklist has a result |
| 42 | All 551 commands by touch; hardware keyboard, trackpad, mouse, Pencil, gamepad | No command needs a keyboard |
| 43 | Video, visualisers, stems, Convert to MIDI | Each works or has its limit in the checklist |
| 44 | Projects both ways between the iPad and the desktop | A round trip loses nothing |
| 45 | Online sessions, remote control, Ableton Link | A session joins a desktop LYNX |
| 46 | Interface speed: 60 frames per second, ProMotion where it helps | **Device:** measured with Instruments or on-screen counters |
| 47 | Audio speed, memory, heat and battery; link-time optimisation | **Device:** measured, with the numbers written down |
| 48 | Full device test of the checklist | **Device:** the list has been gone through |
| 49 | Fixes from Phase 48 | No known crash or data loss |
| 50 | Final `LYNX-iPad.ipa`, notices and user notes | The IPA from CI is installed and opened |
