# Farm

## Existing source

- Story supports `OFF / NEXT / REPEAT`; `NEXT` follows an unlocked next stage after a win, while `REPEAT` routes back to the selected stage.
- Existing auto-route text also mentions repeat behavior for Dungeon and Arena.
- Gear filter/salvage logic can process eligible drops according to current player settings.

Relevant modules include `GameData`, `PlayMenus`, `GameClient`, `StoryRules`, `Progression`, and `AutoGear`.

## Recommended Farm controls

- Select mode, Story difficulty, and stage.
- Choose `Repeat Selected` or `Continue Next Stage`.
- Set a maximum number of runs and a delay between runs.
- Stop on defeat by default; optionally allow a capped retry count.
- Stop on inventory/resource constraints and summarize rewards per run.
- Provide a persistent Stop control and clear progress counter.

## Safety and balance

Do not run an unlimited retry loop after a defeat. Validate stage unlocks, costs, and rewards using the existing server-side battle/progression path. Do not award or simulate drops from the client.
