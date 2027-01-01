# Webhook

## Status

No configurable webhook sender was identified in the supplied source snapshot. This category is a proposed server-side integration, not a working endpoint yet.

## Suggested Discord event notifications

- Auto Farm started, stopped, or stopped because of a loss/error.
- A run completed, with mode/stage, duration, and reward summary.
- Auto Summon stopped on a configured rarity.
- Webhook delivery failures (rate-limited and summarized, not spammed).

## Security requirements

- Send requests only from a server Script/ModuleScript using `HttpService`; never from a LocalScript.
- Keep the Discord webhook URL in server-only configuration and out of Git history.
- Allowlist the event types and fields; do not send access tokens, private profile data, or unnecessary user identifiers.
- Rate-limit and batch repeated events; retry transient failures with a bounded backoff.
- Provide a test button that sends a sanitized test payload and a setting to disable notifications.
