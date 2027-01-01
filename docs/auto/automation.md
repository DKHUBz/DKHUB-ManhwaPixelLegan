# Automation

## Existing source

`GameData.AutoRoute` and the client queue already decide whether some completed battles should advance or retry. AFK resume/rejoin and Secret Trial behavior are separate existing flows.

## Proposed rule model

Represent each rule as a validated trigger/action pair, not arbitrary user-provided code.

Example triggers:

- Story battle won or lost.
- A reward result is received.
- A selected run count is reached.
- Inventory reaches a configured threshold.
- A mode/banner becomes unavailable.

Example actions:

- Repeat the selected stage.
- Advance to the next unlocked stage.
- Stop the current automation.
- Show an in-game notice or send a server-side webhook event.

Every rule should have an enabled flag, priority, cooldown, maximum executions, and a reason shown when it stops. Prevent recursive rule chains and duplicate starts by using an idempotent run ID.
