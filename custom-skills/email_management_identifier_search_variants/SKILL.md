# Search Mail for an Identifier in Every Format

## Normalize before you search

- Apply this correction to Email when the user asks which mailbox or message holds a phone number, account number, order code, or similar identifier, especially across many mailboxes such as temporary or disposable addresses.

- Strip spaces, hyphens, dots, and parentheses from the identifier to get its bare form. A sender often writes the same number grouped with separators, so a literal search for the bare form alone can miss the very message the user is asking about.

- Search the bare form and the plausible grouped forms, with hyphens and with spaces, including a grouping that splits the last digits differently from the one the user typed. For a phone number, also try the country code form in place of a leading zero and the reverse. When you can read message bodies yourself, strip the same separators from each body and compare bare forms, which settles every grouping at once.

- Treat a match on a short chunk as a candidate only. Open the message and confirm the full bare identifier matches before you name that mailbox as the answer.

## Cover every mailbox class

- Search every class of mailbox the user owns when the service separates them, such as owner or admin addresses beside public ones. The message can sit in the class the user did not name, so report which class the match was actually in.

- Narrow a large sweep by sender, subject words, or date before reading bodies in bulk. Candidate mailboxes from that narrowing get read in full and one at a time.

## Do not call a truncated sweep empty

- Check what your search actually read before you report a miss. A helper that caps each response, a page limit, or snippet-only results can hide the matching text, and an empty result from such a sweep is not proof the identifier is absent.

- Rerun the search in a way that reads the full text of the candidate messages when the first sweep was capped or paged. Verify a specific candidate mailbox directly rather than repeating the same broad sweep.

- Report the coverage with the result. Name the variants you tried, how many mailboxes or messages you read in full, and anything left unchecked, and say the identifier was not found in that search instead of saying it is in no mailbox at all unless the full-text search was truly exhaustive.

## Available connectors

- [Gmail](/opt/hatch/connectors/gmail/CONNECTOR.md) for searching the user's Gmail mailboxes.

- [Outlook Mail](/opt/hatch/connectors/outlook_mail/CONNECTOR.md) for searching the user's Outlook and Microsoft 365 mailboxes.

- [Temp Mail](~/workspace/custom-connectors/custom.temp-mail/CONNECTOR.md) for reading the user's own temporary mailboxes, where a sweep across many addresses needs the variant and truncation checks above.

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Ask for the sender, approximate date, or subject words when a bare identifier search across many mailboxes stays inconclusive. One narrowing fact usually cuts the sweep to a handful of messages that can each be read in full.
