# Working on the LYNX SHARE iPad port

A native port of [Ka1-S/LYNX-SHARE](https://github.com/Ka1-S/LYNX-SHARE) to the 11-inch iPad Pro with M1 (3rd generation,
2021): arm64, landscape, 8 GB. A port of the existing program, not a new one. No iPhone, no Android.

## Order of work

1. Read [PROGRESS.json](PROGRESS.json), then the current phase in [ROADMAP.md](ROADMAP.md).
2. Do that phase only. Update `PROGRESS.json` and the documents it changes, commit, and stop.
3. Go straight on to the next phase (the user's decision of 31 December 2026; until then each phase waited for `NEXT PHASE`). Stop only where the user is needed: a **Device** check, an installation, a decision. Phases may be worked on side by side when they share no files; one is done only when its "Done when" is met.

## Rules

- Keep the original interface, colours, icons, layouts, engine, instruments and effects. Extend, do not rewrite.
- Never drop a feature silently. It gets a row in [FEATURE_COMPATIBILITY.md](FEATURE_COMPATIBILITY.md) and a message in the app.
- No placeholder features: a control that does nothing is not done.
- Never claim a build without its log, a device result without a device, or a speed without a measurement.
- Keep every copyright notice and licence. New third-party code needs a row in
  [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) first.
- No plugin copy protection, code signing or iPadOS restriction is worked around.
- Change upstream files as little as possible; see the rules in [ARCHITECTURE.md](ARCHITECTURE.md).

## Where things are

| Path | What |
|---|---|
| `src/`, `third_party/`, `cmake/` | Upstream |
| `ipad/` | The port's build scripts, settings and tools |
| `.github/workflows/ipad-ipa.yml` | The IPA pipeline; how to use it: [BUILD_IPA.md](BUILD_IPA.md) |
| `docs/` | Upstream's documents |

Git: `upstream` is the original repository, `ipad-port` the working branch. The local checkout is sparse (no website or
store pictures); the files are still in Git.

## Commands

```
python ipad/tools/feature_checklist.py          # after a change to the features or their status
python ipad/tools/feature_checklist.py --check  # is the checklist up to date?
```

The app cannot be compiled on Windows. Push, then read the workflow's log.
