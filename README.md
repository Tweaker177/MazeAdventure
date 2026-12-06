# Maze Adventure — standalone extraction

Extracted complete from EZCompleteAI (Tweaker177/EZCompleteAI, main @ 2026-12-06)
so the game can live as its own app. Every source file below is byte-identical
to the copy in EZCompleteAI at extraction time.

## The game

A top-down maze game: mazes are generated on-device (depth-first recursive
backtracker, seeded LCG — see BRGameModel), and a photo can be turned into a
workshop maze backdrop. In EZCompleteAI it was reachable from the slot game
picker and from the photo gallery's "Use in Video Game" action.

## Files

| File | Role |
| --- | --- |
| BrainRotViewController.h/.m | The game controller (maze play, workshop image entry) |
| BRGameModel.h/.m | Maze model + generator (BRTileType lives in the header) |
| BRGameView.h/.m | Maze rendering |
| Resources/BrainRotButton.png.b64 | Menu button art (base64 — decode before use) |
| Resources/sounds/brainrot-theme1.mp3.b64 | Theme music 1 (base64 — decode before use) |
| Resources/sounds/brainrot-theme2.mp3.b64 | Theme music 2 (base64 — decode before use) |

The .b64 files decode with: `base64 -d < file.mp3.b64 > file.mp3`

Note: BrainRotViewController references a third theme, `brainrot-theme3`,
but no theme3 file exists in EZCompleteAI — the reference is carried over
as-is.

## EZCompleteAI integration points (stub or replace for a standalone build)

BrainRotViewController.m imports several things that belong to the host app
and are NOT part of this extraction:

- `BRGameLibrary.h` — shared game records (also used by the community slot
  game maker, which stays in EZCompleteAI and is deliberately not extracted).
- `BRGamePickerViewController.h` and `BRCustomGameCreatorViewController.h` —
  the community game picker and the Custom Workshop creator.
- `EZAuthManager.h` and `EZEntitlementManager.h` — host account sign-in and
  purchase/entitlement gating.
- Maze-type records and workshop assets were fetched from the host backend
  (the br-community edge function and the AI asset pipeline) at runtime.

BRGameModel and BRGameView had exactly one consumer in the host app —
BrainRotViewController (verified by an import scan of the full tree,
2026-12-06).
