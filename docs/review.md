# Review: template_web (phase 2)

## What was missing or weak

- Art: the opener was a grey field with one brown ColorRect, and the page scene was the same rect in a different colour. Nothing said what the rule was or that the page was waiting for focus.
- Feedback: the first press silently took focus. There was no "click to focus" prompt, no focus state, and no sign that the first press was rejected for opening the page.
- Audio: none. A web starter is exactly where the browser autoplay rule (no sound before a user gesture) should be shown.
- Pause had no visual: Esc froze the tree with no "Paused" text.
- Docs: the README had no header image, no Credits, and no Publish on Blazium Games section.

## What changed

- Pixel art from Pixel Adventure 1 (CC0): drifting tiled background, a grass and dirt ground strip, an idle Ninja Frog on the opener, bobbing apples, and a running frog and waving checkpoint flag on the page scene. Nearest filtering is the project default.
- Opener UI (m5x7 font, Hub colours #231C37 / #AD41DE): a welcome card (`PageMark`), a full-screen "CLICK TO FOCUS" veil with a pulsing play icon, a focus pill (red NO FOCUS / green FOCUSED), and "Made with Blazium".
- The first press now shows "Rejected: the page had no focus. That press only gave it focus. Press again to open." The veil fades, the card pops, and the frog hops.
- Sound starts only after focus: a confirm tone and a quiet music loop that fades in. The page scene plays a short jingle. Pause plays a soft tick once sound is unlocked.
- Visuals follow `rules.focused` every frame, so an MCP `reset_web` brings the veil back and stops the music.
- `scenes/pause_veil.tscn` shows "PAUSED / Esc to resume" in both scenes. Scene change uses a short fade.
- New test `test_sound_waits_for_focus`: music and sfx do not autoplay, and every Control in the opener ignores the mouse so clicks still reach `primary`.
- Demo driver: drops real mouse and key events, checks that music is silent before focus and playing after it, and hides captions and cards with `DEMO_NO_CAPTIONS=1`.

## Still left

- The page scene starts its own copy of the music, so the loop restarts on scene change. A music autoload would keep it continuous.
- While the veil is up, the welcome card text shows faintly behind the prompt.
- WASD and Space are still mapped and unused, on purpose: this stays a blank starter.
- Opening `scenes/page.tscn` directly with F6 plays sound at once, because that scene assumes the opener already had focus.
