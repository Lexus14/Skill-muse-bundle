# Iterate a Phone Game Without Trapping the Player

Use this for a game you build for the user to test on their phone, whether it runs in the browser or ships as an engine export with a web build and an installable package.

## Follow the review order the user sets

- Send the finished design for correction before the download when the user asks for design first. Show the states they judge by, such as day and night or each wall and layout variant they asked to compare, and hold the link or package until they ask for it.

- Treat a later instruction as replacing the earlier one at once. When the user cancels a backup, a feature or a delivery step they asked for minutes before, follow the latest word and do not finish the cancelled step out of momentum.

- Report progress or a blocker during a long build batch before the user has to ask what you are making or whether something is wrong. Name what is done, what is still running and what their phone test will settle.

## Keep every state escapable

- Put a visible start action on the main menu itself, with mode choices and settings reachable before entering play. A player who has to guess which mode card secretly begins the game is already stuck.

- Give every panel, intro, story card and notification a visible way forward and a visible way out, such as start beside skip or close at the top. Check each one at the phone viewport the user plays in, because a button below the fold or behind another layer does not exist for the player.

- Walk the full path yourself before handing a build over, from menu through mode choice, intro, play, pause or menu, and back out. Repeat the walk after adding a batch of features, since new panels are where dead ends appear.

## Separate the touch controls

- Assign each touch gesture one job and keep the jobs apart. When the user sets movement to the joystick alone, a drag elsewhere moves only the camera and a tap never walks the character.

- Track each touch by its own identity from press to release, so the finger that started on the joystick can never be reinterpreted as a camera drag when it slides, and a camera finger can never claim the joystick. Damp the camera turn so a small drag does not swing the view wildly while the character moves.

- Test the gestures against each other, not one at a time. Hold the joystick at full tilt and turn, drag the camera while holding the joystick, tap buttons while moving, and open panels mid-movement, then confirm nothing triggers the wrong action and the camera stays steady.

- Keep the always visible surface small enough to play through. Fold secondary actions into one menu, keep the hotbar narrow, and prefer icons with counts over long text lines that stack over the scene.

- Put a hide interface toggle exactly where the user named it, such as inside the title bar, and test the hidden state itself. One tap should leave only the scene and its activity, panels for choosing a design should stay compact instead of covering the scene, and a small way back should remain reachable.

- Make lists inside panels scrollable by drag and by visible arrows when the user asks for both. A bag or crafting list that barely scrolls on a phone reads as broken even when the items are correct.

## Verify interactions where the player stands

- Show an interaction prompt only when the player is near the object, and make the prompt itself the tappable action. Test approaching, leaving and returning, so the prompt appears, disappears and reappears at the right distance.

- Check collision and entry on the exact objects the user will touch, such as terrain, water, boats, doors and buildings. Confirm the player can jump, swim, board and exit, and that parked vehicles and placed objects do not block the path they serve.

- Keep world labels behind the objects they name and fade them with distance. A label drawn through walls or readable from the far side of the map looks like a rendering bug and hides the scene. Keep name labels over heads small enough that they never cover the view, the entrance or the main sign, and make decorations that cross a sign removable or switchable instead of forcing the user to live with the occlusion.

- Honor how the user wants items collected. When pickup is manual, walking into an item must not collect it, and the collect action must be reachable without opening another panel.

## Check what the phone actually renders and plays

- Keep the chosen orientation consistent through every surface. When the game is portrait, the splash, menu, gameplay, heads up display, panels and the installable package manifest are all portrait and full screen, with no landscape lock, black side bars or stacked menu and display layers left from the other orientation. Check the opening rotation in the exact package, not only the layout at a portrait viewport.

- Confirm the opening scene is populated and its start control receives the tap in the exact build. Buildings, people and other starting content the design promises are present from the first frame rather than spawning only after an action, and no canvas, overlay or panel layer sits over the start button absorbing its touch. An empty settlement behind an unpressable start button is a failed handover even when the same scene looked right in the editor.

- Make the first playable frame deterministic and intended. Start the camera behind the player facing the world, keep the opening weather and lighting in the state the design promises rather than a random foggy or rainy roll, and confirm the sky or background layer can never draw over the world on the phone graphics path. An empty sky with floating labels at a healthy frame rate is a draw order or camera fault, not a performance problem.

- Verify each export on its own rendering path. An editor view, a desktop browser screenshot or a web build with effects reduced does not prove the installable package renders correctly on the phone, and the reverse holds too. Name any effect that differs between exports instead of presenting one as proof of the other.

- Open every screenshot before sending it and confirm it shows the named subject, in the current version and state, at the brightness the user expects. Inspect the whole frame for added features overlapping each other or crowding one side, characters and trees reduced to plain boxes and balls, and clutter text the scene does not need. Discard captures taken before a fix, however good the file name looks, and retake the shot in the current build. A showcase image that comes back empty or smoky is bug evidence to act on, not a picture to send.

- Check generated and procedural audio as carefully as the picture. Use a clean sample format the engine supports well, leave headroom so peaks do not clip, and make loops join without a click. Crackle on the phone usually means the source samples or the loop, not the speaker, so fix the source rather than only lowering the volume.

## Protect performance without silent quality loss

- Treat the frame rate target the user sets as a budget for the heaviest scene, not the menu. Measure where the world is dense and name the device heat or render distance behind a drop instead of promising a number the scene cannot hold.

- Say what a performance fix costs before shipping it. Lowering texture, shadow or render distance to gain frames is a visible trade, so put the choice in settings tiers and restore quality where the chosen tier allows it.

- Cull or stream distant content before cutting what the player sees up close. Rendering the whole world at once can halve the frame rate, while distance-based loading keeps the near scene intact.

## Hand over installable files without confusion

- Sign the installable package before sending it and verify the signature on the exact file. An unsigned package the phone refuses to install is not a test build, however complete the game inside it is.

- State the install behavior with the link instead of waiting to be asked. Say whether the package installs over the previous version because the package identity and signing match, whether saved data survives, and whether the old version must be removed first.

- Label every file when more than one goes out together. Say which one is the game to install, which one is a companion such as a server or bridge archive that is not installed as an app, whether both are needed now or only for a later step, and whether installing both makes them overwrite each other.

## Prove the fix landed in the build the user opens

- Stamp the version where the player can see it and send a cache-busting link when the host may serve a stale copy. Open the exact build the user will open, the deployed web build or the installable package, not only the local one, and confirm the stamp matches the build you tested.

- Reproduce the user's exact complaint in that build before calling it fixed, following the same taps and approach path from their screenshot. A code change and a fresh screenshot of a different spot do not prove the reported spot works.

- Believe the user when they say the new version still shows the bug. Recheck what actually shipped and whether the fix reached that build before suggesting an old version or a cache on their side.

- Sort outside critique against the current build before implementing it. Mark what already exists, what is genuinely missing and what the user has deferred, then build only the agreed part so finished work is not rebuilt and deferred work is not smuggled in.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Ship feature batches in playable increments even when the user approves the whole list at once. A build that still starts, moves and exits cleanly after each batch is easier to correct than one large drop.

- Keep a short regression list from the user's own corrections and run it on every new build. The bugs they already found once are the ones most likely to return when nearby systems change.
