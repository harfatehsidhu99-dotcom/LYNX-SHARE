# Notices for the iPad port

This is a **modified version** of [LYNX SHARE](https://github.com/Ka1-S/LYNX-SHARE), Copyright (C) 2026 Ka1-S, changed since
31 December 2026 to run on iPadOS. It is not an official LYNX SHARE release.

LYNX SHARE and this port are under the **GNU Affero General Public License, version 3** ([LICENSE](LICENSE)). Whoever gives
someone the IPA must also offer the complete source code of that build under the same licence. The `.txt` file made with
each IPA names its commit.

## Components

[THIRD_PARTY.md](THIRD_PARTY.md) is upstream's full list with all notices, and stays as it is. It also covers the iPad build,
with these differences:

| Component | In the iPad build |
|---|---|
| ASIO SDK, PipeWire headers, Open Sans Regular and Bold | Not used (Windows and Linux only) |
| VST 3 SDK, ARA SDK | Not used: JUCE leaves both hosts out on iOS |
| ONNX Runtime | Not in the build before Phase 43 |
| LAME (LGPL-2.0-or-later) | Linked into the app; the complete source with its build scripts lets anyone relink it |

## Added by the port

Nothing yet. Each component gets a row here, with its licence text, before its code comes in. The candidates and their
licences are in [PLUGIN_COMPATIBILITY.md](PLUGIN_COMPATIBILITY.md).
