# Settings

## Existing source settings

- Auto Battle toggle and battle speed.
- Story Auto mode: `OFF / NEXT / REPEAT`.
- AFK Resume and AFK Auto Rejoin.
- Auto Summon result/rarity controls, including stop-on-rarity behavior.
- Existing gear filtering/salvage settings.

## Proposed unified settings

- Per-category enable/disable and a global master switch.
- Maximum runs, retry limit, and inter-run delay.
- Stop on defeat, inventory limit, unavailable mode, or changed summon banner/odds.
- Reward notification and webhook event preferences.
- Save player preferences server-side using the existing settings validation path.

Defaults should be conservative: Auto off until started, bounded run counts, stop on defeat, and no webhook configured. Validate every persisted setting on the server; never accept a secret or reward-affecting setting from client-only state.
