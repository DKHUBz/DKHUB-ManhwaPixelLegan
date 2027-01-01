# Auto system categories

This directory defines the intended categories for the game's Auto system. It is an organization/specification layer for the source snapshot; **these category tabs have not yet been integrated into the live in-game UI**.

| Category | Scope | Current source status |
|---|---|---|
| Main | Global Auto status, master switch, start/stop all | Existing battle/mode controls are distributed across client modules; a unified hub is a proposed addition. |
| Farm | Repeated gameplay loops and reward collection | Story `OFF / NEXT / REPEAT` and several mode auto-routes already exist. |
| Automation | Event-triggered rules and safeguards | Existing mode routing exists; a configurable rule engine is a proposed addition. |
| Webhook | Server-side event notifications | No configurable webhook implementation was identified in the source snapshot. |
| Settings | Per-category controls, limits, stop conditions | Existing settings cover Auto Battle, Story Auto, AFK and summon behavior; unified limits are proposed. |

## Design principles

- Keep reward, eligibility, and progression decisions on the server; the client may request an action but must not grant rewards.
- Provide a visible master Stop control and per-category Stop control.
- Default to bounded behavior: maximum run count, delay between runs, and stop-on-defeat for farming.
- Keep webhook URLs/secrets server-only. Never store them in a LocalScript, replicated module, or committed source file.
- Treat paid/random purchases separately from earned-currency Auto flows and require explicit user action for purchases.

See [Main](main.md), [Farm](farm.md), [Automation](automation.md), [Webhook](webhook.md), and [Settings](settings.md).
