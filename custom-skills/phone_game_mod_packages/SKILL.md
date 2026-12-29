# Build and Troubleshoot Phone Game Mod Packages

## Verify the target and the finished package

- Ask for the user's own index or config file and the original file's size before replacing a streamed or banked asset, such as a radio stream, a sound bank, or a particle effect file. The companion index often decides where each track, sound, or effect starts, and a package built without it can be silently ignored.

- Check what the container really is before you build. Look for per item headers, offsets, encryption, checksums, and companion files that must change together, and never assume a plain media file renamed to the game's extension will be read.

- Decode or parse your finished package back and compare it against the intent. Confirm every replaced item is present and intact, every untouched entry is unchanged, and the file size difference from the original is explained.

- Check how the game schedules the asset, not only where it sits. Segmented assets such as radio slots can be picked by story progress or an internal timetable, so a long replacement can be cut short and some slots may never be heard. Point every slot at one combined track, or warn the user about the scheduling before they test.

- Confirm which platform variant the port actually reads before building, from the user's own folder listing rather than the device it runs on. A port can carry the desktop data files on a phone, so a file made for the native mobile version may be ignored or can stop saves loading. Ship only files that exist in their listing, and treat a save that stops loading right after a graphics or config change as a format mismatch to roll back, not a lost save.

- Confirm the archive you edit is the one that holds the target asset. List its entries and match them to the screen or effect being changed, since menu, loading, and HUD art often live in separate archives with similar names. Editing the wrong archive installs cleanly and changes nothing.

- Diff tabular config edits field by field against the user's original before shipping. Keep the token count and every untouched field identical, including letter flags and type codes, and change only the columns named in the plan. A shifted column can corrupt physics or suspension while the intended values look right.

- Check a script's imports against what the loader on this port actually provides, using its log or file listing, before sending it. A script that needs a library the port lacks fails silently in game. Sanity check any unit conversion in it against one known value, such as a speed the user can read, so a wrong multiplier is caught before they test.

- Check whether an overlay script draws through a text slot or channel the game also uses for vehicle names, objectives, or prompts. Printing every frame through a shared slot erases those messages, so yield to them by staying silent for the first seconds after the state changes, at rest, and whenever the displayed value has not changed, and warn the user about the tradeoff before they install it.

- Say plainly that a package is untested in game until the user confirms it there. A verified container is not a verified result.

## Protect the originals and earlier mods

- Have the user back up each original outside the game folder, and confirm the backup's location and size before any overwrite. A renamed original left in the same folder can still be read or can confuse the next diagnosis, and an unconfirmed backup is how originals get lost.

- Keep an inventory of what already shares the file you are rebuilding. Sound banks, effect definitions, and texture archives are usually cumulative, so build the new package from the user's current modded file rather than from stock, or earlier mods vanish.

- Check for shared definitions before promising an isolated change. One effect entry can drive both an exhaust flame and a weapon flash, and one bank can hold both vehicle and weapon sounds, so name everything else that will change with it.

- Watch total size and texture weight, not only file count. An oversized texture or bank can disable an unrelated script or effect, so prefer the lighter variant when the phone port is already near its limits.

## Offer choices the user can actually compare

- Send several numbered samples up front when the choice is about taste, such as a sound, an effect shape or color, or a graphics style. Use short audio testers for sounds and reference images for effects, all from the same scene or sample where possible.

- Send each reference image as its own separate image, never as a collage or grid. On a phone a collage panel is too small to judge and cannot be replied to or saved on its own, so the user has to ask for the same set again one by one.

- Use screenshots from the same game and version the user plays, and say plainly when an image is a generated style mockup instead. A prettier sequel or remaster shot sets an expectation the mod cannot meet and the user will spot the mismatch.

- Let the user pick by number instead of sending one option and asking whether to look for more. One sample forces another round trip every time it misses.

- Change one thing at a time once testing starts, even when the user approved several additions. A combined package that fails gives no way to tell which part failed.

## Install and troubleshoot by evidence

- Give the exact destination path, the exact file or folder name, and whether an overwrite prompt should appear. No overwrite prompt usually means the file landed in the wrong folder, and a nested folder from extraction is the most common cause.

- Verify registration before testing in game when a mod loader is involved. Ask for a screenshot of the loader list showing the package present and switched on, and remember that a loader can accept one file type and ignore another on the same port.

- Name a test target that actually uses the changed asset, such as the specific vehicle, weapon, or station whose bank or slot you replaced, and have the user force stop and reopen the game after copying files.

- When a bug appears right after your own edit, diff that edit against the original before blaming other mods or tuning the new values down. The user's toggle test can isolate your file as the cause while the real fault is a shifted field inside it.

- Believe the user's A/B test over your theory. When toggling one mod on and off changes the symptom, treat that interaction as the lead and check shared files, size, and load order before questioning their test method or visibility.

- Work one hypothesis per round and say what result would prove or kill it. Sequential guesses about metadata, settings, or frame rate each cost the user a download and test cycle, so check the container and the user's actual files first.

- Read a gameplay screenshot literally before diagnosing a stuck mission. Name the exact objective text, radar icon, and marker you can see, and ask which icon the user means when their word could fit more than one, such as a mission marker versus a character icon. Guessing the destination from a partial screenshot sends the user to the wrong place and they have to correct each step.

- Do not declare a cheat, menu option, or stat control absent from a partial list or one screenshot. Check the full known cheat list for that game and whether the menu scrolls further, and separate an effect that is unlimited while active from the underlying stat a mission gate checks, since the first does not always raise the second.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Prefer a reversible loader folder over overwriting game files when the loader demonstrably registers that file type on the user's port. Removing a folder is a cleaner undo than restoring backups.

- Record deferred mod ideas and the exact variant the user approved when they pause a project, so the next session resumes from their choice instead of rebuilding options they already rejected.
