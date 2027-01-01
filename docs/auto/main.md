# Main

## Goal

A single Auto landing page that shows what's running and lets the player start or stop supported Auto tasks without hunting through multiple menus.

## Existing source

- `AUTO BATTLE` setting controls automatic combat behavior.
- `GameClient.QueueAdvance` manages post-battle continuation for supported modes.
- Story mode settings can select `OFF`, `NEXT`, or `REPEAT`.

## Proposed Main panel

- Master `Auto Enabled` switch.
- Current task/status (for example, `Story 3-2 / run 4 of 10`).
- Start selected task, Stop current task, and Stop All.
- Quick controls for Auto Battle and Story Auto mode.
- Last-run result and rewards summary.

Master Stop must cancel only client scheduling and request a server-side stop where an active server task exists; it must never be used to bypass or fabricate game rewards.
