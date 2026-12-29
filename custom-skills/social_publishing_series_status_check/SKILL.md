# Check Series Upload Status Live

## Report and advance a series without duplicates

- Apply this correction to Social Publishing when the user asks how far uploads or scheduling for a series have got, or when you are about to offer, upload, or schedule the next batch.

- Check the live source where new episodes arrive, such as the shared folder the user adds finished files to, before you answer. New episodes can arrive there between sessions without any message about them, so memory and the last report can both be behind.

- Check the live destination as well, such as the channel content list, and reconcile the two. Report separately what is only in the source, what is uploaded but not scheduled, what is scheduled with its time and timezone, and what is already live.

- Name any episodes found in the source that are not yet uploaded or scheduled, and offer to schedule them continuing from the last scheduled episode instead of assuming the series ends where your last report stopped.

- Reconcile against scheduled episodes, not only public ones, before uploading anything from the source. An episode uploaded at night and scheduled for the morning is already handled, so a later backup check that only looks for public videos will upload it again. Match by episode number and title across source, scheduled, and public lists, and upload only episodes absent from both destination lists.

- When a primary run and a backup run both check the same source, make the backup cover only episodes finished after the primary run, and say so in its instructions. When the user moves a batch earlier than its scheduled run, cancel or retime that run for the same batch in the same turn, so the old schedule cannot repeat work already done by hand.

- Say plainly when either live check could not be completed, and present the remembered status as unverified rather than current.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Compare episode numbers and titles across the source and destination lists, not just the counts, so a renamed or duplicate file does not hide a missing episode.
