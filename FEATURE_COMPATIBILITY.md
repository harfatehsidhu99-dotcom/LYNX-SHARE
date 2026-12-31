# Feature compatibility

Made by `ipad/tools/feature_checklist.py` from LYNX SHARE's source. Do not edit it by hand: change the script or
`ipad/tools/feature_status.json`, then run the script again.

**Expectation** is what reading the code says. **Status** is what has been shown to work, and only changes with
a build log or a device test behind it.

| Expectation | Meaning |
|---|---|
| Direct | Portable code; expected to work as it is once it compiles |
| Adapt | Kept, with an iPad version of its platform or input part |
| Limited | Kept with a limit that iPadOS sets, named in the row |
| Blocked | iPadOS does not allow it; the row says what stands in for it |

## Feature areas

### Workspace

| Feature | Source | Expectation | What the iPad needs | Phase | Status |
|---|---|---|---|---:|---|
| Channel Rack and step sequencer | `src/ui/ChannelRackComponent.cpp` | Adapt | Touch targets, drag painting of steps | 16 | Not started |
| Piano Roll | `src/ui/PianoRollComponent.cpp` | Adapt | Upstream already has long press here; the full gesture set is added | 17 | Not started |
| Playlist, arrangements, markers, Sections and Chord lanes | `src/ui/PlaylistComponent.cpp` | Adapt | Upstream already has long press here; clip handles need touch size | 19 | Not started |
| Mixer, sends, sidechain, 500 inserts | `src/ui/MixerComponent.cpp` | Adapt | Multi-touch faders, value entry | 20 | Not started |
| Browser | `src/ui/BrowserComponent.cpp` | Adapt | Sandboxed folders and Files app folders in place of the disk | 28 | Not started |
| Tracker | `src/ui/TrackerComponent.cpp` | Adapt | On-screen note entry when no keyboard is attached | 18 | Not started |
| Clip-launch layout (clip grid) | `src/ui/ClipGridComponent.cpp` | Adapt | Touch launch and drag | 19 | Not started |
| Session mixer | `src/ui/SessionMixer.cpp` | Adapt | As the Mixer | 20 | Not started |
| Simple layout | `src/ui/SimpleWorkflow.cpp` | Adapt | Upstream already has two-finger pan and pinch here | 12 | Not started |
| Docking, detached panels, saved layouts | `src/ui/Workspace.cpp` | Adapt | Floating windows stay; they get a drawn title bar, as iOS has no native one | 11 | Not started |
| Undo history | `src/ui/HistoryPanel.cpp` | Direct |  | 18 | Not started |
| Patterns and pattern blocks | `src/ui/PatternBlocksView.cpp` | Adapt | Touch targets | 19 | Not started |
| Settings | `src/ui/SettingsDialog.cpp` | Adapt | Audio and MIDI pages follow AVAudioSession and Core MIDI | 21 | Not started |
| Themes | `src/ui/ThemeSettings.cpp` | Direct |  | 12 | Not started |
| 15 interface languages | `src/ui/I18n.cpp` | Direct |  | 41 | Not started |
| Search actions | `src/ui/ActionSearch.cpp` | Direct |  | 42 | Not started |
| Shortcut manager | `src/ui/ShortcutManager.cpp` | Adapt | For hardware keyboards; iPadOS reserves some keys | 42 | Not started |
| Guides, tour and help | `src/ui/ToolsGuide.cpp` | Adapt | Texts that name mouse gestures | 42 | Not started |

### Editing

| Feature | Source | Expectation | What the iPad needs | Phase | Status |
|---|---|---|---|---:|---|
| Note tools (quantise, strum, arpeggiate, chop...) | `src/core/NoteTools.cpp` | Direct |  | 18 | Not started |
| Event and velocity lanes | `src/ui/EventEditor.cpp` | Adapt | Finger and Pencil drawing | 18 | Not started |
| Chord helper | `src/ui/ChordHelper.cpp` | Direct |  | 18 | Not started |
| Piano Roll scripts (Python) | `src/ui/PianoRollScripts.cpp` | Direct | pocketpy is an interpreter: no code generation | 41 | Not started |
| Automation clips and write modes | `src/ui/AutomationUi.cpp` | Adapt | Touch points and curve handles | 19 | Not started |
| Modulators | `src/ui/ModRing.cpp` | Adapt | Touch targets | 41 | Not started |
| Audio editor (Edison) | `src/ui/AudioEditor.cpp` | Adapt | Touch selection and handles | 41 | Not started |
| Newtone pitch editor | `src/ui/NewtoneEditor.cpp` | Adapt | Touch targets | 41 | Not started |
| Polyphonic note editor | `src/ui/PolyEditor.cpp` | Adapt | Uses ONNX Runtime (see Convert to MIDI) | 43 | Not started |
| Clip properties, warp markers, fades | `src/ui/ClipProperties.cpp` | Adapt | Touch handles | 19 | Not started |
| Take lanes and comping | `src/core/Comping.cpp` | Direct |  | 23 | Not started |
| Groove pool | `src/ui/GroovePoolComponent.cpp` | Direct |  | 41 | Not started |
| Convert to MIDI | `src/ui/AudioToMidi.cpp` | Adapt | ONNX Runtime must be embedded for iOS, not opened by path | 43 | Not started |
| Extract stems | `src/ui/StemExtract.cpp` | Limited | As above; the model is large for 8 GB of shared memory | 43 | Not started |
| Sample and tempo analysis | `src/ui/AnalyseSample.cpp` | Direct |  | 41 | Not started |
| Vocal alignment, ADR | `src/ui/AdrWindow.cpp` | Adapt | Touch targets | 41 | Not started |

### Audio and MIDI

| Feature | Source | Expectation | What the iPad needs | Phase | Status |
|---|---|---|---|---:|---|
| Audio engine | `src/engine/AudioEngine.cpp` | Adapt | macOS thread and device code gets iPadOS versions; the engine itself stays | 22 | Not started |
| Mixing graph and render-ahead | `src/core/RackRenderer.cpp` | Direct |  | 22 | Not started |
| Delay compensation | `src/core/Pdc.cpp` | Direct |  | 34 | Not started |
| Audio recording, punch, loop takes | `src/core/Recorder.cpp` | Adapt | Input route and microphone permission | 23 | Not started |
| Metronome and count-in | `src/engine/Metronome.cpp` | Direct |  | 27 | Not started |
| MIDI keyboards, MPE | `src/engine/RawMidiInput.cpp` | Adapt | Core MIDI on iPadOS, Bluetooth pairing | 24 | Not started |
| MIDI Out channels | `src/core/MidiOut.cpp` | Adapt | Core MIDI on iPadOS | 24 | Not started |
| MIDI clock and sync | `src/engine/MidiSyncIo.cpp` | Adapt | Core MIDI on iPadOS | 24 | Not started |
| Controller profiles | `src/engine/ControllerIo.cpp` | Adapt | Core MIDI on iPadOS | 24 | Not started |
| Gamepad input | `src/ui/GamepadInput.cpp` | Adapt | GameController framework | 42 | Not started |
| Ableton Link | `src/engine/AbletonLink.cpp` | Limited | Multicast needs an entitlement that Apple grants on request | 45 | Not started |
| Touch keyboard and chord pads | `src/ui/TouchKeyboard.cpp` | Adapt | The base of the playable piano keyboard | 25 | Not started |
| Arpeggiator | `src/core/Arpeggiator.cpp` | Direct |  | 26 | Not started |
| Hardware insert | `src/core/Effects.cpp` | Adapt | Needs a multichannel USB interface | 23 | Not started |
| Performance monitor | `src/ui/PluginMonitorWindow.cpp` | Adapt |  | 46 | Not started |

### Projects and files

| Feature | Source | Expectation | What the iPad needs | Phase | Status |
|---|---|---|---|---:|---|
| .lynx projects | `src/engine/ProjectFile.cpp` | Direct | Same file format as the desktop | 44 | Not started |
| Autosave and versions | `src/core/ProjectSafety.cpp` | Adapt | Saves when iPadOS suspends the app | 30 | Not started |
| Crash recovery | `src/platform/CrashGuard.cpp` | Adapt | Signal and Mach handling inside the sandbox | 30 | Not started |
| Recent projects and start page | `src/ui/StartPage.cpp` | Adapt | Security-scoped bookmarks | 28 | Not started |
| FL Studio .flp import | `src/core/FlpImport.cpp` | Direct | FL's own factory sounds only when the user copies them in | 29 | Not started |
| FL Studio .flp export | `src/core/FlpExport.cpp` | Direct |  | 29 | Not started |
| Ableton Live .als import | `src/core/AlsImport.cpp` | Direct |  | 29 | Not started |
| Ableton Live .als export | `src/core/AlsExport.cpp` | Direct |  | 29 | Not started |
| FL Studio Mobile .flm import and export | `src/core/FlmImport.cpp` | Direct |  | 29 | Not started |
| DAWproject import and export | `src/core/DawProject.cpp` | Direct |  | 29 | Not started |
| GarageBand .band import | `src/core/BandImport.cpp` | Direct | A .band is a folder package in the Files app | 29 | Not started |
| BandLab .blx import | `src/core/BlxImport.cpp` | Direct |  | 29 | Not started |
| LMMS import | `src/core/LmmsImport.cpp` | Direct |  | 29 | Not started |
| Tracker module import | `src/core/ModuleImport.cpp` | Direct |  | 29 | Not started |
| MIDI import and export | `src/engine/MidiFileIo.cpp` | Direct |  | 29 | Not started |
| DirectWave, GigaStudio, Kontakt, SFZ, SF2, EXS24 | `src/core/SamplerImport.cpp` | Direct |  | 29 | Not started |
| Audio export: WAV, MP3, OGG, FLAC, AIFF, M4A | `src/engine/Exporter.cpp` | Adapt | Destination through the Files app; M4A uses AudioToolbox, which iPadOS has | 29 | Not started |
| Stem export | `src/ui/ExportDialog.cpp` | Adapt | Folder destination through the Files app | 29 | Not started |
| Collect all and save, .lynxpack | `src/engine/ProjectPackage.cpp` | Direct |  | 29 | Not started |
| Missing files window | `src/ui/MissingFilesDialog.cpp` | Adapt | Asks for a folder through the Files app | 28 | Not started |
| Second project in a new window | `src/ui/LynxWindows.cpp` | Blocked | It starts a second LYNX process: the project opens in place of the present one, which is asked about first; copying through the clipboard file stays | 3 | Not started |

### Video and visuals

| Feature | Source | Expectation | What the iPad needs | Phase | Status |
|---|---|---|---|---:|---|
| Video tracks | `src/ui/VideoTracks.cpp` | Adapt | AVFoundation, as on macOS | 43 | Not started |
| Video export | `src/ui/VideoMedia.cpp` | Adapt | Upstream runs ffmpeg; AVAssetWriter takes its place | 43 | Not started |
| Visualisers | `src/ui/VisualGl.cpp` | Adapt | OpenGL ES (deprecated) or Metal | 43 | Not started |

### Plugins

| Feature | Source | Expectation | What the iPad needs | Phase | Status |
|---|---|---|---|---:|---|
| Plugin host and manager | `src/engine/PluginHost.cpp` | Adapt | AUv3 discovery; the scan runs without a child process | 32 | Not started |
| VST3 hosting | `src/engine/PluginHost.cpp` | Blocked | iPadOS runs no plugin binary from outside the app | 40 | Not started |
| CLAP hosting | `src/engine/ClapFormat.cpp` | Limited | Only CLAPs compiled into the app | 35 | Not started |
| VST2 hosting | `src/engine/Vst2Format.cpp` | Blocked | As VST3; upstream has none on macOS either | 40 | Not started |
| ARA 2 (Melodyne) | `src/engine/AraHost.cpp` | Blocked | JUCE has no ARA on iOS and no ARA plugin exists there | 40 | Not started |
| Plugin sandbox | `src/engine/PluginSandbox.cpp` | Limited | No child processes; AUv3 plugins already run outside the app | 34 | Not started |
| JSFX scripts | `src/engine/JsfxFormat.cpp` | Limited | EEL2's interpreter instead of its code generator: slower | 7 | Not started |
| Plugin presets | `src/core/PluginPresets.cpp` | Direct |  | 33 | Not started |
| Stand-ins for missing plugins | `src/core/PluginSubstitutes.cpp` | Direct | The main help for desktop projects on the iPad | 40 | Not started |
| Patcher and racks | `src/ui/PatcherEditor.cpp` | Adapt | Touch cables | 41 | Not started |

### Online and system

| Feature | Source | Expectation | What the iPad needs | Phase | Status |
|---|---|---|---|---:|---|
| Online sessions and chat | `src/engine/LiveSessions.cpp` | Adapt | Upstream loads libcurl at run time; URLSession takes its place | 45 | Not started |
| Plugins shared by a session's host | `src/engine/LiveRemotePlugins.cpp` | Adapt | Lets a PC render its VST plugins for the iPad | 45 | Not started |
| Remote control (web, OSC) | `src/engine/RemoteWeb.cpp` | Adapt | Local network permission; runs while the app is open | 45 | Not started |
| Recent downloads | `src/ui/RecentDownloads.cpp` | Limited | No access to other apps' downloads; a folder the user picks | 28 | Not started |
| Get from a link (direct audio links) | `src/ui/AnalyseSample.cpp` | Adapt |  | 45 | Not started |
| Get from a link (third-party downloader) | `src/ui/Downloader.cpp` | Blocked | It installs and starts another program: off with upstream's own switch (as in the Microsoft Store); direct links stay | 3 | Not started |
| In-app updater | `src/ui/Updater.cpp` | Blocked | An app cannot replace itself: hidden, as in upstream's Store build; a new IPA is installed by hand | 3 | Not started |
| Crash reports (opt-in) | `src/ui/CrashReporter.cpp` | Adapt | Upstream sends with the curl program; URLSession takes its place | 30 | Not started |

**Feature areas by expectation:** Direct 30, Adapt 49, Limited 6, Blocked 6.

## Instruments and channel types (58)

From `InstrumentKind` in `src/core/Song.h`. Checked in Phase 41 by rendering the same project on the desktop and the iPad.

| Name in the source | Source comment | Expectation | Status |
|---|---|---|---|
| `kick` |  | Direct | Not started |
| `snare` |  | Direct | Not started |
| `hat` |  | Direct | Not started |
| `clap` |  | Direct | Not started |
| `synth` |  | Direct | Not started |
| `sampler` |  | Direct | Not started |
| `audioClip` | sampler without transposition that stops at the end of the clip (audio clip channel, as in FL) | Direct | Not started |
| `plugin` | external instrument (VST3), created by the app | Limited: AUv3 plugins and CLAPs compiled into the app | Not started |
| `controller` | makes no sound: notes trigger envelopes that modulate other parameters (FL's Envelope Controller) | Direct | Not started |
| `sakura` | physical string model (FL's Sakura engine, REA_rodada28 §1); parameters in ChannelDef::modelParams | Direct | Not started |
| `drumpad` | physical drum model (FL's Drumpad engine, REA_rodada28 §2); parameters in ChannelDef::modelParams | Direct | Not started |
| `boobass` | FL's BooBass engine (REA_rodada29 §4); multisample read from the user's DLL (samplePath), 3 knobs | Direct | Not started |
| `drumsynth` | FL's Fruity DrumSynth Live (REA_rodada30 §1): 120 patches in modelParams, recorded waves from the user's DLL | Direct | Not started |
| `harmless` | FL's Harmless additive engine (REA_rodada32): raw state in modelParams (layout in core/Harmless.h) | Direct | Not started |
| `sytrus` | FL's Sytrus engine (REA_rodada31): the plugin's raw saved state in ChannelDef::pluginState | Direct | Not started |
| `harmor` | FL's Harmor additive engine (REA_rodada34): the plugin's raw saved state in ChannelDef::pluginState | Direct | Not started |
| `gms` | FL's GMS engine (REA_rodada39 §1): raw saved state in pluginState, wave folder in samplePath | Direct | Not started |
| `morphine` | FL's Morphine engine (REA_rodada39 §2): raw saved state in pluginState, noise sample in samplePath | Direct | Not started |
| `ogun` | FL's Ogun inverse-FFT engine (REA_rodada37): the plugin's raw saved state in ChannelDef::pluginState | Direct | Not started |
| `minisynth` | FL's MiniSynth engine (REA_rodada41): raw saved state in pluginState, path of oscdata.dat in samplePath | Direct | Not started |
| `dx10` | FL's Fruity DX10 FM engine (REA_rodada42): the plugin's raw saved state in ChannelDef::pluginState | Direct | Not started |
| `kepler` | FL's Kepler engine (REA_rodada46): raw saved state in pluginState, the user's engine DLL in samplePath | Direct | Not started |
| `poizone` | FL's PoiZone engine (REA_rodada44): the plugin's raw saved state in ChannelDef::pluginState | Direct | Not started |
| `fruitkick` | FL's Fruit Kick (REA_rodada43 §1): raw saved state (with its envelope snapshot) in pluginState | Direct | Not started |
| `bassdrum` | FL's BassDrum (REA_rodada43 §2): raw saved state in pluginState, the BassDrum folder in samplePath | Direct | Not started |
| `toxic` | FL's Toxic Biohazard engine (REA_rodada45): raw saved state in pluginState, the user's DLL in samplePath | Direct | Not started |
| `threeosc` | FL's 3x Osc engine (REA_rodada47): normalised state in pluginState, custom-wave sample in samplePath | Direct | Not started |
| `autogun` | FL's Autogun (REA_rodada57 §1): Ogun's engine on the raw saved state (pluginState), SG.dat path in samplePath | Direct | Not started |
| `transistorbass` | FL's Transistor Bass (REA_rodada57 §2): raw saved state in pluginState, the user's engine_x64.dll in… | Direct | Not started |
| `simsynth` | FL's SimSynth engine (REA_rodada64 §1–4): the plugin's raw saved state (564 bytes) in ChannelDef::pluginState | Direct | Not started |
| `wasp` | FL 2026's Wasp / Wasp XT (REA_rodada64 §5): a 64-bit placeholder that keeps its state and makes no sound | Direct | Not started |
| `plucked` | FL's Plucked! (REA_rodada65 §1): the plugin's raw saved state (5 knobs) in ChannelDef::pluginState | Direct | Not started |
| `beepmap` | FL's BeepMap (REA_rodada65 §2): the plugin's raw saved state (settings + bitmap) in ChannelDef::pluginState | Direct | Not started |
| `sawer` | FL's Sawer (REA_rodada65 §3): raw saved state in pluginState, the user's Sawer\data.saw in samplePath | Direct | Not started |
| `flkeys` | FL Keys (REA_rodada69 §8): raw saved state in pluginState, wavetable files in zones, .wti table in modelParams | Direct | Not started |
| `granulizer` | FL's Fruity Granulizer engine (REA_rodada67): normalised state in pluginState, the channel's sample in… | Direct | Not started |
| `drumaxx` | FL's Drumaxx engine (REA_rodada67 §6–§9): the plugin's raw saved state ("SSLF" stream) in… | Direct | Not started |
| `slayer` | FL Slayer (REA_rodada68 §2–6): raw saved state in pluginState, the user's Slayer_Engine.dll in samplePath | Direct | Not started |
| `fruitydance` | Fruity Dance (REA_rodada68 §8): a visual plugin (dancing character) that keeps its state and makes no sound | Direct | Not started |
| `directwave` | DirectWave (REA_rodada72): raw saved state in pluginState, one zone per zone of the played program, sample… | Direct | Not started |
| `midiOut` | FL's MIDI Out (REA_rodada16 §1, REA_rodada133 §4): no sound; its notes and MIDI controls go to the plugins… | Adapt: Core MIDI on iPadOS | Not started |
| `patcher` | FL's Patcher as a generator (REA_rodada141): a graph of instruments and effects in ChannelDef::patcher | Direct | Not started |
| `soundfont` | LYNX Soundfont (REA_rodada158, core/SoundFont.h): the .sf2 / .sf3 in samplePath, settings in modelParams | Direct | Not started |
| `layer` | FL's Layer channel (REA_rodada164a, core/Layer.h): no sound; its notes play its children (ChannelDef::layer) | Direct | Not started |
| `dashboard` | FL's Dashboard (REA_rodada164a, core/ControlSurface.h): no sound; a panel of controls in patcher.surface | Direct | Not started |
| `voltage` | FL's Voltage Controller (REA_rodada164a, core/VoltageController.h): its notes as control voltages; FL's | Direct | Not started |
| `vfx` | FL's VFX note processors (round 164b, core/Vfx.h): kind, output port and FL's state in pluginState; no sound | Direct | Not started |
| `videoplayer` | FL's Fruity Video Player (round 165g, core/VideoPlayer.h): FL's state (with the video's path) in | Adapt: AVFoundation, as on macOS | Not started |
| `keplerExo` | FL 2026's Kepler Exo (REA_rodada167d): Kepler's engine with the "Kepler-2" state in pluginState, the user's | Direct | Not started |
| `wavetraveller` | FL's Wave Traveller (REA_rodada167f, core/WaveTraveller.h): FL's state (per-key curves) in pluginState, | Direct | Not started |
| `fruityslicer` | FL's Fruity Slicer (round 180c, core/FruitySlicer.h): FL's state (slices, fades, declick...) in pluginState, | Direct | Not started |
| `slicex` | FL's Slicex (rounds 190h / 190l, core/SlicexInstrument.h): FL's state in pluginState, deck A's sample in | Direct | Not started |
| `fpc` | FL's FPC (round 190q, core/Fpc.h, core/FpcInstrument.h): the kit's FL state in pluginState, the files of its | Direct | Not started |
| `pocketSuperSaw` | Pocket SuperSaw (round 190by, core/PocketSuperSaw.h): FL Studio Mobile's SuperSaw module; its 59 | Direct | Not started |
| `tetra` | Tetra (round 190hs, core/FmSynth.h): LYNX's own 4-operator FM synth (Live's Operator imports onto it); | Direct | Not started |
| `helix` | Helix (round 190ja, core/WavetableSynth.h): LYNX's own wavetable synth (Live's Wavetable imports onto it); | Direct | Not started |
| `braid` | Braid (round 190ko, core/Braid.h): LYNX's own two-engine macro synth (Live's Meld imports onto it); its | Direct | Not started |
| `lynxModel` | LYNX Model (round 190ni, core/physmod/LynxModel.h): LYNX's own physical-modelling instrument (mallets on | Direct | Not started |

## Effects (157)

From `EffectKind` in `src/core/Song.h`. Checked in Phase 41 by rendering the same project on the desktop and the iPad.

| Name in the source | Source comment | Expectation | Status |
|---|---|---|---|
| `eq` |  | Direct | Not started |
| `compressor` |  | Direct | Not started |
| `delay` |  | Direct | Not started |
| `reverb` |  | Direct | Not started |
| `plugin` | external effect (VST3/CLAP), created by the app | Limited: AUv3 plugins and CLAPs compiled into the app | Not started |
| `limiter` |  | Direct | Not started |
| `filter` |  | Direct | Not started |
| `distortion` |  | Direct | Not started |
| `chorus` |  | Direct | Not started |
| `parametricEq` | 7 bands (like FL's Parametric EQ 2) | Direct | Not started |
| `utility` | gain, pan and stereo matrix (FL's Balance, PanOMatic, Stereo Shaper) | Direct | Not started |
| `volumeGate` | per-step gain synced to the bar (Gross Beat's volume) | Direct | Not started |
| `peakController` | does not change the sound: measures the peak and serves as a source for live automation (FL's Peak Controller) | Direct | Not started |
| `pitchShift` | changes pitch without changing duration (two read heads crossfaded) | Direct | Not started |
| `freqShift` | shifts all frequencies by Hz (single sideband, does not preserve harmonics) | Direct | Not started |
| `parallel` | container: parallel effect branches summed (FL's Patcher); see EffectSlot::branches | Direct | Not started |
| `lofi` | sample-rate reduction (sample and hold) and bit reduction (Lo-fi from FL's Effector) | Direct | Not started |
| `effector` | FL's Effector: 12 algorithms with X/Y, LFO and Mod Rate (core/Effector.h) | Direct | Not started |
| `crossover` | one band of a frequency splitter (FL's Frequency Splitter): Linkwitz-Riley high-pass and/or low-pass | Direct | Not started |
| `rhythmGain` | gain following a curve of points in beats, looped, locked to the song (Love Philter envelopes) | Direct | Not started |
| `autoPan` | pan moved by a triangle LFO locked to the song (Love Philter pan LFO) | Direct | Not started |
| `vocoder` | Fruity Vocoder channel vocoder: L modulates, R is the carrier (mono output) | Direct | Not started |
| `pitchCorrect` | pitch correction (FL's Pitcher): detects the pitch and pulls it to the nearest allowed note | Direct | Not started |
| `squeeze` | FL's Fruity Squeeze, exact (REA_rodada29 §2): quantiser, periodic gate, filter; raw values / max | Direct | Not started |
| `vintagePhaser` | FL's Vintage Phaser (REA_rodada29 §3, core/VintagePhaser.h): 36 normalised engine values | Direct | Not started |
| `vocodex` | FL's Vocodex (REA_rodada35, core/Vocodex.h): built from FL's raw state (EffectSlot::state) | Direct | Not started |
| `maximus` | FL's Maximus / Soundgoodizer engine (REA_rodada36/38, core/MaximusFx.h): built from EffectSlot::state | Direct | Not started |
| `fruityLimiter` | FL's Fruity Limiter, exact (REA_rodada48, core/FruityDynamics.h): FL's raw controls / range | Direct | Not started |
| `fruityCompressor` | FL's Fruity Compressor, exact (REA_rodada48, core/FruityDynamics.h): FL's raw controls / range | Direct | Not started |
| `fruityWaveShaper` | FL's Fruity WaveShaper, exact (REA_rodada51, core/FruityShapers.h): curve in EffectSlot::state, controls /… | Direct | Not started |
| `fruitySoftClipper` | FL's Fruity Soft Clipper, exact (REA_rodada51, core/FruityShapers.h): threshold, post / range | Direct | Not started |
| `reeverb2` | FL's Fruity Reeverb 2, exact (REA_rodada49, core/Reeverb2.h): FL's 15 controls + 2 options, (raw − min) /… | Direct | Not started |
| `reeverb1` | FL's Fruity Reeverb (first version), exact (REA_rodada49 §6, core/Reeverb2.h): FL's 10 controls, raw / max | Direct | Not started |
| `fruityDelay2` | FL's Fruity Delay 2, exact (REA_rodada52, core/FruityDelay.h): FL's 8 raw controls / range | Direct | Not started |
| `fruityDelay3` | FL's Fruity Delay 3, exact (REA_rodada52, core/FruityDelay.h): FL's 26 raw controls / range | Direct | Not started |
| `stereoShaper` | FL's Fruity Stereo Shaper, exact (REA_rodada54, core/StereoFx.h): FL's 8 controls / range + difference flag | Direct | Not started |
| `stereoEnhancer` | FL's Fruity Stereo Enhancer, exact (REA_rodada54, core/StereoFx.h): FL's 6 controls / range | Direct | Not started |
| `transientProcessor` | FL's Transient Processor, exact (REA_rodada54, core/StereoFx.h): FL's 9 controls / range | Direct | Not started |
| `spreader` | FL's Spreader, exact (REA_rodada54, core/StereoFx.h): FL's 5 controls / range | Direct | Not started |
| `fruityChorus` | FL's Fruity Chorus, exact (REA_rodada59 §1, core/ChorusFx.h): controls / range | Direct | Not started |
| `hyperChorus` | FL's Hyper Chorus, exact (REA_rodada59 §2, core/ChorusFx.h): (raw − min) / range; instance in… | Direct | Not started |
| `vintageChorus` | FL's Vintage Chorus, exact (REA_rodada59 §3, core/ChorusFx.h): (raw − min) / range; instance in… | Direct | Not started |
| `fruityPanOMatic` | FL's Fruity PanOMatic, exact (REA_rodada58, core/FruityBasicFx.h): pan, volume, LFO; controls / range | Direct | Not started |
| `fruityBalance` | FL's Fruity Balance, exact (REA_rodada58, core/FruityBasicFx.h): balance, volume; controls / range | Direct | Not started |
| `fruityBloodOverdrive` | FL's Fruity Blood Overdrive, exact (REA_rodada58, core/FruityBasicFx.h): 6 controls / range | Direct | Not started |
| `grossBeat` | FL's Gross Beat engine (REA_rodada53, core/GrossBeat.h): slots in EffectSlot::state, parameters in params | Direct | Not started |
| `fruityDelayBank` | FL's Fruity Delay Bank, exact (REA_rodada56, core/FruityDelayBank.h): FL's state in EffectSlot::state,… | Direct | Not started |
| `fruityMultiband` | FL's Fruity Multiband Compressor, exact (REA_rodada56, core/FruityMultiband.h): FL's raw controls / range (+… | Direct | Not started |
| `fruityFastDist` | FL's Fruity Fast Dist, exact (REA_rodada55, core/FlangusFastDist.h): controls / range | Direct | Not started |
| `fruityFlangus` | FL's Fruity Flangus, exact (REA_rodada55, core/FlangusFastDist.h): controls / range | Direct | Not started |
| `fruityFlanger` | FL's Fruity Flanger, exact (REA_rodada55, core/FlangusFastDist.h): controls / range | Direct | Not started |
| `luxeVerb` | FL's LuxeVerb, exact (REA_rodada60, core/LuxeVerb.h): FL's 49 controls (raw − min) / range + 4 sync switches | Direct | Not started |
| `convolver` | FL's Fruity Convolver, exact (REA_rodada60, core/ConvolverFx.h): FL's 4 controls as (raw − min) / range;… | Direct | Not started |
| `equo` | FL's EQUO, exact (REA_rodada61, core/EquoFx.h): FL's state in EffectSlot::state, knobs (raw − min) / range | Direct | Not started |
| `flPitchShifter` | FL's Pitch Shifter, exact (REA_rodada61, core/PitchShifterFl.h): FL's 13 knobs (raw − min) / range + 3 options | Direct | Not started |
| `frequencySplitter` | FL's Frequency Splitter, exact (REA_rodada62, core/FrequencySplitter.h): 26 engine values + output bands | Direct | Not started |
| `fruityFastLP` | FL's Fruity Fast LP, exact (REA_rodada63 §1, core/FruityFilters.h): cutoff, resonance; controls / range | Direct | Not started |
| `fruityFreeFilter` | FL's Fruity Free Filter, exact (REA_rodada63 §2, core/FruityFilters.h): 4 controls / range + CENTER | Direct | Not started |
| `fruityFilter` | FL's Fruity Filter, exact (REA_rodada63 §3, core/FruityFilters.h): 6 controls / range + CENTER | Direct | Not started |
| `hardcore` | FL's Hardcore, exact (REA_rodada71, core/HardcoreFx.h): FL's 50 parameters (cabinet / 20, types / 11);… | Direct | Not started |
| `distructor` | FL's Distructor, exact (REA_rodada71, core/DistructorFx.h): FL's state (+ cabinet impulses) in… | Direct | Not started |
| `multibandDelay` | FL's Multiband Delay, exact (REA_rodada71, core/MultibandDelayFx.h): FL's state in EffectSlot::state, 12… | Direct | Not started |
| `lovePhilter` | FL's Fruity Love Philter, exact (REA_rodada66, core/LovePhilter.h): FL's state in EffectSlot::state, 48… | Direct | Not started |
| `newtone` | FL's Newtone (REA_rodada73, core/NewtoneFx.h): pass-through; in slave mode adds its source sample at the… | Direct | Not started |
| `newtime` | FL's Newtime (REA_rodada73, core/NewtoneFx.h): the same contract (its time warping is not reproduced) | Direct | Not started |
| `facetEq` | LYNX's Facet EQ (MEASURE_fabfilter §9, core/FacetEq.h): 8 matched analog-prototype bands, 42 controls | Direct | Not started |
| `apexLimiter` | LYNX's Apex Limiter (MEASURE_fabfilter §9, core/ApexLimiter.h): look-ahead true-peak limiter, 7 controls | Direct | Not started |
| `ridgeStrip` | LYNX's channel strip (REA_rodada96, core/MixSuite.h): filters, 4-band EQ, compressor, gate / expander | Direct | Not started |
| `glowLeveler` | LYNX's optical leveler (REA_rodada96, core/MixSuite.h) | Direct | Not started |
| `hushDeEsser` | LYNX's de-esser (REA_rodada96, core/MixSuite.h) | Direct | Not started |
| `aether` | LYNX's air band + exciter (REA_rodada96, core/MixSuite.h) | Direct | Not started |
| `ember` | LYNX's saturator (REA_rodada96, core/MixSuite.h) | Direct | Not started |
| `lynxTune` | LYNX Tune, LYNX's own real-time vocal pitch corrector (REA_rodada95, core/LynxTune.h) | Direct | Not started |
| `fruityPhaser` | FL's Fruity Phaser, exact (REA_rodada105_phaser, core/FruityPhaser.h): FL's 9 controls / max | Direct | Not started |
| `epochVerb` | LYNX's Epoch Verb (REA_rodada100, core/LynxVerbs.h): multi-mode vintage-digital reverb, 17 controls | Direct | Not started |
| `atrium` | LYNX's Atrium (REA_rodada100, core/LynxVerbs.h): room reverb, early + late sections, 22 controls | Direct | Not started |
| `foilPlate` | LYNX's Foil Plate (REA_rodada100, core/LynxVerbs.h): plate reverb, 12 controls | Direct | Not started |
| `nebula` | LYNX's Nebula (REA_rodada100, core/LynxVerbs.h): delay-reverb network, 13 controls | Direct | Not started |
| `halo` | LYNX's Halo (REA_rodada100, core/LynxVerbs.h): shimmer reverb, 12 controls | Direct | Not started |
| `horizon` | LYNX's Horizon (REA_rodada100, core/LynxVerbs.h): echo + reverb, 24 controls | Direct | Not started |
| `echoform` | LYNX's multi-mode echo (REA_rodada101, core/EchoSuite.h), 29 controls | Direct | Not started |
| `spiralEcho` | LYNX's frequency-shifting echo (REA_rodada101, core/EchoSuite.h), 8 controls | Direct | Not started |
| `orbit` | LYNX's modulation machine: flangers / choruses / doubler (REA_rodada101, core/EchoSuite.h), 6 controls | Direct | Not started |
| `latticeMod` | LYNX's multitap modulated delay (REA_rodada101, core/EchoSuite.h), 34 controls | Direct | Not started |
| `fruitySend` | FL's Fruity Send, exact (REA_rodada105_send, core/FruityBasicFx.h): pan, volume, dry / range + the insert it… | Direct | Not started |
| `crestCompressor` | LYNX's Crest Compressor (REA_rodada108, core/DynamicsSuite.h): styles, side-chain EQ, character, oversampling | Direct | Not started |
| `prismMultiband` | LYNX's Prism Multiband (REA_rodada108, core/DynamicsSuite.h): 4-band dynamics | Direct | Not started |
| `sentryGate` | LYNX's Sentry Gate (REA_rodada108, core/DynamicsSuite.h): gate / expander | Direct | Not started |
| `quellDenoiser` | LYNX's Quell Denoiser (REA_rodada119, core/VoiceTools.h): one-knob multiband noise suppressor | Direct | Not started |
| `geminiDoubler` | LYNX's Gemini Doubler (REA_rodada119, core/VoiceTools.h): two pitch-shifted delay voices | Direct | Not started |
| `formulaController` | FL's Formula Controller (REA_rodada133, core/FormulaController.h): no sound; output = formula of a, b, c | Direct | Not started |
| `patcher` | FL's Patcher (REA_rodada141, core/Patcher.h): a graph of effects / instruments in EffectSlot::patcher | Direct | Not started |
| `voiceShift` | LYNX's Voice Shift (REA_rodada135s, core/VoiceShift.h): pitch / formant / quantize / robot + drive | Direct | Not started |
| `emphasizer` | FL's Emphasizer, exact (REA_rodada154, core/EmphasizerFx.h): FL's 6 controls / max | Direct | Not started |
| `flFrequencyShifter` | FL's Frequency Shifter, exact (REA_rodada154, core/FreqShifterFl.h): FL's 10 controls (raw − min) / range | Direct | Not started |
| `flLowLifter` | FL's Low Lifter, exact (REA_rodada154, core/LowLifterFl.h): FL's 15 controls / max | Direct | Not started |
| `flPhaseInverter` | FL's Fruity Phase Inverter, exact (REA_rodada165k, core/FlLegacyFx.h): its control / 1024 | Direct | Not started |
| `flCenter` | FL's Fruity Center, exact (REA_rodada165k, core/FlLegacyFx.h): on / off | Direct | Not started |
| `flBassBoost` | FL's Fruity Bass Boost, exact (REA_rodada165k, core/FlLegacyFx.h): frequency, amount / 1024 | Direct | Not started |
| `fl7BandEq` | FL's Fruity 7 Band EQ, exact (REA_rodada165k, core/FlLegacyFx.h): 7 gains (raw + 1800) / 3600 | Direct | Not started |
| `flDelay1` | FL's Fruity Delay (v1), exact (REA_rodada165k, core/FlLegacyFx.h): 6 controls (raw − min) / range | Direct | Not started |
| `waveCandy` | LYNX's analyser in FL's Wave Candy role (REA_rodada164c, core/VisualFx.h): no sound; scope, spectrum, meters | Direct | Not started |
| `visualizer` | LYNX's Visualizer in FL's ZGameEditor Visualizer role (REA_rodada164c): no sound; scene in EffectSlot::state | Adapt: Its OpenGL drawing | Not started |
| `xyController` | FL's X-Y Controller (REA_rodada164a, core/XyController.h): no sound; outputs X, Y follow a pad | Direct | Not started |
| `xyzController` | FL's X-Y-Z Controller (REA_rodada164a, core/XyController.h): the same with a Z axis (mouse wheel) | Direct | Not started |
| `controlSurface` | FL's Control Surface (REA_rodada164a, core/ControlSurface.h): a user panel; output k = params[k] | Direct | Not started |
| `hardwareInsert` | LYNX's hardware insert (REA_rodada164d, core/HardwareInsert.h): send to device outputs, return from inputs,… | Adapt: Needs a multichannel USB interface | Not started |
| `fruityMute2` | FL's Fruity Mute 2, exact (REA_rodada165g §1, core/FlExtraFx.h): mute, channel (L, L + R, R) | Direct | Not started |
| `bigClock` | FL's Fruity Big Clock (REA_rodada165g §2, core/FlExtraFx.h): no sound; the song position in big digits | Direct | Not started |
| `tuner` | FL's Tuner (REA_rodada165g §3, core/FlExtraFx.h): no sound; chromatic tuner fed by the slot's tap | Direct | Not started |
| `htmlNotebook` | FL's Fruity HTML NoteBook (REA_rodada165g §4, core/FlExtraFx.h): no sound; its page's address in… | Direct | Not started |
| `scratcher` | FL's Fruity Scratcher (REA_rodada165g-flscratch165, core/Scratcher.h): turntable over… | Direct | Not started |
| `transmitter` | FL's Transmitter (REA_rodada165g-fltrans165, core/Transmitter.h): transient / sustain splitter, a section… | Direct | Not started |
| `flEmphasis` | FL's Emphasis, exact (REA_rodada167f, core/EmphasisFx.h): FL's 13 controls + 3 options, (raw − min) / range | Direct | Not started |
| `flTransporter` | FL's Transporter, exact (REA_rodada167f-transporter, core/TransporterFl.h): FL's 22 controls (raw − min) /… | Direct | Not started |
| `kilnChannel` | LYNX's console channel (round tp172c7, core/MixSuite.h kiln): six measured console models, drive, noise,… | Direct | Not started |
| `fretChannel` | LYNX's guitar / bass channel strip (round tp172c8, core/MixSuite.h fret): phase correction, EQ, compressor,… | Direct | Not started |
| `shellChannel` | LYNX's drum channel strip (round tp172c8, core/MixSuite.h shell): gate, transient shaper, enhancers,… | Direct | Not started |
| `pocketDistortion` | Pocket Distortion, FL Studio Mobile's Distortion, exact (round 188h, core/PocketFx.h): FLM's 6 values | Direct | Not started |
| `pocketLimiterClassic` | Pocket Limiter Classic, FL Studio Mobile's Limiter (legacy), exact (round 188h, core/PocketFx.h): FLM's 3… | Direct | Not started |
| `pocketLimiter` | Pocket Limiter, FL Studio Mobile's Limiter, exact (round 188h, core/PocketFx.h) | Direct | Not started |
| `pocketLeveller` | Pocket Leveller, FL Studio Mobile's Leveller, exact (round 188h, core/PocketFx.h) | Direct | Not started |
| `pocketGate` | Pocket Gate, FL Studio Mobile's Gate, exact (round 188h, core/PocketFx.h) | Direct | Not started |
| `pocketTranceDelay` | Pocket Trance Delay, FL Studio Mobile's Trance Delay, exact (round 188h, core/PocketFx.h) | Direct | Not started |
| `pocketTapeDelay` | Pocket Tape Delay, FL Studio Mobile's Tape Delay, exact (round 188h, core/PocketFx.h) | Direct | Not started |
| `pocketMultiFx` | Pocket MultiFX, FL Studio Mobile's MultiFX, exact (round 188h, core/PocketMultiFx.cpp): an X/Y pad over 8… | Direct | Not started |
| `strikeShaper` | LYNX's level-independent transient designer (round trans189d, issue #94, core/StrikeShaper.h): attack /… | Direct | Not started |
| `pocketAutoduck` | Pocket Autoduck, FL Studio Mobile's Autoduck, exact (round 189h, core/PocketFx.h) | Direct | Not started |
| `pocketChorus` | Pocket Chorus, FL Studio Mobile's Chorus, exact (round 189h, core/PocketFx.h) | Direct | Not started |
| `pocketSpacer` | Pocket Spacer, FL Studio Mobile's Spacer, exact (round 189h, core/PocketFx.h) | Direct | Not started |
| `pocketStereoizer` | Pocket Stereoizer, FL Studio Mobile's Stereoizer, exact (round 189h, core/PocketFx.h) | Direct | Not started |
| `pocketWowFlutter` | Pocket Wow & Flutter, FL Studio Mobile's Wow & Flutter (round 189h, core/PocketFxB.cpp) | Direct | Not started |
| `pocketPhaser` | Pocket Phaser, FL Studio Mobile's Phaser (round 189h, core/PocketFxB.cpp) | Direct | Not started |
| `pocketFlanger` | Pocket Flanger, FL Studio Mobile's Flanger (round 189h, core/PocketFxB.cpp) | Direct | Not started |
| `pocketTremolo` | Pocket Tremolo, FL Studio Mobile's Tremolo (round 189h, core/PocketFxB.cpp) | Direct | Not started |
| `pocketWaveshaper` | Pocket Waveshaper, FL Studio Mobile's Waveshaper, exact (round 189h, core/PocketFxC.cpp): FLM's 20 values | Direct | Not started |
| `pocketCompressor` | Pocket Compressor, FL Studio Mobile's Compressor, exact (round 189h, core/PocketFxC.cpp): FLM's 9 values | Direct | Not started |
| `pocketSpreader` | Pocket Spreader, FL Studio Mobile's Spreader, exact (round 189h, core/PocketFxC.cpp): FL's Spreader engine,… | Direct | Not started |
| `pocketComb` | Pocket Comb Filter, FL Studio Mobile's Comb Filter (round 190by, core/PocketFxD.cpp): FLM's 11 values | Direct | Not started |
| `pocketMultiband` | Pocket Multiband Compressor, FL Studio Mobile's Multiband Compressor (round 190by, core/PocketFxD.cpp):… | Direct | Not started |
| `pocketTapeStop` | Pocket Tape Stop, FL Studio Mobile's Tape Stop (round 190by, core/PocketFxD.cpp): FLM's 7 values | Direct | Not started |
| `pocketEq` | Pocket EQ, FL Studio Mobile's Equalizer ("Param EQ", module 3): FLM's 20 values | Direct | Not started |
| `pocketGraphicEq` | Pocket Graphic EQ, FL Studio Mobile's Graphic EQ (module 7): FLM's 8 values | Direct | Not started |
| `pocketFilter` | Pocket Filter, FL Studio Mobile's Filter (module 9): FLM's 4 values | Direct | Not started |
| `pocketReverbClassic` | Pocket Reverb Classic, FL Studio Mobile's Reverb (legacy, module 12): FLM's 21 values | Direct | Not started |
| `pocketReverb2` | Pocket Reverb 2, FL Studio Mobile's Reverb 2 (module 35): FLM's 18 values | Direct | Not started |
| `pocketReverb` | Pocket Reverb, FL Studio Mobile's Reverb (module 32): FLM's 15 values | Direct | Not started |
| `rackMixer` | a rack chain's mixer (round 183c, core/Rack.h): volume (Live's chain taper), pan, chain-select gain; inside… | Direct | Not started |
| `edison` | FL's Edison (round 190cd, core/EdisonFx.h): an audio editor in the slot — records the slot's input, plays… | Direct | Not started |
| `anvilBus` | LYNX's drum-bus processor (round 190fk, core/AnvilBus.h): drive (3 types), crunch, damp, transients, boom,… | Direct | Not started |
| `corrode` | LYNX's degrader (round 190kk, core/Corrode.h): a short delay moved by a sine or band-passed noise; Live's… | Direct | Not started |
| `soundboard` | LYNX's resonant body (round 190kk, core/Soundboard.h): a bank of tuned modes laid out as 7 objects; Live's… | Direct | Not started |
| `platter` | LYNX's record-wear effect (round 190kk, core/Platter.h): tracing / pinch distortion on a band, crackle;… | Direct | Not started |
| `timeprism` | LYNX's spectral freezer and delay (round 190ko, core/Timeprism.h); Live's Spectral Time imports onto it | Direct | Not started |
| `harmonia` | LYNX's spectral resonator (round 190ko, core/Harmonia.h): a bank of partials the input's spectrum excites;… | Direct | Not started |
| `diptych` | LYNX's stereo dimension chorus (round 190vk, issue #398, core/Diptych.h): two companded BBD lines swept in… | Direct | Not started |
| `surroundPanner` | LYNX's 2D VBAP panner (round 190ya, issue #289, core/SurroundPanner.h): sends its input to the Master's… | Direct | Not started |

## Commands (551)

From `src/core/KeyMap.cpp`. Every one must be reachable by touch, not only from a keyboard (Phase 42).

<details>
<summary>global (135)</summary>

| Command | What it does | Status |
|---|---|---|
| `transport.playStop` | Play / stop (back to where playback started) | Not started |
| `transport.pause` | Play / pause | Not started |
| `transport.playFromStart` | Play, or stop at the start of the song or pattern | Not started |
| `transport.toStart` | Move the playback marker to the start of the song or pattern | Not started |
| `transport.toggleMode` | Pattern / song mode | Not started |
| `transport.nextMarker` | Jump to the next song marker (Quantize song jumps while playing) | Not started |
| `transport.previousMarker` | Jump to the previous song marker | Not started |
| `view.typingPiano` | Typing keyboard to piano on/off | Not started |
| `options.multilink` | Multilink to controllers on/off | Not started |
| `view.toolbar` | Show or hide the toolbar panels | Not started |
| `view.audioEditor` | Open the audio editor | Not started |
| `view.tempoTapper` | Tempo tapper (tap the tempo) | Not started |
| `view.sampleBrowser` | Sample browser (separate window) | Not started |
| `view.notes` | Show or hide the Notes window (project, track, insert, marker and clip notes) | Not started |
| `view.lyrics` | Show or hide the Lyrics panel (the song's words, beside the Playlist) | Not started |
| `channel.soloSelected` | Solo the selected channel (from any window) | Not started |
| `automation.lastTweaked` | Create automation clip for the last tweaked control | Not started |
| `automation.volume` | Create volume automation for the selected channel (Mixer: the selected insert) | Not started |
| `automation.pan` | Create pan automation for the selected channel (Mixer: the selected insert) | Not started |
| `panel.playlist` | Show, focus or hide the Playlist | Not started |
| `panel.channelRack` | Show, focus or hide the Channel Rack | Not started |
| `panel.pianoRoll` | Show, focus or hide the Piano Roll | Not started |
| `panel.browser` | Show, focus or hide the Browser | Not started |
| `panel.quickAdd` | Quick-add palette: instruments and effects (press again to close) | Not started |
| `view.pluginPicker` | Plugin picker: every generator and effect, the categories as tabs (press again to close) | Not started |
| `view.projectPicker` | Project picker: the patterns and channels (press again to close) | Not started |
| `panel.mixer` | Show, focus or hide the Mixer | Not started |
| `view.pluginDatabase` | Plugin database (in the Browser) | Not started |
| `view.midiSettings` | MIDI settings (press again to close) | Not started |
| `view.projectInfo` | Project info (press again to close) | Not started |
| `view.settings` | Settings (press again to close) | Not started |
| `view.closeWindows` | Close all windows (plugins, channel settings, tools) | Not started |
| `view.detailToggle` | Clip-launch workflow: show or hide the detail view | Not started |
| `view.detailClip` | Clip-launch workflow: clip view | Not started |
| `view.detailDevices` | Clip-launch workflow: device view | Not started |
| `view.detailSwitch` | Clip-launch workflow: switch between clip view and device view | Not started |
| `view.detailInfo` | Clip-launch workflow: show or hide the Info View | Not started |
| `view.hotSwap` | Hot-swap: link the Browser to the selected device, instrument or sample (again: end) | Not started |
| `view.closePluginWindows` | Close all plugin windows | Not started |
| `view.closeUnfocusedWindows` | Close all windows except the focused one | Not started |
| `view.alignChannelEditors` | Align all channel editors | Not started |
| `view.touchKeyboard` | Show or hide the Touch keyboard | Not started |
| `transport.fill` | Fill on or off (notes with a Fill condition) | Not started |
| `view.tracker` | Show or hide the Tracker (the pattern's notes as rows and channels) | Not started |
| `panel.maximisePlaylist` | Maximize or restore the Playlist | Not started |
| `pattern.next` | Next pattern | Not started |
| `pattern.previous` | Previous pattern | Not started |
| `pattern.nextEmpty` | Next empty pattern (and name it) | Not started |
| `pattern.firstEmpty` | First empty pattern (and name it) | Not started |
| `pattern.nextEmptyNoName` | Next empty pattern (no naming) | Not started |
| `pattern.rename` | Rename and color the pattern | Not started |
| `pattern.insert` | Insert an empty pattern before the current one | Not started |
| `pattern.clone` | Clone the current pattern | Not started |
| `pattern.delete` | Delete the current pattern | Not started |
| `pattern.moveUp` | Move the current pattern up | Not started |
| `pattern.moveDown` | Move the current pattern down | Not started |
| `pattern.openInBrowser` | Open the current pattern in the project browser | Not started |
| `transport.record` | Recording on/off | Not started |
| `transport.metronome` | Metronome on/off | Not started |
| `record.countIn` | Count-in before recording on/off | Not started |
| `record.waitForInput` | Recording waits for the first note on/off | Not started |
| `record.blend` | Blend recorded notes on/off (off: replace) | Not started |
| `record.loop` | Loop record on/off | Not started |
| `record.stepEdit` | Step edit on/off | Not started |
| `record.stepSkip` | Step edit: skip forward a step (a rest; held notes get longer) | Not started |
| `record.stepBack` | Step edit: step back | Not started |
| `record.punch` | Punch in/out on the loop region on/off | Not started |
| `record.quickAudio` | Record audio now: arm the selected insert and record (press again to stop) | Not started |
| `record.captureMidi` | Capture MIDI: the notes just played without recording into the pattern | Not started |
| `record.captureAutomation` | Capture automation: the moves just made without recording become automation | Not started |
| `file.new` | New project | Not started |
| `file.open` | Open project | Not started |
| `file.save` | Save project | Not started |
| `file.saveAs` | Save project as | Not started |
| `file.saveNewVersion` | Save new version (Song_2, Song_3...) | Not started |
| `file.openProjectFolder` | Open the project's folder in the file manager | Not started |
| `file.importAudio` | Import audio file... | Not started |
| `file.recent1` | Open recent project 1 | Not started |
| `file.recent2` | Open recent project 2 | Not started |
| `file.recent3` | Open recent project 3 | Not started |
| `file.recent4` | Open recent project 4 | Not started |
| `file.recent5` | Open recent project 5 | Not started |
| `file.recent6` | Open recent project 6 | Not started |
| `file.recent7` | Open recent project 7 | Not started |
| `file.recent8` | Open recent project 8 | Not started |
| `file.recent9` | Open recent project 9 | Not started |
| `file.recent10` | Open recent project 10 | Not started |
| `file.export` | Export audio | Not started |
| `file.exportWav` | Export a Wave file | Not started |
| `file.exportMp3` | Export an MP3 file | Not started |
| `file.exportMidi` | Export a MIDI file | Not started |
| `file.exportMaster` | Export and master the project | Not started |
| `file.exit` | Exit LYNX SHARE (asks to save the changes first) | Not started |
| `tools.consolidateSelection` | Consolidate playlist selection (from selection start) | Not started |
| `tools.consolidateSelectionSongStart` | Consolidate playlist selection (from song start) | Not started |
| `edit.undo` | Undo | Not started |
| `edit.undoBackwards` | Undo backwards | Not started |
| `edit.redo` | Redo | Not started |
| `edit.history` | Undo history | Not started |
| `tools.stopSound` | Stop sound (all notes off) | Not started |
| `help.shortcuts` | Shortcut sheet (press again to close) | Not started |
| `help.fullHint` | Hold to read the full hint of the control under the mouse | Not started |
| `help.searchActions` | Search every LYNX action and run it | Not started |
| `help.toolsGuide` | Tools guide: every window, tool, instrument and effect, with Show me | Not started |
| `tools.analyseSample` | Analyze sample: the tempo, key and loudness of an audio file, and use them in the project | Not started |
| `tools.extractStems` | Extract stems from the selected audio clip: drums, bass, instruments and vocals on new tracks | Not started |
| `tools.convertToMidi` | Convert the selected audio clip to MIDI notes | Not started |
| `tools.sliceToMidiTrack` | Slice the selected audio clip to a new MIDI track | Not started |
| `tools.detectTempo` | Detect the tempo of the selected audio clip | Not started |
| `tools.detectKey` | Detect the key of the selected audio clip (Analyze sample) | Not started |
| `tools.detectChords` | Detect the chords of the selected audio clip to the Chord lane | Not started |
| `tools.autoWarp` | Auto-warp the selected audio clip to the project's tempo | Not started |
| `view.commandPalette` | Command palette: find and run any command, menu item, LYNX extra or setting | Not started |
| `view.startPage` | Start page: the recent projects and templates (press again to close) | Not started |
| `view.shortcutManager` | Manage shortcuts (press again to close) | Not started |
| `view.pinPageNext` | Pinned actions: next page | Not started |
| `view.pinPagePrevious` | Pinned actions: previous page | Not started |
| `browser.search` | Search the Browser | Not started |
| `custom.1` | Custom action 1 | Not started |
| `custom.2` | Custom action 2 | Not started |
| `custom.3` | Custom action 3 | Not started |
| `custom.4` | Custom action 4 | Not started |
| `custom.5` | Custom action 5 | Not started |
| `custom.6` | Custom action 6 | Not started |
| `custom.7` | Custom action 7 | Not started |
| `custom.8` | Custom action 8 | Not started |
| `custom.9` | Custom action 9 | Not started |
| `audioEditor.nextTransient` | Audio editor / Clip View: cursor to the next transient | Not started |
| `audioEditor.prevTransient` | Audio editor / Clip View: cursor to the previous transient | Not started |
| `audioEditor.extendToNextTransient` | Audio editor / Clip View: extend the selection to the next transient | Not started |
| `audioEditor.extendToPrevTransient` | Audio editor / Clip View: extend the selection to the previous transient | Not started |
| `snap.toggle` | Snap on/off, from any window (the main snap) | Not started |
| `mixer.unsoloAll` | Un-solo all / restore (mixer) | Not started |
| `mixer.unmuteAll` | Un-mute all / restore (mixer) | Not started |
| `mixer.inputMonitoring` | Input monitoring on/off (selected mixer track) | Not started |

</details>

<details>
<summary>channelRack (29)</summary>

| Command | What it does | Status |
|---|---|---|
| `rack.selectPrevious` | Select the channel above | Not started |
| `rack.selectNext` | Select the channel below | Not started |
| `rack.extendUp` | Extend the selection up | Not started |
| `rack.extendDown` | Extend the selection down | Not started |
| `rack.moveUp` | Move the selected channels up | Not started |
| `rack.moveDown` | Move the selected channels down | Not started |
| `rack.selectAll` | Select all channels | Not started |
| `rack.clone` | Clone the selected channels | Not started |
| `rack.deleteSelected` | Delete the selected channels | Not started |
| `rack.shiftDragSelection` | Channel rack: Shift+drag on a knob moves every selected channel's, on/off (LYNX) | Not started |
| `rack.selectionControls` | Channel rack: knobs and mute switches act on every selected channel, on/off (LYNX) | Not started |
| `rack.cut` | Cut the selected channels' steps | Not started |
| `rack.copy` | Copy the selected channels' steps | Not started |
| `rack.paste` | Paste steps into the selected channels | Not started |
| `rack.sendToInserts` | Route to free mixer track | Not started |
| `rack.graphEditor` | Step graph lanes on/off | Not started |
| `rack.pianoRollView` | Piano-roll view of all channels on/off | Not started |
| `rack.follow` | Follow the playhead (page along with the playing step) on/off | Not started |
| `rack.groupSelected` | Put the selected channels in a new filter group | Not started |
| `rack.rename` | Rename and color the selected channel | Not started |
| `rack.changeIcon` | Change the selected channel's icon | Not started |
| `rack.rotateLeft` | Rotate the selected channels' steps left | Not started |
| `rack.rotateRight` | Rotate the selected channels' steps right | Not started |
| `rack.filterPrevious` | Previous filter group | Not started |
| `rack.filterNext` | Next filter group | Not started |
| `rack.mixerSelectors` | Show mixer track selectors | Not started |
| `rack.zipSelected` | Zip selected | Not started |
| `rack.unzipAll` | Unzip all | Not started |
| `rack.restretchAll` | Restretch all | Not started |

</details>

<details>
<summary>pianoRoll (119)</summary>

| Command | What it does | Status |
|---|---|---|
| `pianoRoll.toStart` | Move the playback marker to start | Not started |
| `pianoRoll.arpeggiate` | Arpeggiate... | Not started |
| `pianoRoll.strum` | Strum... | Not started |
| `pianoRoll.flip` | Flip... | Not started |
| `pianoRoll.randomise` | Randomize... | Not started |
| `pianoRoll.scaleLevels` | Scale levels... | Not started |
| `pianoRoll.limit` | Limit to a range... | Not started |
| `pianoRoll.quantize` | Quantize... | Not started |
| `pianoRoll.chop` | Chop... | Not started |
| `pianoRoll.liveGridNarrower` | Clip-launch editor: narrow the grid | Not started |
| `pianoRoll.liveGridWider` | Clip-launch editor: widen the grid | Not started |
| `pianoRoll.liveGridTriplet` | Clip-launch editor: triplet grid | Not started |
| `pianoRoll.liveGridSnap` | Clip-launch editor: snap to grid | Not started |
| `pianoRoll.liveGridFixed` | Clip-launch editor: fixed or adaptive grid | Not started |
| `pianoRoll.liveQuantize` | Clip-launch editor: quantize | Not started |
| `pianoRoll.liveQuantizeSettings` | Clip-launch editor: quantize settings... | Not started |
| `pianoRoll.flam` | Flam... | Not started |
| `pianoRoll.claw` | Claw machine... | Not started |
| `pianoRoll.lfo` | LFO... | Not started |
| `pianoRoll.articulate` | Articulate... | Not started |
| `pianoRoll.riffMachine` | Riff machine... | Not started |
| `pianoRoll.chordProgression` | Generate chord progression... | Not started |
| `pianoRoll.chordHelper` | Chord helper... | Not started |
| `pianoRoll.runLastScript` | Run last script again | Not started |
| `pianoRoll.colourSelected` | Color the selected notes with the note color | Not started |
| `pianoRoll.selectByColour` | Select the notes of the same color | Not started |
| `pianoRoll.invertSelection` | Invert the note selection | Not started |
| `pianoRoll.selectTimeAround` | Select time around selection | Not started |
| `pianoRoll.timePrevious` | Select previous time | Not started |
| `pianoRoll.timeNext` | Select next time | Not started |
| `pianoRoll.groupNotes` | Group the selected notes | Not started |
| `pianoRoll.ungroupNotes` | Ungroup the selected notes | Not started |
| `pianoRoll.zoomIn` | Zoom in | Not started |
| `pianoRoll.zoomOut` | Zoom out | Not started |
| `pianoRoll.zoom1` | Zoom: one bar | Not started |
| `pianoRoll.zoom2` | Zoom: four bars | Not started |
| `pianoRoll.zoom3` | Zoom: sixteen bars | Not started |
| `pianoRoll.zoomAll` | Zoom to show everything | Not started |
| `pianoRoll.zoomSelection` | Zoom to the selection | Not started |
| `pianoRoll.previousView` | Previous view (before the zoom to the selection) | Not started |
| `pianoRoll.restoreSelection` | Restore selection | Not started |
| `pianoRoll.centrePlayhead` | Center the view on the playhead | Not started |
| `pianoRoll.quickQuantize` | Quick quantize (starts and lengths) | Not started |
| `pianoRoll.quantizeStarts` | Quantize starts | Not started |
| `pianoRoll.quantizeHalf` | Quantize starts 50% (halfway to the grid) | Not started |
| `pianoRoll.discardLengths` | Discard lengths | Not started |
| `pianoRoll.shrinkToGrid` | Shrink to grid | Not started |
| `pianoRoll.follow` | Follow the playhead (auto scrolling) on/off | Not started |
| `pianoRoll.eventPaneAlternate` | Event editor: alternate size | Not started |
| `pianoRoll.gridHighlights` | Note grid highlights on/off | Not started |
| `pianoRoll.backgroundWave` | Background waveform on/off | Not started |
| `pianoRoll.showChordName` | Show chord name for selection on/off | Not started |
| `pianoRoll.songBarsRuler` | Piano roll ruler: song bars on/off | Not started |
| `pianoRoll.shiftSelectsInDraw` | Piano roll: Shift selects with the Draw tool too, and only adds, on/off (LYNX) | Not started |
| `pianoRoll.stackedLanes` | Piano roll: stacked controller lanes on/off (LYNX) | Not started |
| `pianoRoll.selectRandomOne` | Select one at random | Not started |
| `pianoRoll.selectRandomMore` | Select more at random | Not started |
| `pianoRoll.selectOddSteps` | Select odd (swung) notes | Not started |
| `pianoRoll.stampNone` | Stamp: none (single notes) | Not started |
| `pianoRoll.insertSpace` | Insert space (the time selection) | Not started |
| `pianoRoll.sliceInsertSpace` | Slice & insert space | Not started |
| `pianoRoll.deleteSpace` | Delete space (the time selection) | Not started |
| `pianoRoll.trimSpace` | Trim to the time selection | Not started |
| `pianoRoll.deleteAll` | Delete all the channel's notes | Not started |
| `pianoRoll.insertControllerValue` | Insert current controller value | Not started |
| `pianoRoll.importMidi` | Import MIDI file... | Not started |
| `pianoRoll.exportMidi` | Export as MIDI file... | Not started |
| `pianoRoll.pasteMidiClipboard` | Paste from MIDI clipboard... | Not started |
| `pianoRoll.copyMidiClipboard` | Copy to MIDI clipboard | Not started |
| `pianoRoll.openScore` | Open score... | Not started |
| `pianoRoll.saveScore` | Save score as... | Not started |
| `pianoRoll.browseScores` | Browse scores | Not started |
| `pianoRoll.markerAdd` | Pattern time markers: Add one... | Not started |
| `pianoRoll.markerAuto` | Pattern time markers: Add auto | Not started |
| `pianoRoll.markerSignature` | Pattern time markers: Add time signature change... | Not started |
| `pianoRoll.tool.pencil` | Tool: Draw | Not started |
| `pianoRoll.tool.brush` | Tool: Paint | Not started |
| `pianoRoll.tool.drumPaint` | Tool: Paint drum sequencer | Not started |
| `pianoRoll.tool.eraser` | Tool: Delete | Not started |
| `pianoRoll.tool.mute` | Tool: Mute | Not started |
| `pianoRoll.tool.knife` | Tool: Slice | Not started |
| `pianoRoll.tool.lasso` | Tool: Select | Not started |
| `pianoRoll.tool.zoom` | Tool: Zoom | Not started |
| `pianoRoll.tool.listen` | Tool: Playback | Not started |
| `pianoRoll.slide` | Slide notes on/off (new notes) | Not started |
| `pianoRoll.porta` | Porta notes on/off (new notes) | Not started |
| `pianoRoll.scaleSnap` | Snap notes to the scale on/off | Not started |
| `pianoRoll.previousChannel` | Previous channel | Not started |
| `pianoRoll.nextChannel` | Next channel | Not started |
| `pianoRoll.previousChannelWithNotes` | Previous channel with notes | Not started |
| `pianoRoll.nextChannelWithNotes` | Next channel with notes | Not started |
| `pianoRoll.selectAll` | Select all notes | Not started |
| `pianoRoll.copy` | Copy the selected notes | Not started |
| `pianoRoll.cut` | Cut the selected notes (all when none is selected) | Not started |
| `pianoRoll.paste` | Paste notes | Not started |
| `pianoRoll.duplicate` | Duplicate the selected notes (to the right) | Not started |
| `pianoRoll.portamento` | Portamento on/off (the selected notes) | Not started |
| `pianoRoll.deselect` | Deselect (notes and time) | Not started |
| `pianoRoll.delete` | Delete the selected notes | Not started |
| `pianoRoll.glue` | Join touching notes (the selected notes, all when none is selected) | Not started |
| `pianoRoll.legato` | Make legato (the selected notes, all when none is selected) | Not started |
| `pianoRoll.rotateLeft` | Rotate the notes left within the bar | Not started |
| `pianoRoll.rotateRight` | Rotate the notes right within the bar | Not started |
| `pianoRoll.ghostNotes` | Show ghost notes on/off | Not started |
| `pianoRoll.ghostEditable` | Ghost notes are editable on/off | Not started |
| `pianoRoll.resizeFromLeft` | Allow resizing notes from the left on/off | Not started |
| `pianoRoll.muteNotes` | Mute the selected notes (all when none is selected) | Not started |
| `pianoRoll.unmuteNotes` | Unmute the selected notes (all when none is selected) | Not started |
| `pianoRoll.transposeUp` | Transpose up (the selected notes, a semitone) | Not started |
| `pianoRoll.transposeDown` | Transpose down (the selected notes, a semitone) | Not started |
| `pianoRoll.octaveUp` | Transpose one octave up (the selected notes) | Not started |
| `pianoRoll.octaveDown` | Transpose one octave down (the selected notes) | Not started |
| `pianoRoll.shiftLeft` | Shift left (the selected notes, one grid step) | Not started |
| `pianoRoll.shiftRight` | Shift right (the selected notes, one grid step) | Not started |
| `pianoRoll.arrowUp` | Up arrow: scroll up (FL), or transpose the selected notes up | Not started |
| `pianoRoll.arrowDown` | Down arrow: scroll down (FL), or transpose the selected notes down | Not started |
| `pianoRoll.arrowLeft` | Left arrow: scroll left (FL), or shift the selected notes left | Not started |
| `pianoRoll.arrowRight` | Right arrow: scroll right (FL), or shift the selected notes right | Not started |
| `pianoRoll.snapToggle` | Snap on/off (the main snap) | Not started |

</details>

<details>
<summary>playlist (135)</summary>

| Command | What it does | Status |
|---|---|---|
| `playlist.zoomIn` | Zoom in | Not started |
| `playlist.zoomOut` | Zoom out | Not started |
| `playlist.zoom1` | Zoom: one bar | Not started |
| `playlist.zoom2` | Zoom: four bars | Not started |
| `playlist.zoom3` | Zoom: sixteen bars | Not started |
| `playlist.zoomAll` | Zoom to show everything | Not started |
| `playlist.zoomSelection` | Zoom to the selection | Not started |
| `playlist.previousView` | Previous view (before the zoom to the selection) | Not started |
| `playlist.restoreSelection` | Restore selection | Not started |
| `playlist.centrePlayhead` | Center the view on the playhead | Not started |
| `playlist.rippleDelete` | Delete the selected clips and close the gaps | Not started |
| `playlist.ripple` | Ripple editing on/off | Not started |
| `playlist.autoCrossfades` | Automatic crossfades (current project) on/off | Not started |
| `playlist.linkTracks` | Link Playlist tracks to mixer tracks: route track N to insert N (current project) on/off | Not started |
| `playlist.trackInserts` | Show insert effects on linked tracks on/off | Not started |
| `playlist.showHiddenTracks` | Show hidden tracks on/off | Not started |
| `playlist.hideUnusedTracks` | Hide unused tracks | Not started |
| `playlist.patternBlocks` | Pattern blocks (current project) on/off | Not started |
| `playlist.automationLanes` | Automation lanes on/off | Not started |
| `playlist.wheelZones` | Wheel: scroll over the track headers, zoom over the arrangement on/off | Not started |
| `playlist.addStretchMarker` | Add a stretch marker at the mouse | Not started |
| `playlist.stretchLonger` | Stretch the selected audio clips one grid step longer | Not started |
| `playlist.stretchShorter` | Stretch the selected audio clips one grid step shorter | Not started |
| `playlist.stretchLongerFine` | Stretch the selected audio clips a tenth of a grid step longer | Not started |
| `playlist.stretchShorterFine` | Stretch the selected audio clips a tenth of a grid step shorter | Not started |
| `playlist.stretchFromPosition` | Stretch from the song position on/off | Not started |
| `editing.tempTools` | Hold a tool key for a temporary tool on/off | Not started |
| `playlist.pointerClick` | Pointer click (a click on an empty spot selects and moves the song position) on/off | Not started |
| `playlist.clipLanes` | Automation clips as lanes under their tracks on/off | Not started |
| `playlist.headerWidth` | Drag the track header column's right edge to widen it on/off | Not started |
| `playlist.midiDrop` | MIDI files dropped on the Playlist become pattern clips on/off | Not started |
| `playlist.clipsToLanes` | Move automation clips into their tracks' lanes | Not started |
| `playlist.lanesToClips` | Turn automation lanes back into clips | Not started |
| `playlist.selectedClipsToLanes` | Move the selected automation clips into their tracks' lanes | Not started |
| `playlist.laneRangeToClip` | Make an automation clip from the time selection of the selected track's lanes | Not started |
| `layout.trackOnly` | Track-only mode on/off | Not started |
| `layout.convertTrackOnly` | Convert project to Track-only | Not started |
| `playlist.pickerPanel` | Picker panel on / off | Not started |
| `playlist.blocksToClips` | Turn pattern blocks into clips | Not started |
| `playlist.selectTimeAround` | Select time around selection | Not started |
| `playlist.swipeSelectionToComp` | Send the time selection of the take lane to its comp | Not started |
| `playlist.timePrevious` | Select previous time | Not started |
| `playlist.timeNext` | Select next time | Not started |
| `playlist.nextTransient` | Song position to the next transient of the selected audio clips | Not started |
| `playlist.prevTransient` | Song position to the previous transient of the selected audio clips | Not started |
| `playlist.extendToNextTransient` | Extend the time selection to the next transient | Not started |
| `playlist.extendToPrevTransient` | Extend the time selection to the previous transient | Not started |
| `playlist.markerAdd` | Time markers: Add one... | Not started |
| `playlist.markerAuto` | Time markers: Add auto | Not started |
| `playlist.markerSignature` | Time markers: Add time signature change... | Not started |
| `playlist.markerLoop` | Time markers: Place loop | Not started |
| `playlist.pitchClipsDown` | Pitch selected audio clips one semitone down | Not started |
| `playlist.pitchClipsUp` | Pitch selected audio clips one semitone up | Not started |
| `playlist.reverseClips` | Reverse selected audio clips | Not started |
| `playlist.pitchClipsDownIncremental` | Pitch selected audio clips down, one semitone more for each (incremental) | Not started |
| `playlist.pitchClipsUpIncremental` | Pitch selected audio clips up, one semitone more for each (incremental) | Not started |
| `playlist.quantizeStarts` | Quantize the clips' starts | Not started |
| `playlist.quantizeHalf` | Quantize the clips' starts 50% (halfway to the grid) | Not started |
| `playlist.follow` | Follow the playhead (auto scrolling) on/off | Not started |
| `playlist.tool.pencil` | Tool: Draw | Not started |
| `playlist.tool.brush` | Tool: Paint | Not started |
| `playlist.tool.eraser` | Tool: Delete | Not started |
| `playlist.tool.mute` | Tool: Mute | Not started |
| `playlist.tool.knife` | Tool: Slice | Not started |
| `playlist.tool.lasso` | Tool: Select | Not started |
| `playlist.tool.zoom` | Tool: Zoom | Not started |
| `playlist.tool.listen` | Tool: Playback | Not started |
| `playlist.tool.slip` | Tool: Slip | Not started |
| `playlist.snapToggle` | Snap on/off (the main snap) | Not started |
| `playlist.changeIcon` | Change the selected tracks' icon | Not started |
| `playlist.performanceMode` | Performance mode on/off (launch the clips before the Start marker) | Not started |
| `playlist.zoomPerformance` | Zoom on the performance clips | Not started |
| `playlist.perfClipProgress` | Show the performance clips' progress | Not started |
| `playlist.perfTrackProgress` | Show the performance tracks' progress | Not started |
| `playlist.mergePatternClips` | Merge pattern clips | Not started |
| `playlist.mergeSimilarClips` | Merge similar pattern clips | Not started |
| `playlist.mergeAutomationClips` | Merge automation clips | Not started |
| `playlist.cloneTracks` | Clone selected playlist track(s) | Not started |
| `playlist.muteTracks` | Mute / unmute the selected playlist track(s) | Not started |
| `playlist.soloTrack` | Solo / unsolo the selected playlist track | Not started |
| `playlist.insertSpace` | Insert space (the time selection's length, across all tracks) | Not started |
| `playlist.deleteSpace` | Delete space (the time selection, across all tracks) | Not started |
| `playlist.delete` | Delete the selected clips | Not started |
| `playlist.makeUnique` | Make the selected clips unique | Not started |
| `playlist.muteClips` | Mute the selected clips (all when none is selected) | Not started |
| `playlist.unmuteClips` | Unmute the selected clips (all when none is selected) | Not started |
| `playlist.stretchMode` | Stretch audio when resizing audio clips on/off | Not started |
| `playlist.createVariants` | Create variants when stretching audio clips on/off | Not started |
| `playlist.lockAllToContent` | Lock all playlist tracks to content | Not started |
| `playlist.unlockAllFromContent` | Unlock all playlist tracks from content | Not started |
| `playlist.resetEmptyTracks` | Reset empty playlist tracks | Not started |
| `playlist.collapseAllGroups` | Collapse all grouped tracks | Not started |
| `playlist.expandAllGroups` | Expand all grouped tracks | Not started |
| `playlist.purgeUnusedAudio` | Purge unused audio clips | Not started |
| `playlist.shiftLeft` | Shift the selected clips left (one snap step) | Not started |
| `playlist.shiftRight` | Shift the selected clips right (one snap step) | Not started |
| `playlist.shiftUp` | Shift the selected clips up (one track) | Not started |
| `playlist.shiftDown` | Shift the selected clips down (one track) | Not started |
| `playlist.moveTrackUp` | Move the selected tracks up | Not started |
| `playlist.moveTrackDown` | Move the selected tracks down | Not started |
| `playlist.arrowUp` | Up arrow: scroll up a track (FL) | Not started |
| `playlist.arrowDown` | Down arrow: scroll down a track (FL) | Not started |
| `playlist.nudgeLeft` | Nudge the selected clips left (fine step, no snap) | Not started |
| `playlist.nudgeRight` | Nudge the selected clips right (fine step, no snap) | Not started |
| `playlist.sliceInsertSpace` | Slice & insert space | Not started |
| `playlist.sliceAtMouse` | Slice the clip under the mouse (at the nearest grid line) | Not started |
| `playlist.trimSpace` | Trim selection (keep only the time selection) | Not started |
| `playlist.splitAtPlayhead` | Cut clips at the song position (the selected ones, else every clip there) | Not started |
| `playlist.clipGainSet` | Set clip gain... (the selected audio clips: type a value in dB) | Not started |
| `playlist.clipGainReset` | Reset clip gain (the selected audio clips back to 0 dB) | Not started |
| `playlist.loopSwitch` | Loop the time selection on/off (the range stays) | Not started |
| `playlist.loopHalve` | Halve the time selection | Not started |
| `playlist.loopDouble` | Double the time selection | Not started |
| `playlist.duplicateTime` | Duplicate time | Not started |
| `playlist.duplicateLinked` | Duplicate the selected clips as linked copies (track clips share their notes) | Not started |
| `playlist.cutTime` | Cut time | Not started |
| `playlist.copyTime` | Copy time | Not started |
| `playlist.pasteTime` | Paste time | Not started |
| `playlist.cropClips` | Crop the selected clips to the time selection | Not started |
| `playlist.automationFollowsClips` | Automation follows clips on/off | Not started |
| `playlist.deselect` | Deselect (clips and time) | Not started |
| `playlist.selectAll` | Select all (clips and time) | Not started |
| `playlist.copy` | Copy the selected clips | Not started |
| `playlist.cut` | Cut the selected clips | Not started |
| `playlist.paste` | Paste clips | Not started |
| `playlist.duplicate` | Duplicate the selected clips (to the right) | Not started |
| `playlist.selectBySource` | Select by selected source | Not started |
| `playlist.invertSelection` | Invert selection | Not started |
| `playlist.makeUniqueAsSample` | Make the selected audio clips unique as samples | Not started |
| `playlist.toStart` | Move the playback marker to start | Not started |
| `playlist.leftResizing` | Allow resizing clips from the left on/off | Not started |
| `playlist.wheelNudging` | Nudge clips with Shift+mouse wheel on/off | Not started |
| `playlist.manualFades` | Create new clips with manual fades on/off | Not started |
| `playlist.snapFadeHandles` | Snap fade handles on/off | Not started |
| `playlist.magicLasso` | Magic lasso (circle clips with the mouse to select them) on/off | Not started |

</details>

<details>
<summary>audioEditor (69)</summary>

| Command | What it does | Status |
|---|---|---|
| `audioEditor.open` | Open audio file... | Not started |
| `audioEditor.saveAs` | Save as WAV | Not started |
| `audioEditor.properties` | Edit properties... | Not started |
| `audioEditor.cut` | Cut | Not started |
| `audioEditor.copy` | Copy | Not started |
| `audioEditor.pasteInsert` | Paste insert | Not started |
| `audioEditor.pasteReplace` | Paste replace | Not started |
| `audioEditor.pasteMix` | Paste mix | Not started |
| `audioEditor.pasteMixEnvelope` | Paste mix (envelope) | Not started |
| `audioEditor.pasteMixSpectral` | Paste mix (spectral)... | Not started |
| `audioEditor.pasteStretch` | Paste stretch | Not started |
| `audioEditor.pasteDrum` | Paste replace (drum) | Not started |
| `audioEditor.delete` | Delete | Not started |
| `audioEditor.clear` | Clear (silence) | Not started |
| `audioEditor.trim` | Trim (keep the selection) | Not started |
| `audioEditor.deleteAfterLoop` | Delete the part after the loop | Not started |
| `audioEditor.insertSilence` | Insert silence... | Not started |
| `audioEditor.clickFree` | Click-free (smooth) editing | Not started |
| `audioEditor.selectAll` | Select all | Not started |
| `audioEditor.selectZoomed` | Select zoomed part | Not started |
| `audioEditor.deselect` | Deselect | Not started |
| `audioEditor.selectPreviousRegion` | Select previous region | Not started |
| `audioEditor.selectNextRegion` | Select next region | Not started |
| `audioEditor.cancelEnvelopes` | Cancel all envelopes | Not started |
| `audioEditor.addPoints` | Add points at selection | Not started |
| `audioEditor.mixdownEnvelopes` | Mixdown amp envelopes | Not started |
| `audioEditor.amp` | Amp... | Not started |
| `audioEditor.normalize` | Normalize | Not started |
| `audioEditor.fadeIn` | Fade in | Not started |
| `audioEditor.fadeOut` | Fade out | Not started |
| `audioEditor.reverse` | Reverse | Not started |
| `audioEditor.stretch` | Time stretch / pitch shift... | Not started |
| `audioEditor.drumStretch` | Drum(loop) stretch... | Not started |
| `audioEditor.claw` | Claw machine... | Not started |
| `audioEditor.acquireThreshold` | Acquire noise threshold | Not started |
| `audioEditor.reverb` | Convolution reverb... | Not started |
| `audioEditor.blur` | Blur... | Not started |
| `audioEditor.equalize` | Equalize... | Not started |
| `audioEditor.acquireNoiseProfile` | Acquire noise profile | Not started |
| `audioEditor.denoise` | Clean up (denoise)... | Not started |
| `audioEditor.matchSpectrum` | Match spectrum... | Not started |
| `audioEditor.tuneLoop` | Tune loop... | Not started |
| `audioEditor.addMarker` | Add marker | Not started |
| `audioEditor.addRegion` | Add region | Not started |
| `audioEditor.setLoop` | Set loop | Not started |
| `audioEditor.deleteMarkers` | Delete markers in the selection | Not started |
| `audioEditor.renameAll` | Rename all... | Not started |
| `audioEditor.autoSlice` | Medium auto-slicing | Not started |
| `audioEditor.spectrum` | Spectrogram | Not started |
| `audioEditor.zoomIn` | Zoom in | Not started |
| `audioEditor.zoomOut` | Zoom out | Not started |
| `audioEditor.zoomOutFull` | Zoom out full | Not started |
| `audioEditor.zoomSelection` | Zoom on the selection | Not started |
| `audioEditor.zoomLeft` | Zoom on left of selection | Not started |
| `audioEditor.zoomRight` | Zoom on right of selection | Not started |
| `audioEditor.snapGrid` | Snap to grid | Not started |
| `audioEditor.snapRegions` | Snap to regions | Not started |
| `audioEditor.snapSamples` | Snap to samples | Not started |
| `audioEditor.snapZeroCrossing` | Snap to zero-crossing | Not started |
| `audioEditor.snapPitchPeriod` | Snap to pitch period | Not started |
| `audioEditor.playStop` | Play / stop | Not started |
| `audioEditor.record` | Record | Not started |
| `audioEditor.loop` | Loop | Not started |
| `audioEditor.follow` | Follow | Not started |
| `audioEditor.slave` | Slave playback to host | Not started |
| `audioEditor.muteInput` | Mute input | Not started |
| `audioEditor.nextEnvelope` | Edit the next envelope (wave, volume, panning, stereo separation) | Not started |
| `audioEditor.cursorStart` | Cursor to the start | Not started |
| `audioEditor.cursorEnd` | Cursor to the end | Not started |

</details>

<details>
<summary>tracker (21)</summary>

| Command | What it does | Status |
|---|---|---|
| `tracker.edit` | Edit mode on / off (the typing keys write notes at the cursor) | Not started |
| `tracker.octaveUp` | Octave up | Not started |
| `tracker.octaveDown` | Octave down | Not started |
| `tracker.editStepUp` | Edit step up | Not started |
| `tracker.editStepDown` | Edit step down | Not started |
| `tracker.transposeUp` | Transpose up | Not started |
| `tracker.transposeDown` | Transpose down | Not started |
| `tracker.transposeOctaveUp` | Transpose up an octave | Not started |
| `tracker.transposeOctaveDown` | Transpose down an octave | Not started |
| `tracker.addColumn` | Add a note column | Not started |
| `tracker.removeColumn` | Remove a note column | Not started |
| `tracker.nextTrack` | Next track | Not started |
| `tracker.previousTrack` | Previous track | Not started |
| `tracker.selectAll` | Select all | Not started |
| `tracker.copy` | Copy | Not started |
| `tracker.cut` | Cut | Not started |
| `tracker.paste` | Paste | Not started |
| `tracker.interpolate` | Interpolate the volumes of the selection | Not started |
| `tracker.clear` | Clear | Not started |
| `tracker.insertRow` | Insert a row | Not started |
| `tracker.deleteRow` | Delete the row above | Not started |

</details>

<details>
<summary>browser (24)</summary>

| Command | What it does | Status |
|---|---|---|
| `browser.previous` | Previous file (preview) | Not started |
| `browser.next` | Next file (preview) | Not started |
| `browser.swapPrevious` | Previous file into the selected channel | Not started |
| `browser.swapNext` | Next file into the selected channel | Not started |
| `browser.load` | Load the file into the selected channel | Not started |
| `browser.previewLive` | Preview the selected file (Clip-launch layout) | Not started |
| `browser.closeFolder` | Close the folder (or go to the parent folder) | Not started |
| `browser.openFolder` | Open the folder | Not started |
| `browser.rename` | Rename the selected plugin (Plugin database) | Not started |
| `browser.findNext` | Next search match | Not started |
| `browser.findPrevious` | Previous search match | Not started |
| `browser.historyBack` | Previous location | Not started |
| `browser.historyForward` | Next location | Not started |
| `browser.collapseAll` | Collapse structure (close every folder) | Not started |
| `browser.reread` | Reread structure (list the open folders again) | Not started |
| `browser.paste` | Paste files copied in the file manager into the selected folder | Not started |
| `browser.collection1` | Collection 1 (Starred): add or remove the selected item | Not started |
| `browser.collection2` | Collection 2: add or remove the selected item | Not started |
| `browser.collection3` | Collection 3: add or remove the selected item | Not started |
| `browser.collection4` | Collection 4: add or remove the selected item | Not started |
| `browser.collection5` | Collection 5: add or remove the selected item | Not started |
| `browser.collection6` | Collection 6: add or remove the selected item | Not started |
| `browser.collection7` | Collection 7: add or remove the selected item | Not started |
| `browser.clearCollections` | Remove the selected item from every collection | Not started |

</details>

<details>
<summary>mixer (19)</summary>

| Command | What it does | Status |
|---|---|---|
| `mixer.moveLeft` | Move the selected inserts left | Not started |
| `mixer.moveRight` | Move the selected inserts right | Not started |
| `mixer.selectPrevious` | Select the previous mixer track | Not started |
| `mixer.selectNext` | Select the next mixer track | Not started |
| `mixer.linkChannels` | Route selected channels to this track | Not started |
| `mixer.linkChannelsFrom` | Route selected channels starting from this track | Not started |
| `mixer.selectLinkedChannels` | Select the channels linked to the selected insert | Not started |
| `mixer.waveforms` | Waveforms instead of the peak meters | Not started |
| `mixer.rename` | Rename, color and icon of the selected mixer track | Not started |
| `mixer.changeIcon` | Change the selected mixer track's icon | Not started |
| `mixer.audioEditor` | Open the audio editor | Not started |
| `mixer.audioEditorRecord` | Open the audio editor and record | Not started |
| `mixer.saveTrackState` | Save the selected mixer track's state as... | Not started |
| `mixer.soloSelected` | Solo the selected mixer track(s) | Not started |
| `mixer.altSoloSelected` | Alt solo the selected mixer track(s) (with the tracks that feed them) | Not started |
| `mixer.renderArmed` | Disk recording: render the armed tracks to wave file(s) | Not started |
| `mixer.renderSelected` | Disk recording: render the selected tracks to wave file(s) | Not started |
| `mixer.deleteTracks` | Delete the selected mixer tracks | Not started |
| `mixer.deleteEffect` | Delete the selected effect slot's plugin | Not started |

</details>
