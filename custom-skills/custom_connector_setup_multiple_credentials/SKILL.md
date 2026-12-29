# Set Up Credentials One Card at a Time

## Sequence the cards

- Apply this correction to Custom Connectors and MCPs when one task needs two or more credentials, such as an API key plus a bot token, when one credential must work across several hosts or steps, or when a credential is rejected and the user must paste again.

- List the credentials first by service, where the user copies each one from, and a recognizable format or prefix, without any values. Secure cards for different services can look alike, so the user needs that map before the first card.

- Map every use of each credential before the first card and put every host it needs in that first card. Provider verification, webhook setup and installing the same secret on a deployment server are separate uses, and discovering a missing host later forces the user to paste the same value again.

- Send one secure card at a time and verify that credential with a harmless read before you send the next card. Park a credential explicitly when it cannot be verified yet, instead of opening a second card beside it.

- Verify identity, not just acceptance. Use a harmless read that returns the account, app or bot name, compare it with the exact name the user just created or named, and report that name back. A completed card or a new connection does not prove the right token was pasted, and a valid token for a similar bot or account passes acceptance while failing the task.

- Restate in the message carrying each card exactly which credential belongs in it, where to copy it from, what its format looks like, and which similar credential does not belong in it.

- Resend the same labelled card in your reply when the user asks where to paste or cannot find the card. Do not point back to an earlier card among several similar ones.

- Keep one provider slug per credential. Do not create a near-identical slug to fix a placement mistake, and when a new connection is unavoidable, tell the user which one is active and which to ignore.

## Recover from a rejection without a paste loop

- Diagnose before you ask for another paste. Check the registered hosts, scheme and placement, whether the verified identity matches the expected account or bot, whether a similar credential was likely pasted instead, and whether the provider rejected the credential itself.

- When a second card for the same value is truly unavoidable, say in the message carrying it what changed, why the first card cannot cover the new use, and that the same value goes in again. Do not announce connected, deploying or live until identity and final placement are both verified, and when the user asks whether it is done, name the one step that remains instead of sending another card without that explanation.

- Warn the user before any regeneration that regenerating usually invalidates the previous key. Never regenerate a credential that already works to fix a different one, and when regeneration is truly needed, have the new value pasted once, immediately, into its own labelled card.

- Ask only for non-secret evidence when you need to see the provider side, such as the plan status, the creation time, or a masked suffix. Do not ask for a screenshot that shows a full key or token.

- Stop after two rejected pastes of the same credential and change approach instead of sending a third identical card. Recheck the provider documentation for the placement, or guide the user step by step to install the secret directly in a deployment dashboard they control when the deployment is theirs.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Reduce the number of credentials the task needs before setup starts. A public or read-only route that needs no token removes a whole card from the sequence.
