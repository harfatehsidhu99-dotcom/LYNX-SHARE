#!/usr/bin/env python3
"""Writes FEATURE_COMPATIBILITY.md from LYNX's own source tables.

    python ipad/tools/feature_checklist.py          write the file
    python ipad/tools/feature_checklist.py --check  exit 1 when the file is out of date (a feature was added or removed)

Instruments and effects come from the enums in src/core/Song.h, commands from the key map in src/core/KeyMap.cpp.
The feature areas below are written by hand; each names the source file it was read from, and a missing file is an error.
ipad/tools/feature_status.json changes a row's status: {"area:Mixer": "Verified on device", "effect:eq": "Compiles"}.
"""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / "FEATURE_COMPATIBILITY.md"
START = "Not started"

# name, source file, expectation, what the iPad needs, phase
AREAS = [
    ("Workspace", [
        ("Channel Rack and step sequencer", "src/ui/ChannelRackComponent.cpp", "Adapt", "Touch targets, drag painting of steps", 16),
        ("Piano Roll", "src/ui/PianoRollComponent.cpp", "Adapt", "Upstream already has long press here; the full gesture set is added", 17),
        ("Playlist, arrangements, markers, Sections and Chord lanes", "src/ui/PlaylistComponent.cpp", "Adapt", "Upstream already has long press here; clip handles need touch size", 19),
        ("Mixer, sends, sidechain, 500 inserts", "src/ui/MixerComponent.cpp", "Adapt", "Multi-touch faders, value entry", 20),
        ("Browser", "src/ui/BrowserComponent.cpp", "Adapt", "Sandboxed folders and Files app folders in place of the disk", 28),
        ("Tracker", "src/ui/TrackerComponent.cpp", "Adapt", "On-screen note entry when no keyboard is attached", 18),
        ("Clip-launch layout (clip grid)", "src/ui/ClipGridComponent.cpp", "Adapt", "Touch launch and drag", 19),
        ("Session mixer", "src/ui/SessionMixer.cpp", "Adapt", "As the Mixer", 20),
        ("Simple layout", "src/ui/SimpleWorkflow.cpp", "Adapt", "Upstream already has two-finger pan and pinch here", 12),
        ("Docking, detached panels, saved layouts", "src/ui/Workspace.cpp", "Adapt", "Floating windows stay; they get a drawn title bar, as iOS has no native one", 11),
        ("Undo history", "src/ui/HistoryPanel.cpp", "Direct", "", 18),
        ("Patterns and pattern blocks", "src/ui/PatternBlocksView.cpp", "Adapt", "Touch targets", 19),
        ("Settings", "src/ui/SettingsDialog.cpp", "Adapt", "Audio and MIDI pages follow AVAudioSession and Core MIDI", 21),
        ("Themes", "src/ui/ThemeSettings.cpp", "Direct", "", 12),
        ("15 interface languages", "src/ui/I18n.cpp", "Direct", "", 41),
        ("Search actions", "src/ui/ActionSearch.cpp", "Direct", "", 42),
        ("Shortcut manager", "src/ui/ShortcutManager.cpp", "Adapt", "For hardware keyboards; iPadOS reserves some keys", 42),
        ("Guides, tour and help", "src/ui/ToolsGuide.cpp", "Adapt", "Texts that name mouse gestures", 42),
    ]),
    ("Editing", [
        ("Note tools (quantise, strum, arpeggiate, chop...)", "src/core/NoteTools.cpp", "Direct", "", 18),
        ("Event and velocity lanes", "src/ui/EventEditor.cpp", "Adapt", "Finger and Pencil drawing", 18),
        ("Chord helper", "src/ui/ChordHelper.cpp", "Direct", "", 18),
        ("Piano Roll scripts (Python)", "src/ui/PianoRollScripts.cpp", "Direct", "pocketpy is an interpreter: no code generation", 41),
        ("Automation clips and write modes", "src/ui/AutomationUi.cpp", "Adapt", "Touch points and curve handles", 19),
        ("Modulators", "src/ui/ModRing.cpp", "Adapt", "Touch targets", 41),
        ("Audio editor (Edison)", "src/ui/AudioEditor.cpp", "Adapt", "Touch selection and handles", 41),
        ("Newtone pitch editor", "src/ui/NewtoneEditor.cpp", "Adapt", "Touch targets", 41),
        ("Polyphonic note editor", "src/ui/PolyEditor.cpp", "Adapt", "Uses ONNX Runtime (see Convert to MIDI)", 43),
        ("Clip properties, warp markers, fades", "src/ui/ClipProperties.cpp", "Adapt", "Touch handles", 19),
        ("Take lanes and comping", "src/core/Comping.cpp", "Direct", "", 23),
        ("Groove pool", "src/ui/GroovePoolComponent.cpp", "Direct", "", 41),
        ("Convert to MIDI", "src/ui/AudioToMidi.cpp", "Adapt", "ONNX Runtime must be embedded for iOS, not opened by path", 43),
        ("Extract stems", "src/ui/StemExtract.cpp", "Limited", "As above; the model is large for 8 GB of shared memory", 43),
        ("Sample and tempo analysis", "src/ui/AnalyseSample.cpp", "Direct", "", 41),
        ("Vocal alignment, ADR", "src/ui/AdrWindow.cpp", "Adapt", "Touch targets", 41),
    ]),
    ("Audio and MIDI", [
        ("Audio engine", "src/engine/AudioEngine.cpp", "Adapt", "macOS thread and device code gets iPadOS versions; the engine itself stays", 22),
        ("Mixing graph and render-ahead", "src/core/RackRenderer.cpp", "Direct", "", 22),
        ("Delay compensation", "src/core/Pdc.cpp", "Direct", "", 34),
        ("Audio recording, punch, loop takes", "src/core/Recorder.cpp", "Adapt", "Input route and microphone permission", 23),
        ("Metronome and count-in", "src/engine/Metronome.cpp", "Direct", "", 27),
        ("MIDI keyboards, MPE", "src/engine/RawMidiInput.cpp", "Adapt", "Core MIDI on iPadOS, Bluetooth pairing", 24),
        ("MIDI Out channels", "src/core/MidiOut.cpp", "Adapt", "Core MIDI on iPadOS", 24),
        ("MIDI clock and sync", "src/engine/MidiSyncIo.cpp", "Adapt", "Core MIDI on iPadOS", 24),
        ("Controller profiles", "src/engine/ControllerIo.cpp", "Adapt", "Core MIDI on iPadOS", 24),
        ("Gamepad input", "src/ui/GamepadInput.cpp", "Adapt", "GameController framework", 42),
        ("Ableton Link", "src/engine/AbletonLink.cpp", "Limited", "Multicast needs an entitlement that Apple grants on request", 45),
        ("Touch keyboard and chord pads", "src/ui/TouchKeyboard.cpp", "Adapt", "The base of the playable piano keyboard", 25),
        ("Arpeggiator", "src/core/Arpeggiator.cpp", "Direct", "", 26),
        ("Hardware insert", "src/core/Effects.cpp", "Adapt", "Needs a multichannel USB interface", 23),
        ("Performance monitor", "src/ui/PluginMonitorWindow.cpp", "Adapt", "", 46),
    ]),
    ("Projects and files", [
        (".lynx projects", "src/engine/ProjectFile.cpp", "Direct", "Same file format as the desktop", 44),
        ("Autosave and versions", "src/core/ProjectSafety.cpp", "Adapt", "Saves when iPadOS suspends the app", 30),
        ("Crash recovery", "src/platform/CrashGuard.cpp", "Adapt", "Signal and Mach handling inside the sandbox", 30),
        ("Recent projects and start page", "src/ui/StartPage.cpp", "Adapt", "Security-scoped bookmarks", 28),
        ("FL Studio .flp import", "src/core/FlpImport.cpp", "Direct", "FL's own factory sounds only when the user copies them in", 29),
        ("FL Studio .flp export", "src/core/FlpExport.cpp", "Direct", "", 29),
        ("Ableton Live .als import", "src/core/AlsImport.cpp", "Direct", "", 29),
        ("Ableton Live .als export", "src/core/AlsExport.cpp", "Direct", "", 29),
        ("FL Studio Mobile .flm import and export", "src/core/FlmImport.cpp", "Direct", "", 29),
        ("DAWproject import and export", "src/core/DawProject.cpp", "Direct", "", 29),
        ("GarageBand .band import", "src/core/BandImport.cpp", "Direct", "A .band is a folder package in the Files app", 29),
        ("BandLab .blx import", "src/core/BlxImport.cpp", "Direct", "", 29),
        ("LMMS import", "src/core/LmmsImport.cpp", "Direct", "", 29),
        ("Tracker module import", "src/core/ModuleImport.cpp", "Direct", "", 29),
        ("MIDI import and export", "src/engine/MidiFileIo.cpp", "Direct", "", 29),
        ("DirectWave, GigaStudio, Kontakt, SFZ, SF2, EXS24", "src/core/SamplerImport.cpp", "Direct", "", 29),
        ("Audio export: WAV, MP3, OGG, FLAC, AIFF, M4A", "src/engine/Exporter.cpp", "Adapt", "Destination through the Files app; M4A uses AudioToolbox, which iPadOS has", 29),
        ("Stem export", "src/ui/ExportDialog.cpp", "Adapt", "Folder destination through the Files app", 29),
        ("Collect all and save, .lynxpack", "src/engine/ProjectPackage.cpp", "Direct", "", 29),
        ("Missing files window", "src/ui/MissingFilesDialog.cpp", "Adapt", "Asks for a folder through the Files app", 28),
        ("Second project in a new window", "src/ui/LynxWindows.cpp", "Blocked", "It starts a second LYNX process: the project opens in place of the present one, which is asked about first; copying through the clipboard file stays", 3),
    ]),
    ("Video and visuals", [
        ("Video tracks", "src/ui/VideoTracks.cpp", "Adapt", "AVFoundation, as on macOS", 43),
        ("Video export", "src/ui/VideoMedia.cpp", "Adapt", "Upstream runs ffmpeg; AVAssetWriter takes its place", 43),
        ("Visualisers", "src/ui/VisualGl.cpp", "Adapt", "OpenGL ES (deprecated) or Metal", 43),
    ]),
    ("Plugins", [
        ("Plugin host and manager", "src/engine/PluginHost.cpp", "Adapt", "AUv3 discovery; the scan runs without a child process", 32),
        ("VST3 hosting", "src/engine/PluginHost.cpp", "Blocked", "iPadOS runs no plugin binary from outside the app", 40),
        ("CLAP hosting", "src/engine/ClapFormat.cpp", "Limited", "Only CLAPs compiled into the app", 35),
        ("VST2 hosting", "src/engine/Vst2Format.cpp", "Blocked", "As VST3; upstream has none on macOS either", 40),
        ("ARA 2 (Melodyne)", "src/engine/AraHost.cpp", "Blocked", "JUCE has no ARA on iOS and no ARA plugin exists there", 40),
        ("Plugin sandbox", "src/engine/PluginSandbox.cpp", "Limited", "No child processes; AUv3 plugins already run outside the app", 34),
        ("JSFX scripts", "src/engine/JsfxFormat.cpp", "Limited", "EEL2's interpreter instead of its code generator: slower", 7),
        ("Plugin presets", "src/core/PluginPresets.cpp", "Direct", "", 33),
        ("Stand-ins for missing plugins", "src/core/PluginSubstitutes.cpp", "Direct", "The main help for desktop projects on the iPad", 40),
        ("Patcher and racks", "src/ui/PatcherEditor.cpp", "Adapt", "Touch cables", 41),
    ]),
    ("Online and system", [
        ("Online sessions and chat", "src/engine/LiveSessions.cpp", "Adapt", "Upstream loads libcurl at run time; URLSession takes its place", 45),
        ("Plugins shared by a session's host", "src/engine/LiveRemotePlugins.cpp", "Adapt", "Lets a PC render its VST plugins for the iPad", 45),
        ("Remote control (web, OSC)", "src/engine/RemoteWeb.cpp", "Adapt", "Local network permission; runs while the app is open", 45),
        ("Recent downloads", "src/ui/RecentDownloads.cpp", "Limited", "No access to other apps' downloads; a folder the user picks", 28),
        ("Get from a link (direct audio links)", "src/ui/AnalyseSample.cpp", "Adapt", "", 45),
        ("Get from a link (third-party downloader)", "src/ui/Downloader.cpp", "Blocked", "It installs and starts another program: off with upstream's own switch (as in the Microsoft Store); direct links stay", 3),
        ("In-app updater", "src/ui/Updater.cpp", "Blocked", "An app cannot replace itself: hidden, as in upstream's Store build; a new IPA is installed by hand", 3),
        ("Crash reports (opt-in)", "src/ui/CrashReporter.cpp", "Adapt", "Upstream sends with the curl program; URLSession takes its place", 30),
    ]),
]

MEANING = [
    ("Direct", "Portable code; expected to work as it is once it compiles"),
    ("Adapt", "Kept, with an iPad version of its platform or input part"),
    ("Limited", "Kept with a limit that iPadOS sets, named in the row"),
    ("Blocked", "iPadOS does not allow it; the row says what stands in for it"),
]

SPECIAL = {
    "instrument:plugin": ("Limited", "AUv3 plugins and CLAPs compiled into the app"),
    "instrument:videoplayer": ("Adapt", "AVFoundation, as on macOS"),
    "instrument:midiOut": ("Adapt", "Core MIDI on iPadOS"),
    "effect:plugin": ("Limited", "AUv3 plugins and CLAPs compiled into the app"),
    "effect:visualizer": ("Adapt", "Its OpenGL drawing"),
    "effect:hardwareInsert": ("Adapt", "Needs a multichannel USB interface"),
}


def read(path):
    return (ROOT / path).read_text(encoding="utf-8")


def enum_entries(name):
    body = re.search(r"enum class " + name + r"\b[^{]*\{(.*?)\n\};", read("src/core/Song.h"), re.S).group(1)
    entries = []
    for line in body.splitlines():
        code, _, comment = line.partition("//")
        for ident in re.findall(r"([A-Za-z_]\w*)\s*(?:=[^,]*)?(?:,|$)", code.strip()):
            entries.append([ident, comment.strip()])
    return entries


def commands():
    # { "id", TR_NOOP ("label"), Context::name, ... : the label may be several adjacent string literals
    row = re.compile(r'\{\s*"([a-zA-Z0-9]+\.[a-zA-Z0-9_.]+)",\s*TR_NOOP\s*\(((?:\s*"(?:[^"\\]|\\.)*")+)\s*\),\s*Context::(\w+)')
    found = []
    for ident, label, context in row.findall(read("src/core/KeyMap.cpp")):
        text = "".join(re.findall(r'"((?:[^"\\]|\\.)*)"', label)).replace('\\"', '"')
        found.append((ident, text, context))
    return found


def cell(text):
    return text.replace("|", "\\|").strip()


def short(text, limit=110):
    text = cell(text)
    return text if len(text) <= limit else text[: limit - 1].rsplit(" ", 1)[0] + "…"


def render():
    status_file = ROOT / "ipad/tools/feature_status.json"
    status = json.loads(status_file.read_text(encoding="utf-8")) if status_file.exists() else {}
    known = set()

    def state(key):
        known.add(key)
        return status.get(key, START)

    instruments, effects, cmds = enum_entries("InstrumentKind"), enum_entries("EffectKind"), commands()
    ids = [c[0] for c in cmds]
    for what, names in (("instrument", [e[0] for e in instruments]), ("effect", [e[0] for e in effects]), ("command", ids)):
        doubles = {n for n in names if names.count(n) > 1}
        if doubles or not names:
            sys.exit(f"error: {what} table not understood: {sorted(doubles) or 'empty'}")
    missing = sorted({f for _, rows in AREAS for _, f, _, _, _ in rows if not (ROOT / f).is_file()})
    if missing:
        sys.exit("error: source files not found: " + ", ".join(missing))

    counts = {name: 0 for name, _ in MEANING}
    out = ["# Feature compatibility", "",
           "Made by `ipad/tools/feature_checklist.py` from LYNX SHARE's source. Do not edit it by hand: change the script or",
           "`ipad/tools/feature_status.json`, then run the script again.", "",
           "**Expectation** is what reading the code says. **Status** is what has been shown to work, and only changes with",
           "a build log or a device test behind it.", "",
           "| Expectation | Meaning |", "|---|---|"]
    out += [f"| {name} | {text} |" for name, text in MEANING]
    out += ["", "## Feature areas"]
    for title, rows in AREAS:
        out += ["", f"### {title}", "", "| Feature | Source | Expectation | What the iPad needs | Phase | Status |", "|---|---|---|---|---:|---|"]
        for name, source, expect, need, phase in rows:
            counts[expect] += 1
            out.append(f"| {cell(name)} | `{source}` | {expect} | {cell(need)} | {phase} | {state('area:' + name)} |")
    out += ["", "**Feature areas by expectation:** " + ", ".join(f"{n} {counts[n]}" for n, _ in MEANING) + "."]

    for what, title, entries, phase in (("instrument", "Instruments and channel types", instruments, 41), ("effect", "Effects", effects, 41)):
        out += ["", f"## {title} ({len(entries)})", "",
                f"From `{'InstrumentKind' if what == 'instrument' else 'EffectKind'}` in `src/core/Song.h`. Checked in Phase {phase} "
                "by rendering the same project on the desktop and the iPad.", "",
                "| Name in the source | Source comment | Expectation | Status |", "|---|---|---|---|"]
        for ident, comment in entries:
            expect, note = SPECIAL.get(f"{what}:{ident}", ("Direct", ""))
            out.append(f"| `{ident}` | {short(comment)} | {expect}{': ' + note if note else ''} | {state(f'{what}:{ident}')} |")

    out += ["", f"## Commands ({len(cmds)})", "",
            "From `src/core/KeyMap.cpp`. Every one must be reachable by touch, not only from a keyboard (Phase 42)."]
    contexts = []
    for _, _, context in cmds:
        if context not in contexts:
            contexts.append(context)
    for context in contexts:
        rows = [c for c in cmds if c[2] == context]
        out += ["", "<details>", f"<summary>{context} ({len(rows)})</summary>", "", "| Command | What it does | Status |", "|---|---|---|"]
        out += [f"| `{ident}` | {cell(text)} | {state('command:' + ident)} |" for ident, text, _ in rows]
        out += ["", "</details>"]

    unknown = sorted(set(status) - known)
    if unknown:
        sys.exit("error: feature_status.json names features that do not exist: " + ", ".join(unknown))
    summary = f"{sum(counts.values())} feature areas, {len(instruments)} instruments, {len(effects)} effects, {len(cmds)} commands"
    return "\n".join(out) + "\n", summary


def main():
    text, summary = render()
    if "--check" in sys.argv[1:]:
        same = OUT.exists() and OUT.read_text(encoding="utf-8") == text
        print(("up to date: " if same else "OUT OF DATE, run ipad/tools/feature_checklist.py: ") + summary)
        return 0 if same else 1
    OUT.write_text(text, encoding="utf-8", newline="\n")
    print("wrote FEATURE_COMPATIBILITY.md: " + summary)
    return 0


if __name__ == "__main__":
    sys.exit(main())
