# DKHUB ManhwaPixelLegan

Private repository for the Roblox/Luau source snapshot supplied from the game's Google Drive folder.

## Contents

- `src/` — Lua modules organized using the Roblox paths recorded in each source file header.
- `docs/auto/` — proposed Auto category layout and an inventory of Auto functionality already present in the snapshot.
- `docs/source-manifest.json` — source-to-repository mapping and duplicate handling.

This is a source export, **not** a complete `.rbxl`/`.rbxlx` place file or a ready-to-build Rojo project. The Lua source has been copied without functional edits. Before importing or publishing, compare it with the live Roblox place and verify each script's class and parent in Studio.

## Auto categories

The Auto features are documented separately under `docs/auto/`:

1. Main
2. Farm
3. Automation
4. Webhook
5. Settings

The current source already contains several Auto flows. The category documents distinguish those existing flows from proposed additions; they do not claim that a new in-game tab UI or webhook endpoint has been wired in.

## Source handling

The source export contained 445 Lua files, including 15 byte-identical duplicate module copies. Identical copies were consolidated to one module at the same Roblox path. No different-content path collisions were found. `Explorer.txt` was intentionally excluded because it contains runtime player, account, and session/profile data.
