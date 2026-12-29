# Iterate Photo Edit References Without Losing the Original

## Anchor every variant to one base

- Use this method when the user supplies a photo and asks for several edited references, then picks, mixes, or corrects elements across rounds.

- Name the base image and each variant with a stable number or short label, and keep that numbering fixed for the whole session. When you renumber a list, rebuild any tappable choices from the new list in the same message, so a choice never points at an item from the old numbering.

- State in each edit request what must stay unchanged, such as the camera angle, the surroundings, the building or subject shape, and every element the user already approved. Change only the element named in that round unless the user asks for a wider redesign.

- Translate spatial words into image coordinates before generating. Say which side of the frame the element sits on, what it runs parallel or perpendicular to, and where it starts and ends, instead of passing along words like side, front, or over there on their own.

- Treat a user annotation, scribble, or example crop as the specification. Restate what each mark means in the edit request, for example which color line is the element to add and which area it covers, and generate from the original photo rather than layering edits on a variant that already drifted.

## Verify the change before presenting it

- Open and look at each generated image before you describe it. Check the exact element the user asked for, on the correct side and facing the correct way, and compare it against the base image.

- Say plainly when the requested change is not visible or landed in the wrong place, and regenerate instead of presenting the image as finished. Never announce an edit as done based only on the prompt you sent.

- Regenerate a failed edit from the original or the last approved variant with a stronger spatial description. Ask the user for an annotated crop or a reference photo of the element when the same placement fails twice, since their mark settles what words could not.

- Keep corrections to one element at a time when the user is narrowing in on a detail. Bundling several changes into a correction round makes it unclear which change failed and loses elements that were already right.

## Handle labels and text exactly as asked

- Ask or confirm where a label belongs when it is ambiguous. A label inside the image, a caption in chat, and a physical sign rendered in the scene are three different results, and the user may want one while the edit produces another.

- Render a name as plain overlaid text when the user asks for text only. Do not turn it into a signboard, plaque, or lettering on the building unless they ask for that.

- Remove example or reference wording from the image when the user asks for a clean version, and check the result for leftover text before presenting it.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Offer the next batch of variants as a numbered list the user can pick from by number or by replying to an image, and generate the full batch they choose instead of re-asking about each one.

- Keep the approved variant as the new base once the user confirms it, and build later additions on that image so approved elements are not regenerated differently each round.
