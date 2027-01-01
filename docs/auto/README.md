# Auto Farm and Event

This source export now includes an in-game Auto page, following the dark card and category-navigation direction of `DKHUBz/DKHUB-UI` while using the game's existing UI components and server-validated settings.

## Auto Farm

- Select a Story stage, then choose `OFF`, `NEXT`, or `REPEAT`. `REPEAT` replays the selected Story stage after a successful run; `NEXT` advances when the game provides a next stage.
- Toggle the existing Auto Battle setting for supported Dungeon/Arena routes and battle automation.
- Open the existing mode selector to choose what to farm. The Auto page does not select or start a paid/random purchase.
- Use `STOP STORY / BATTLE AUTO` to turn off Auto Battle and Story Auto.

## Auto Event

- Open the existing World Boss event panel.
- Toggle the existing Auto setting for the game's supported World Boss replay flow. Event availability is controlled by the game; the player must open/start or join the event manually. The UI does not auto-join on a timer.

## Scope and safety

- Only existing client methods and setting keys are used; eligibility and rewards remain server-controlled.
- Auto Summon, AFK automation, salvage, Webhooks, and other unrelated automation are intentionally outside this reduced scope.
- No executor APIs, clipboard calls, webhook URL, or webhook secret are added to the game client.
- This repository is a source export rather than a complete Roblox place, so runtime behavior still needs verification in the game's Roblox environment.
