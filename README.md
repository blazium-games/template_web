# Web

![Web](https://raw.githubusercontent.com/blazium-games/template_web/master/docs/media/header.png)

![Web screenshot](https://raw.githubusercontent.com/blazium-games/template_web/master/docs/media/screenshot.png)

[Watch the preview (MP4)](https://github.com/blazium-games/template_web/blob/master/docs/media/preview.mp4)

A blank page root. `page_ready(focused)` rejects input until the page has focus.

Follow-on scene: `scenes/page.tscn`.

## What you get

- A 2D pixel-art opener (CC0 Pixel Adventure art) framed by a camera that starts at the top left of the 1280x720 field. It has a welcome card, a "CLICK TO FOCUS" veil, a focus pill (NO FOCUS / FOCUSED), and a "Made with Blazium" line.
- One rule in `scripts/rules.gd`: the page cannot open until it has focus. The first primary press only takes focus, and the card says it was rejected. The second one opens `scenes/page.tscn`.
- Sound that starts only after focus, like browser autoplay: a confirm tone and a quiet music loop on the opener, and a jingle on the page scene.
- A "PAUSED / Esc to resume" veil in `scenes/pause_veil.tscn`.
- Pause on Escape, an input-map check, and a volume clamp from `autoload/boot_guard.gd`.
- Autowork tests, a banned-name check, and game MCP tools.

Use it when you want an empty page that refuses input until it is focused, and nothing else yet.

## How to play

1. Press Play. You see the opener with "CLICK TO FOCUS" and a red NO FOCUS pill. There is no sound yet.
2. Click anywhere or press F. Nothing opens yet: that press only gave the page focus. The pill turns green, the card shows the rejection, and the music fades in.
3. Click or press F again. The page scene opens.
4. Press Escape to pause, and again to resume.

WASD and Space are mapped but nothing uses them yet in this starter. Hook them up in `scripts/presenter.gd`.

## Where to start editing

- `scripts/rules.gd` for the focus rule. Autowork tests it without a window.
- `scripts/presenter.gd` for input and scene changes.
- `scenes/opener.tscn` and `scenes/page.tscn` for layout. The shared font theme is `scenes/web_theme.tres`.
- `scripts/sheet_loop.gd` plays a one-row sprite sheet, and `scripts/drift.gd` scrolls the tiled background.
- `tests/gdscript/test_loop.gd` for the rule tests.
- `tools/capture/demo_driver.gd` is the scripted demo used for the preview video. Run `blazium --path . res://tools/capture/capture.tscn` to watch it. It prints PASS or FAIL for each step. Set `DEMO_NO_CAPTIONS=1` to hide its captions and the text cards.

## Open

Download the editor from [blazium.app/download](https://blazium.app/download), or install it with:

```text
blazium-cli install latest-release
```

Open this folder and press Play. The main scene is `scenes/opener.tscn`.

## Controls

WASD or the left stick is mapped for movement. Space or the south gamepad button is mapped for leap. Neither does anything in this blank starter yet. Escape or Start pauses. F, left click, or the west gamepad button is the primary action. The first primary gives the page focus. The next primary opens the page.

## Tests

From this folder, with `blazium` on your PATH:

```text
blazium --headless --path . -s res://run_tests.gd
python tools/check_names.py
```

Exit code 0 on both is the pass. Crash reporting is in [docs/crash-reporting.md](docs/crash-reporting.md). How to extend this starter is in [docs/engineer.md](docs/engineer.md).

Game MCP tools: `read_web, reset_web, set_halt, exercise_web`. `exercise_*` calls one public rule method. Pass `action` and an `args` array. It is not eval. Headless Autowork does not start MCP unless you also pass `--enable-mcp`.

## Blazium Engine

[Blazium Engine](https://blazium.app) is the free MIT game engine. The editor belongs to it. `blazium-cli` installs editors, manages projects, remote-controls a running editor, and deploys to Steam and itch.io. Two lines ship: `blazium-dev` is the Godot 4.3+ line, and `blazium_4.8` is the Godot 4.8+ line. Hub, the crash reporter, skills, and subagents track `blazium_4.8`.

## Blazium Games

[Blazium Games](https://blazium.games) is a separate store, operated by Divine Games, Inc. It is the platform for playing and publishing games, applications, mods, and assets. A game on that store does not have to be made with the Blazium engine, and the engine does not require that store. `chauffeur` is the only upload tool for Blazium Games. Docs are at [docs.blazium.games](https://docs.blazium.games).

## Publish on Blazium Games

Games made from this starter can be published on [Blazium Games](https://blazium.games). Docs are at [docs.blazium.games](https://docs.blazium.games). Upload builds with `chauffeur`, from the `@blazium-games/cli` package. The Blazium engine and the Blazium Games store are independent: a game on the store does not have to use the engine, and the engine does not require the store.

## Credits

Art, font, and sounds are CC0. See [assets/CREDITS.md](assets/CREDITS.md).

## Community

- Official website: [https://blazium.app/](https://blazium.app/)
- IndieDB blog: [https://www.indiedb.com/engines/blazium-engine](https://www.indiedb.com/engines/blazium-engine)
- Official community: [Discord](https://blazium.app/chat)
- Docs: [docs.blazium.app](https://docs.blazium.app)

## Platform

- Docs: [docs.blazium.app](https://docs.blazium.app) and [docs.blazium.games](https://docs.blazium.games)
- Skills: `npm install @blazium-engine/skills`
- Editor MCP: http://127.0.0.1:6506/mcp for scenes, scripts, and Autowork tools
- Game MCP: http://127.0.0.1:6507/mcp for this starter only
- CLI: [blazium-cli](https://github.com/blazium-games/blazium-cli) installs the editor. It is not the Games uploader.
- Hub: [BlaziumHub](https://github.com/blazium-games/blazium-hub) opens projects in the editor
- Launcher: [BlaziumLauncher](https://github.com/blazium-games/games_launcher) plays store games. It does not open this starter.
- Support: [blazium-games/support](https://github.com/blazium-games/support/issues). Status: [status.blazium.games](https://status.blazium.games)

Run one starter at a time. Every starter uses ports 6506 and 6507.

## Support

- Bugs in this starter: open an issue on this repository.
- Engine bugs: [blazium-games/blazium](https://github.com/blazium-games/blazium/issues).
- Store, account, or payment issues: [blazium-games/support](https://github.com/blazium-games/support/issues) or [blazium.games/support](https://blazium.games/support). Email [support@blazium.games](mailto:support@blazium.games) for account and payment problems. Do not post passwords, login codes, API keys, or payment details.
- Security reports: use the private advisory on [blazium-games/support](https://github.com/blazium-games/support/security/advisories/new). Do not open a public issue.
- Status: [status.blazium.games](https://status.blazium.games).

## License

Licensed under the MIT License. See [LICENSE](LICENSE).
